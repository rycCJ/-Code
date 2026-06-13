clc
clear 
close all

%% 串口配置
serialPort = 'COM8';      % 串口号
baudRate = 3250000;       % 波特率

%% 输出配置
gifOutEn = 0;             % 0=不输出gif图像,1=输出gif图像
dopplerEn = 0;            % 0=不输出多普勒图像,1=输出多普勒图像
angleEn = 0;              % 0=不输出peak点相位图像,1=输出peak点相位图像
mtiEn = 1;                % 0=不消除静态目标,1=消除静态目标

%% 直接指定1250MHz带宽参数
start_freq_mhz     = 24000;
chirp_num          = 64;
rise_step_time     = 2;
rise_step_freq_khz = 235;
rise_step_num      = 1065;
gap_time           = 35032;
samples            = 128;      % 距离向FFT点数
chirpRbCn          = 20;       % 输出前多少个RangeBin,1~chirpFftPoint-1

%% 帧头
frameHeader  = uint8([0xFF, 0x7F, 0x02, 0x20, 0x3C, 0x00, 0x46, 0x08]);  % 帧头字节
headerLength = length(frameHeader);

%% 雷达参数计算
c      = 3.0e8;
f0     = start_freq_mhz * 1000000;                                          % 初始频率
fs     = 5.2e6;                                                            % 采样率
lambda = c / f0;                                                            % 雷达信号波长
chirps = chirp_num;                                                         % 每帧脉冲数
B      = rise_step_freq_khz * rise_step_num * 1000;                         % 调频带宽
N      = samples;                                                           % 距离向FFT点数
T      = (rise_step_time * rise_step_num) * 12.5 / 1000000000;              % 采样时间
Tc     = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;   % chirp总周期
M      = chirps;                                                            % 速度维FFT点数
K      = B / T;                                                             % 调频斜率
Tf     = Tc * M;                                                            % 帧周期
vres   = lambda / (2 * Tf) * 3.6;                                           % 速度分辨率 Km/h
fres   = fs / N;                                                            % FFT频率分辨率
dres   = (c * T * fres) / (2 * B);                                          % 距离分辨率

%% 显示参数
n_Range    = chirpRbCn;                       % 输出前多少个RangeBin
n_RX       = 2;                               % RX天线通道数
frameMin   = 1;                               % 显示起始帧号
maxdBStart = 3;                               % 最大幅值频点搜索起始位置

%% 帧大小计算
frameDataSize = samples * n_RX * chirps * 2;  % 数据部分字节数
frameTotalSize = 280 + frameDataSize;         % 帧总字节数
frameSize = samples * n_RX * chirps;          % 帧数据采样点数

fprintf('准备从串口 %s 接收数据 ......\n', serialPort);
fprintf('%d fft @ %d chirps per frame and ', N, chirps);
fprintf('%d lane per chirp and output %d bins\n', n_RX, n_Range);
fprintf('Adc sample rate = %.2fMHz\n', fs/1000000);
fprintf('Chirp Bandwidth = %.2fMHz\n', B / 1000000);
fprintf('Chirp interval  = %.2fuS\n', Tc * 1000000);
fprintf('Maximum amplitude search start at %d\n', maxdBStart); 

%% 打开串口
try
    fprintf('尝试打开串口 %s...\n', serialPort);
    s = serialport(serialPort, baudRate, 'Timeout', 1);
    fprintf('串口已成功打开，波特率: %d\n', baudRate);

    % 清空缓冲区
    flush(s);

catch ME
    fprintf('无法打开串口: %s\n', ME.message);
    return;
end

%% 创建图形窗口 - 修复窗口控制问题
% 方法1：使用最简单的创建方式
figure(1);
clf;  % 清除图形
set(gcf, 'Position', [100, 10, 1000, 600]);
% 确保窗口不是模态窗口
set(gcf, 'WindowStyle', 'normal');

