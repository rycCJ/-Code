clc
clear
close all

%% 串口配置
serialPort = 'COM4';      % 串口号
baudRate = 3250000;       % 波特率

%% 输出配置
gifOutEn = 0;             % 0=不输出gif图像,1=输出gif图像
[path, ~] = fileparts(mfilename('fullpath'));
gifName = [path, '\at2410_fft1d.gif']; % 输出文件名

%% 直接指定1650MHz带宽参数
start_freq_mhz     = 23200;
chirp_num          = 64;
rise_step_time     = 1;
rise_step_freq_khz = 1500;
rise_step_num      = 1100;
gap_time           = 32513;
samples            = 128;      % 距离向FFT点数
chirpRbCn          = 20;       % 输出前多少个RangeBin,1~chirpFftPoint-1

%% 帧头
strHead = 'FF7F02623C004608';                   % 小端排列帧头
frameHeader = uint8([0xFF, 0x7F, 0x02, 0x62, 0x3C, 0x00, 0x46, 0x08]); % 帧头字节
headerLength = length(frameHeader);

%% 雷达参数计算
n_chirps = chirp_num;                           % 每帧脉冲数
c = 3.0e8;
fs = 10.4e6;                                    % 采样率
B = rise_step_freq_khz * rise_step_num * 1000;                          % 调频带宽
N = samples;                                    % 距离向FFT点数
T = (rise_step_time * rise_step_num) * 12.5 / 1000000000;               % 采样时间
Tc = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;   % chirp总周期
K = B/T;                                        % 调频斜率
f0 = start_freq_mhz * 1000000;                  % 初始频率
n_RX = 2;                                       % RX天线通道数
lambda = c/f0;                                  % 雷达信号波长

%%
maxdBStart = 4;                                 % 最后一个Chirp的最大幅值频点搜索起始位置,1~chirpRbCn
fres = fs / N;                                  % FFT频率分辨率
dres = (c * T * fres) / (2 * B);                % 距离分辨率

adcFullVoltage = 1.8;                           % 单位V，ADC满量程电压
% 最大功率值及信道功率积分统计范围(下标)
dBmMaxIdxS = maxdBStart;
dBmMaxIdxE = chirpRbCn;

%% 帧大小计算
frameSize = (2 * chirpRbCn * n_chirps * n_RX);  % int16数据个数（虚部+实部）
frameDataBytes = frameSize * 2;                 % 字节数（每个int16占2字节）
frameTotalBytes = 280 + frameDataBytes;         % 帧总字节数（包括280字节帧头）

fprintf('========== 雷达配置信息 ==========\n');
fprintf('每帧Chirp数量: %d\n', n_chirps);
fprintf('每Chirp RangeBin数量: %d\n', chirpRbCn);
fprintf('RX通道数: %d\n', n_RX);
fprintf('距离FFT点数: %d\n', samples);
fprintf('距离分辨率: %.3f m\n', dres);
fprintf('\n========== 帧大小信息 ==========\n');
fprintf('每帧int16数据个数: %d\n', frameSize);
fprintf('每帧数据字节数: %d\n', frameDataBytes);
fprintf('每帧总字节数(含帧头): %d\n', frameTotalBytes);
fprintf('帧头标识: %s\n', strHead);
fprintf('数据排列: [虚部,实部]交替，每个RX通道独立\n');

%% 打开串口
try
    fprintf('\n尝试打开串口 %s...\n', serialPort);
    s = serialport(serialPort, baudRate, 'Timeout', 1);
    fprintf('串口已成功打开，波特率: %d\n', baudRate);

    % 清空缓冲区
    flush(s);

catch ME
    fprintf('无法打开串口: %s\n', ME.message);
    return;
end

%% 创建图形窗口
figure(1);
clf;
set(gcf, 'Position', [100, 100, 1200, 500]);
set(gcf, 'WindowStyle', 'normal');
set(gcf, 'CloseRequestFcn', @closeFigure);
set(gcf, 'Name', '雷达实时数据显示', 'NumberTitle', 'off');

% 添加停止按钮
uicontrol('Style', 'pushbutton', 'String', '停止', ...
    'Position', [10, 10, 60, 30], ...
    'Callback', @stopButtonCallback, ...
    'FontSize', 10);

% 添加状态显示
statusText = uicontrol('Style', 'text', ...
    'Position', [80, 10, 300, 30], ...
    'String', '等待接收数据...', ...
    'FontSize', 10, ...
    'HorizontalAlignment', 'left');

