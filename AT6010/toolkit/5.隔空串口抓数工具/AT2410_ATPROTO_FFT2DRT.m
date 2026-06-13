clc
clear
close all

%% 串口配置
serialPort = 'COM4';      % 串口号
baudRate = 3250000;       % 波特率

%% 输出配置
gifOutEn = 0;             % 0=不输出gif图像,1=输出gif图像
[path, ~] = fileparts(mfilename('fullpath'));
gifName = [path, '\at2410_fft2d.gif']; % 输出文件名

%% 帧头
strHead = 'FF7F02623C004608';   % 小端排列帧头
frameHeader = uint8([0xFF, 0x7F, 0x02, 0x62, 0x3C, 0x00, 0x46, 0x08]); % 帧头字节
headerLength = length(frameHeader);

%% 直接指定1650MHz带宽参数
start_freq_mhz     = 23200;
chirp_num          = 64;
rise_step_time     = 1;
rise_step_freq_khz = 1500;
rise_step_num      = 1100;
gap_time           = 32513;
samples            = 128;      % 距离向FFT点数
chirpRbCn          = 20;       % 输出前多少个RangeBin,1~chirpFftPoint-1
n_RX               = 2;        % RX天线通道数

%% 雷达参数计算
n_chirps = chirp_num;                           % 每帧脉冲数
c = 3.0e8;
fs = 10.4e6;                                    % 采样率
B = rise_step_freq_khz * 1000 * rise_step_num;  % 调频带宽
N = samples;                                    % 距离维FFT点数
M = n_chirps;                                   % 速度维FFT点数
T = (rise_step_time * rise_step_num) * 12.5 / 1000000000;                   % 采样时间
K = B/T;                                        % 调频斜率
Tc = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;       % chirp总周期
f0 = start_freq_mhz * 1000000;                  % 初始频率
lambda = c/f0;                                  % 雷达信号波长
Tf = Tc * M;                                    % 帧周期

fres = fs / N;                                  % FFT频率分辨率
dres = (c * T * fres) / (2 * B);                % 距离分辨率
vres = lambda / (2 * Tf);                       % 速度分辨率 (m/s)

%% 帧大小计算
frameSize = (2 * n_chirps * chirpRbCn * n_RX);  % int16数据个数（虚部+实部）
frameDataBytes = frameSize * 2;                 % 字节数（每个int16占2字节）
frameTotalBytes = 280 + frameDataBytes;         % 帧总字节数（包括280字节帧头）

fprintf('========== 雷达配置信息 ==========\n');
fprintf('每帧Chirp数量: %d\n', n_chirps);
fprintf('每Chirp RangeBin数量: %d\n', chirpRbCn);
fprintf('RX通道数: %d\n', n_RX);
fprintf('距离FFT点数: %d\n', samples);
fprintf('距离分辨率: %.3f m\n', dres);
fprintf('速度分辨率: %.3f m/s\n', vres);
fprintf('\n========== 帧大小信息 ==========\n');
fprintf('每帧int16数据个数: %d\n', frameSize);
fprintf('每帧数据字节数: %d\n', frameDataBytes);
fprintf('每帧总字节数(含帧头): %d\n', frameTotalBytes);
fprintf('帧头标识: %s\n', strHead);
fprintf('数据排列: [I,Q]交替，按chirp顺序，每个range bin独立\n');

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
set(gcf, 'Name', '雷达2D FFT实时数据显示', 'NumberTitle', 'off');

% 添加停止按钮
uicontrol('Style', 'pushbutton', 'String', '停止', ...
    'Position', [10, 10, 60, 30], ...
    'Callback', @stopButtonCallback, ...
    'FontSize', 10);

% 添加状态显示
statusText = uicontrol('Style', 'text', ...
    'Position', [80, 10, 400, 30], ...
    'String', '等待接收数据...', ...
    'FontSize', 10, ...
    'HorizontalAlignment', 'left', ...
    'BackgroundColor', 'w');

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

                                    % 处理并显示2D FFT数据
                                    displayDopplerData(dataInt16, frameCount, n_chirps, chirpRbCn, n_RX, ...
                                        dres, vres, M);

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

%% 显示2D FFT数据
function displayDopplerData(frameData, frameN, n_chirps, chirpRbCn, n_RX, ...
    dres, vres, M)

    try
        % 按照原始代码重塑数据
        % frameData是int16数组，格式：[I,Q]交替
        % 重塑为 [2, n_chirps, chirpRbCn, n_RX]
        frameArray = reshape(frameData, 2, n_chirps, chirpRbCn, n_RX);

        fprintf('数据重塑成功: [I/Q=%d, chirp=%d, rangebin=%d, RX=%d]\n', ...
            size(frameArray,1), size(frameArray,2), size(frameArray,3), size(frameArray,4));

        % 获取图形窗口
        fig = figure(1);
        if ~isvalid(fig)
            return;
        end

        %% 按RX通道处理
        for rx = 1:n_RX
            % 初始化cVb矩阵 [chirpRbCn, n_chirps]
            cVb = zeros(chirpRbCn, n_chirps);

            % 对每个range bin处理
            for rb = 1:chirpRbCn
                % 取出当前RX通道、当前range bin的所有chirp数据
                % frameArray(1,:,rb,rx) - 虚部
                % frameArray(2,:,rb,rx) - 实部
                image = squeeze(frameArray(1, :, rb, rx)); % 虚部
                real = squeeze(frameArray(2, :, rb, rx));  % 实部

                % 合成复数并进行fftshift(用于多普勒维)
                % cVb(rb, :) = fftshift(double(real) + 1i * double(image));
                cVb(rb, :) = double(real) + 1i * double(image);
            end

            % 创建子图(如果有多个RX通道)
            if n_RX ~= 1
                subplot(1, n_RX, rx);
                cla;
            end

            % 创建网格：X轴为速度，Y轴为距离
            [X, Y] = meshgrid((-M/2:M/2-1) * vres, (0:chirpRbCn-1) * dres);

            % 绘制二维热力图
            pcolor(X, Y, abs(cVb));

            % 设置坐标轴标签
            ylabel('距离 (m)');
            xlabel('速度 (m/s)');

            % 设置标题
            title(sprintf('Frame %d Rx %d 多普勒图', frameN, rx-1));

            % 添加颜色条
            colorbar;

            % 设置colormap
            colormap(jet);

            % 设置坐标轴范围
            xlim([min(X(:)), max(X(:))]);
            ylim([0, (chirpRbCn-1) * dres]);

            % 打印统计信息(每10帧打印一次)
            if mod(frameN, 10) == 1 && rx == 1
                [maxVal, maxIdx] = max(abs(cVb(:)));
                [rbIdx, chirpIdx] = ind2sub(size(cVb), maxIdx);
                fprintf('帧%d 最大峰值: 距离=%.2fm, 速度=%.2fm/s, 幅值=%.2f\n', ...
                    frameN, (rbIdx-1)*dres, (chirpIdx-1-M/2)*vres, maxVal);
            end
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