% 添加关闭请求回调函数
set(gcf, 'CloseRequestFcn', @closeFigure);

% 创建停止按钮
uicontrol('Style', 'pushbutton', 'String', '停止', ...
    'Position', [10, 10, 60, 30], ...
    'Callback', @stopButtonCallback, ...
    'FontSize', 10);

fprintf('图形窗口已创建，点击"停止"按钮或关闭窗口可以停止程序\n');

%% 全局变量用于控制循环
global stopFlag;
stopFlag = false;

%% 主循环
frameCount = 0;
buffer = uint8([]);
maxBufferSize = 200000;

% 初始化角度矩阵(如果需要)
if angleEn
    angleMax = zeros(n_RX, chirps, 100);
end

% 检查窗口是否还存在
while ~stopFlag && ishandle(1)
    try
        % 检查是否有数据可读
        if s.NumBytesAvailable > 0
            % 读取数据
            bytesToRead = min(s.NumBytesAvailable, 50000);
            newData = read(s, bytesToRead, 'uint8');

            % fprintf('收到 %d 字节数据\n', length(newData));

            % 添加到缓冲区
            buffer = [buffer; newData(:)];

            % 限制缓冲区大小
            if length(buffer) > maxBufferSize
                buffer = buffer(end-maxBufferSize+1:end);
            end

            % fprintf('缓冲区大小: %d 字节\n', length(buffer));

            % 在缓冲区中搜索帧头
            if length(buffer) >= frameTotalSize
                foundFrame = false;

                for startIdx = 1:min(length(buffer) - headerLength + 1, 5000)
                    % 检查帧头匹配
                    match = true;
                    for i = 1:headerLength
                        if buffer(startIdx + i - 1) ~= frameHeader(i)
                            match = false;
                            break;
                        end
                    end

                    if match
                        % fprintf('在位置 %d 找到帧头\n', startIdx);

                        % 检查是否有完整帧
                        if startIdx + frameTotalSize - 1 <= length(buffer)
                            frameCount = frameCount + 1;
                            % fprintf('帧 %d: 提取数据...\n', frameCount);

                            % 提取数据部分
                            dataStart = startIdx + 280;
                            dataEnd = dataStart + frameDataSize - 1;

                            % 提取数据字节
                            dataBytes = buffer(dataStart:dataEnd);

                            % 转换为int16
                            if mod(length(dataBytes), 2) == 0
                                % 转换为int16（注意字节顺序）
                                dataInt16 = typecast(dataBytes, 'int16');

                                % 检查数据长度
                                expectedPoints = samples * n_RX * chirps;
                                if length(dataInt16) >= expectedPoints
                                    % fprintf('帧 %d: 成功提取 %d 个数据点\n', frameCount, length(dataInt16));

                                    % 处理并显示数据（完全按照原始代码格式）
                                    processFrameData(dataInt16(1:expectedPoints), frameCount, ...
                                        samples, chirps, n_RX, n_Range, ...
                                        maxdBStart, dres, mtiEn, dopplerEn, angleEn);

                                    % 从缓冲区移除已处理的数据
                                    buffer = buffer(dataEnd+1:end);
                                    % fprintf('处理后缓冲区剩余: %d 字节\n\n', length(buffer));

                                    foundFrame = true;
                                    break;
                                else
                                    fprintf('数据点数不足\n');
                                end
                            else
                                fprintf('数据字节数不是偶数\n');
                            end
                        else
                            fprintf('帧数据不完整，等待更多数据\n');
                            break;
                        end
                    end
                end

                if ~foundFrame && length(buffer) > 10000
                    % 清除部分旧数据
                    buffer(1:5000) = [];
                    % fprintf('清除部分缓冲区数据，当前大小: %d\n', length(buffer));
                end
            end
        else
            % 没有数据，短暂等待
            pause(0.01);
        end

    catch ME
        fprintf('处理数据时出错: %s\n', ME.message);
        fprintf('错误发生在: %s (第 %d 行)\n', ME.stack(1).name, ME.stack(1).line);
        pause(0.1);
    end