fprintf('\n图形窗口已创建，点击"停止"按钮或关闭窗口可以停止程序\n');
fprintf('等待接收数据...\n\n');

%% 全局变量控制循环
global stopFlag;
stopFlag = false;

%% 主循环 - 实时接收和处理数据
frameCount = 0;
buffer = uint8([]);
maxBufferSize = frameTotalBytes * 10;
lastFrameTime = tic;

while ~stopFlag && ishandle(1)
    try
        % 检查是否有数据可读
        if s.NumBytesAvailable > 0
            % 读取新数据
            bytesToRead = min(s.NumBytesAvailable, 50000);
            newData = read(s, bytesToRead, 'uint8');

            % 添加到缓冲区
            buffer = [buffer; newData(:)];

            % 限制缓冲区大小
            if length(buffer) > maxBufferSize
                buffer = buffer(end-maxBufferSize+1:end);
            end

            % 在缓冲区中搜索帧头
            if length(buffer) >= headerLength
                % 查找帧头位置
                headerPos = strfind(buffer', frameHeader);

                if ~isempty(headerPos)
                    for startIdx = headerPos
                        % 检查是否有完整帧
                        if startIdx + frameTotalBytes - 1 <= length(buffer)
                            frameCount = frameCount + 1;
                            frameTime = toc(lastFrameTime);
                            lastFrameTime = tic;

                            % 更新状态显示
                            set(statusText, 'String', sprintf('帧 %d 接收成功 (间隔 %.2fs)', frameCount, frameTime));
                            fprintf('\n>>> 帧 %d 接收成功! 间隔=%.2fs\n', frameCount, frameTime);

                            % 提取完整帧数据
                            frameBytes = buffer(startIdx:startIdx+frameTotalBytes-1);

                            % 验证帧头(可选)
                            frameHeaderCheck = frameBytes(1:8);
                            fprintf('帧头验证: ');
                            for i = 1:8
                                fprintf('%02X ', frameHeaderCheck(i));
                            end
                            fprintf('\n');

                            % 提取数据部分(跳过280字节帧头)
                            dataBytes = frameBytes(281:end);

                            % 验证数据长度
                            if length(dataBytes) == frameDataBytes
                                % 转换为int16(小端格式)
                                dataInt16 = typecast(dataBytes, 'int16');

                                % 验证数据点数
                                if length(dataInt16) == frameSize
                                    fprintf('数据点数: %d\n', length(dataInt16));

                                    % 处理并显示数据
                                    displayFrameData(dataInt16, frameCount, n_chirps, chirpRbCn, n_RX, ...
                                        samples, maxdBStart, dres, adcFullVoltage, fres);

                                    % 如果需要输出GIF
                                    if gifOutEn == 1
                                        saveGifFrame(frameCount, gifName);
                                    end

                                    % 从缓冲区移除已处理的数据
                                    buffer = buffer(startIdx+frameTotalBytes:end);
                                    fprintf('缓冲区剩余: %d 字节\n', length(buffer));
                                    break; % 一次只处理一帧
                                else
                                    fprintf('数据点数错误: 期望 %d, 实际 %d\n', frameSize, length(dataInt16));
                                    buffer = buffer(startIdx+frameTotalBytes:end);
                                end
                            else
                                fprintf('数据长度错误: 期望 %d, 实际 %d\n', frameDataBytes, length(dataBytes));
                                buffer = buffer(startIdx+frameTotalBytes:end);
                            end
                        end
                    end
                else
                    % 如果没有找到帧头，但缓冲区太大，清理一部分
                    if length(buffer) > frameTotalBytes * 2
                        buffer = buffer(end-frameTotalBytes+1:end);
                    end
                end
            end
        else
            % 没有数据，短暂等待
            pause(0.01);
        end
        
    catch ME
        fprintf('处理数据时出错: %s\n', ME.message);
        fprintf('错误位置: %s (第 %d 行)\n', ME.stack(1).name, ME.stack(1).line);
        pause(0.1);
    end
end

%% 清理
if exist('s', 'var') && isvalid(s)
    clear s;
end

if ishandle(1)
    close(1);
end

fprintf('\n程序结束，共处理 %d 帧数据\n', frameCount);

%% 回调函数
function closeFigure(src, ~)
    global stopFlag;
    stopFlag = true;
    delete(src);
end

function stopButtonCallback(~, ~)
    global stopFlag;
    stopFlag = true;
    fprintf('\n用户点击了停止按钮\n');
end

%% 显示帧数据
function displayFrameData(frameData, frameN, n_chirps, chirpRbCn, n_RX, ...
    samples, maxdBStart, dres, adcFullVoltage, fres)

    try
        % 按照原始代码重塑数据
        % frameData是int16数组，格式：[虚部,实部]交替
        % 重塑为 [2, n_chirps, chirpRbCn, n_RX]
        samplesArray = reshape(frameData, 2, n_chirps, chirpRbCn, n_RX);

        fprintf('数据重塑成功: [虚部/实部=%d, chirp=%d, rangebin=%d, RX=%d]\n', ...
            size(samplesArray,1), size(samplesArray,2), size(samplesArray,3), size(samplesArray,4));

        % 获取图形窗口
        fig = figure(1);
        if ~isvalid(fig)
            return;
        end

        % 频率轴
        df = 0:1:(samples-1);

        %% 按通道显示
        for lane = 1:n_RX
            subplot(1, n_RX, lane);
            cla;
            hold on;

            % 存储最后一个chirp的dBFS值用于标注
            lastDBFS = [];

            % 处理每个chirp
            for chirp = 1:n_chirps
                % 取出虚部和实部(注意原始代码中的顺序：虚部在前，实部在后)
                image = squeeze(samplesArray(1, chirp, :, lane)); % 虚部
                real = squeeze(samplesArray(2, chirp, :, lane));  % 实部

                % 合成复数
                rangFft = double(real) + 1i * double(image);

                % 计算真实幅值
                absfft = abs(rangFft) .* [1, 2 .* ones(1, chirpRbCn - 1)] / samples;

                % 转换为dBFS
                dBFSfft = 20 * log10(absfft(1:chirpRbCn) / 32768);

                % 绘制频谱
                plot(df(1:chirpRbCn), dBFSfft, 'LineWidth', 1);

                % 保存最后一个chirp的数据用于标注
                if chirp == n_chirps
                    lastDBFS = dBFSfft;
                    lastAbs = absfft;
                end
            end

            % 标注最大值点
            if ~isempty(lastDBFS)
                [dBFSmax, idx] = max(lastDBFS(maxdBStart:chirpRbCn));
                idxMax = df(maxdBStart + idx - 1);

                % 绘制红色标记点
                plot(idxMax, dBFSmax, 'r.', 'MarkerSize', 20);

                % 计算功率(mW)
                mwfft = (lastAbs * adcFullVoltage / 32768) .^ 2 / 50 * 1000;

                % 添加标注文本
                markerText = sprintf(' Marker:%.2fdB\n %.6f MHz @ %.3f米', ...
                    dBFSmax, idxMax * fres / 1000000, idxMax * dres);
                text(df(2), -10, markerText);

                fprintf('RX%d 峰值: 频点%d, 距离=%.2fm, 幅值=%.1fdBFS\n', ...
                    lane-1, idxMax, idxMax * dres, dBFSmax);
            end

            % 设置图形属性
            grid on;
            axis([0 df(chirpRbCn+1) -130 0]);
            xlabel(sprintf('距离=频点 x %.3f米', dres));
            ylabel('dBFS');
            title(sprintf('Frame %d  RX %d RangeBin', frameN, lane-1));
        end

        % 强制刷新显示
        drawnow;

    catch ME
        fprintf('显示帧 %d 时出错: %s\n', frameN, ME.message);
        fprintf('错误位置: %s (第 %d 行)\n', ME.stack(1).name, ME.stack(1).line);
    end
end

%% 保存GIF帧
function saveGifFrame(frameN, gifName)
    persistent hasSaved

    if isempty(hasSaved)
        hasSaved = false;
    end

    try
        frame = getframe(gcf);
        im = frame2im(frame);
        [A, map] = rgb2ind(im, 256);

        if frameN == 1 || ~hasSaved
            imwrite(A, map, gifName, 'gif', 'LoopCount', Inf, 'DelayTime', 0.1);
            hasSaved = true;
        else
            imwrite(A, map, gifName, 'gif', 'WriteMode', 'append', 'DelayTime', 0.1);
        end
    catch ME
        % 忽略GIF保存错误
    end
end