end

%% 清理
if exist('s', 'var') && isvalid(s)
    clear s;
end

% 关闭图形窗口
if ishandle(1)
    close(1);
end

% fprintf('程序结束，共处理 %d 帧数据\n', frameCount);

%% 回调函数
function closeFigure(src, ~)
    global stopFlag;
    stopFlag = true;
    delete(src);
end

function stopButtonCallback(~, ~)
    global stopFlag;
    stopFlag = true;
    fprintf('用户点击了停止按钮\n');
end

%% 处理帧数据的函数 - 完全按照原始代码的显示格式
function processFrameData(frameData, frameN, samples, chirps, n_RX, n_Range, ...
                         maxdBStart, dres, mtiEn, dopplerEn, angleEn)
    persistent rWin vWin angleMax

    % 初始化窗函数
    if isempty(rWin)
        rWin = hanning(samples)';
        vWin = hanning(chirps)';
    end

    % 初始化角度矩阵
    if angleEn && isempty(angleMax)
        angleMax = zeros(n_RX, chirps, 100);
    end

    try
        % 检查数据长度
        expectedSize = samples * n_RX * chirps;
        if length(frameData) < expectedSize
            fprintf('警告: 数据不足\n');
            return;
        end

        % 重塑数据
        samplesArray = reshape(frameData(1:expectedSize), n_RX, samples, chirps);

        % 获取图形窗口
        fig = figure(1);
        if ~isvalid(fig)
            return;
        end

        % 初始化数组
        cRange = zeros(chirps, n_Range, n_RX);
        cVb = zeros(n_Range, chirps, n_RX);

        % 创建时间轴
        dt = (0:1:samples-1);
        df = (0:1:(samples-1));
        dv = (-chirps/2:1:(chirps/2 - 1));

        %% 处理每个RX通道
        for lane = 1:n_RX
            %% 子图1: 时域波形（完全按照原始代码格式）
            subplot(2, 2, lane);
            cla;
            hold off;

            chirpSum = zeros(1, samples);

            % 绘制所有chirp的时域波形
            for chirp = 1:chirps - 1
                if mtiEn == 1
                    chirpData = squeeze(samplesArray(lane, :, chirp+1) - samplesArray(lane, :, chirp));
                else
                    chirpData = squeeze(samplesArray(lane, :, chirp));
                end

                plot(dt, chirpData);
                hold on;

                % 累加用于后续计算
                chirpSum = chirpSum + double(chirpData);

                % 计算距离FFT
                rangFft = fft(chirpData, samples);
                cRange(chirp, :, lane) = rangFft(1:n_Range);
            end

            % 设置图形属性（完全按照原始代码）
            set(gca, 'XLim', [0 dt(samples)]);
            grid on;
            xlabel('采样点');
            ylabel('dBFS');
            str = sprintf('Frame %d  RX %d 时域波形', frameN, lane);
            title(str);

            %% 子图2: 频谱（完全按照原始代码格式）
            subplot(2, 2, 2 + lane);
            cla;
            hold off;

            % 计算并绘制每个chirp的频谱
            for chirp = 1:chirps - 1
                if mtiEn == 1
                    chirpData = squeeze(samplesArray(lane, :, chirp+1) - samplesArray(lane, :, chirp));
                else
                    chirpData = squeeze(samplesArray(lane, :, chirp));
                end

                % 加窗并计算FFT
                chirpDataWin = double(chirpData) .* rWin;
                dfft = fft(chirpDataWin, samples);

                % 计算真实幅值和dBFS（完全按照原始代码）
                absDfft = abs(dfft) .* [1, 2 .* ones(1, samples - 1)] / samples;
                dBFSfft = 20*log10(absDfft/32768);

                % 绘制频谱
                plot(df(1:n_Range), dBFSfft(1:n_Range));
                hold on;
            end

            % 标注最大值点（使用最后一个chirp的数据）
            if chirps > 1
                if mtiEn == 1
                    chirpData = squeeze(samplesArray(lane, :, chirps) - samplesArray(lane, :, chirps-1));
                else
                    chirpData = squeeze(samplesArray(lane, :, chirps-1));
                end

                chirpDataWin = double(chirpData) .* rWin;
                dfft = fft(chirpDataWin, samples);
                absDfft = abs(dfft) .* [1, 2 .* ones(1, samples - 1)] / samples;
                dBFSfft = 20*log10(absDfft/32768);

                % 查找最大值（从指定位置开始）
                [dBFSmax, idx] = max(dBFSfft(maxdBStart:n_Range));
                idMax = maxdBStart + idx - 1;
                dfmax = df(idMax);

                % 标注点
                markerText = sprintf(' Marker:%.2fdB @ %.3f米', dBFSmax, dfmax * dres);
                plot(dfmax, dBFSmax, 'r.', 'MarkerSize', 20);
                text(df(2), -10, markerText);
            end

            % 设置图形属性（完全按照原始代码）
            grid on;
            axis([0 df(n_Range+1) -150 0]);
            str = sprintf('距离=频点 x %.3f米', dres);
            xlabel(str);
            ylabel('dBFS');
            str = sprintf('Frame %d  RX %d 频谱', frameN, lane);
            title(str);

            %% 计算速度维信息（如果启用）
            if dopplerEn
                % 计算每个range bin的速度谱
                for rb = 1:n_Range
                    cRbData = cRange(:, rb, lane);
                    cRbData = cRbData .* vWin';
                    vFft = fft(cRbData, chirps);
                    vFft = fftshift(vFft);
                    cVb(rb, :, lane) = vFft;
                end
            end

            %% 记录相位信息（如果启用）
            if angleEn && chirps > 1
                % 只保存最近100帧
                currentIdx = mod(frameN-1, 100) + 1;
                for chirp = 1:chirps
                    if idMax <= n_Range
                        angleMax(lane, chirp, currentIdx) = rad2deg(angle(cRange(chirp, idMax, lane)));
                    end
                end
            end
        end

        %% 显示多普勒图（如果启用）
        if dopplerEn
            if ~ishandle(2)
                figure(2);
                set(gcf, 'WindowStyle', 'normal');
            end
            figure(2);
            for lane = 1:n_RX
                subplot(1, 2, lane);
                cla;

                % 创建网格
                [X, Y] = meshgrid((-chirps/2:chirps/2-1) * vres, (0:n_Range-1) * dres);

                % 绘制热力图
                pcolor(X, Y, abs(cVb(:, :, lane)));
                ylabel('距离(m)');
                xlabel('速度(Km/h)');

                str = sprintf('Frame %d RX %d 多普勒图', frameN, lane);
                title(str);
            end
        end

        %% 显示相位图（如果启用）
        if angleEn
            if ~ishandle(3)
                figure(3);
                set(gcf, 'WindowStyle', 'normal');
            end
            figure(3);
            for lane = 1:n_RX
                subplot(2, 1, lane);
                cla;
                hold off;

                % 绘制相位
                for chirp = 1:chirps
                    cAngle = squeeze(angleMax(lane, chirp, :));
                    plot(cAngle(1:min(frameN, 100)));
                    hold on;
                end

                str = sprintf('RX %d 相位图', lane);
                title(str);
                set(gca, 'YLim', [-200 200]);
            end
        end

        % 强制刷新显示
        drawnow;
        
    catch ME
        fprintf('处理帧 %d 时出错: %s\n', frameN, ME.message);
        fprintf('错误发生在: %s (第 %d 行)\n', ME.stack(1).name, ME.stack(1).line);
    end
end
