clc
clear 
close all

%% 文件名
fileName = 'AT6010/Receive.bin';% 输入Data文件名

%% 帧头
strHead = 'FF7F02203C004608';%小端排列帧头

%% 按字节格式读取输入文件
fd = fopen(fileName, 'rb');% 打开文件
fileByte = fread(fd, 'uint8', 0, 'ieee-le');% 按格式读取文件
fclose(fd);% 关闭文件

hexstr = dec2hex(fileByte);
hexstr = reshape(hexstr.',[],1).';
framePos = strfind(hexstr,strHead);%搜索帧头
fileSize = length(fileByte);

%% 预设参数
fs = 4;%测试信号采样频率
chirps = 8;%帧内chirp数量
samples = 256;%chirp内采样点数量，也是FFT点数
fft_type = 2; %1=rfft; 2=cfft
RB = samples;%输出前多少个RangeBin,1~chirpFftPoint-1
N = samples; %距离向FFT点数

%% 以下数据请谨慎修改
frameMin = 1;%显示起始帧号
frameMax = 1;%length(framePos);% 显示结束帧号
maxdBStart = 1;%最后一个Chirp的最大幅值频点搜索起始位置,1~chirpRbCn

%%帧参数约束
if (frameMax < frameMin)
    fprintf('Max frameN = %d\n', length(framePos));
end
if (frameMax > length(framePos))
    frameMax = length(framePos);
    fprintf('Max frameN = %d\n', length(framePos));
end

fres = fs / N;%FFT频率分辨率
dt=(0:1:samples-1);
df=(0:1:(N-1));% 快时间维（距离）频点分布
dv=(-chirps/2:1:(chirps / 2 -1));% 快时间维（距离）频点分布
cRange = zeros(chirps,RB,fft_type);
cVb = zeros(RB, chirps, fft_type);
rWin = hanning(N);rWin = rWin';%距离维窗序列
vWin = hanning(chirps); vWin = vWin';%速度维窗序列

if (RB < N)
    dfIdxMax = df(RB+1);
else
    dfIdxMax = df(N);
end

fprintf('Max frameN = %d, analyze frame %d~%d\n', length(framePos), frameMin, frameMax);

%% 按帧循环显示并输出gif图像
rawSize  = samples * fft_type * chirps;%FFT前数据个数
rangeSize = RB * 2 * chirps;%FFT后数据个数
frameSize = rawSize + rangeSize;

for frameN=frameMin:frameMax
    if (frameN < frameMax)
        fByte = (framePos(frameN + 1) - 1)/2 - (framePos(frameN) - 1)/2;
        if (fByte ~= (280 + frameSize * 2))
            fprintf('Frame %d Data length error found!\n', frameN);
            continue;
        end
    end
    skip = (framePos(frameN) - 1)/2 + 280;%文件偏移量
    rend = skip + rawSize * 2; 
    fend = skip + frameSize * 2;%当前帧结束位置

    if (fend <= fileSize)
        %% 取得当前帧数据
        rawData = typecast(uint8(fileByte(skip + 1 : rend)),'int16');
        rawData = double(rawData);
        rangeData = typecast(uint8(fileByte(rend + 1 : fend)),'int16');
        rangeData = double(rangeData);

        rawArray = reshape(rawData(1:rawSize), fft_type, samples, chirps);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放
        rangeArray = reshape(rangeData(1:rangeSize), 2, RB, chirps);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放
        
        lane = 1;
        fig = figure(1); 
        subplot(2,2,1); hold off;
        str = sprintf('Frame %d 虚部波形', frameN);% 显示的标题
        subplot(2,2,1); hold on;
        set(gca,'XLim',[0 dt(samples)]);%单独设置X轴的数据显示范围 %set(gca,'YLim',[-1000 4000]);%单独设置X轴的数据显示范围
        grid on; title(str);
        
        subplot(2,2,2); hold off;
        str = sprintf('Frame %d 实部波形', frameN);% 显示的标题
        subplot(2,2,2); hold on;
        set(gca,'XLim',[0 dt(samples)]);%单独设置X轴的数据显示范围 %set(gca,'YLim',[-1000 4000]);%单独设置X轴的数据显示范围
        grid on; title(str);
        
        subplot(2,2,3); hold off;
        set(gca,'XLim',[0 dfIdxMax]);%单独设置X轴的数据显示范围
        str = sprintf('Frame %d AT 频谱', frameN);% 显示的标题
        title(str);grid on;

        subplot(2,2,4); hold off;
        set(gca,'XLim',[0 dfIdxMax]);%单独设置X轴的数据显示范围
        str = sprintf('Frame %d PC 频谱', frameN);% 显示的标题
        title(str);grid on;
        
        chirpImg = zeros(1, samples);
        for chirp=1:chirps
            if (fft_type == 1)
                chirpReal = squeeze(rawArray(1, :, chirp));%取得输入实部
            else
                chirpImg = squeeze(rawArray(1, :, chirp));%取得输入虚部
                chirpReal = squeeze(rawArray(2, :, chirp));%取得输入实部
            end
            chirpData = chirpReal + 1i * chirpImg; %输入数据虚部在前[31:16]I，[15:0]Q
            subplot(2,2,1); hold on; plot(dt, chirpImg);%显示输入虚部
            subplot(2,2,2); hold on; plot(dt, chirpReal);%显示输入实部
            
            rangeImge = squeeze(rangeArray(1, :, chirp));%取得输出虚部
            rangeReal = squeeze(rangeArray(2, :, chirp));%取得输出实部
            atRange = rangeReal + 1i * rangeImge;%输出数据虚部在前[31:16]I，[15:0]Q
            absAtRange = abs(atRange);
            subplot(2,2,3); hold on; plot(df(1:RB), absAtRange); hold on
            
            %chirpData = chirpData .* rWin;
            pcRange = fft(chirpData, N);%cRange(chirp,:,lane)';% 快时间维（距离）FFT数据, FFT点数与chirp采样点数相同
            %pcRange = fftshift(pcRange);
            absPcRange = abs(pcRange)/N;% 取得真实幅值
            subplot(2,2,4); hold on; plot(df(1:RB), absPcRange(1:RB)); hold on
        end
        
        % 标注点信息
        subplot(2,2,3); hold on;
        [fmax, idx] = max(absAtRange(maxdBStart:RB));% 找出最大值及其下标
        idMax = maxdBStart + idx - 1;
        if (idMax > N/2)
            dfmax = -(N - idMax + 1) * fres;
        else
            dfmax = df(idMax) * fres;
        end
        markerText = sprintf('%.2f @ %.2fHz %.2f°',  fmax, dfmax, angle(atRange(idMax))*180/pi);
        plot(df(idMax), fmax, 'r.','MarkerSize', 20);
        text(df(2), fmax, markerText); % 在图上标记最大值
        
        % 标注点信息
        subplot(2,2,4); hold on;
        [fmax, idx] = max(absPcRange(maxdBStart:RB));% 找出最大值及其下标
        idMax = maxdBStart + idx - 1;
        if (idMax > N/2)
            dfmax = -(N - idMax + 1) * fres;
        else
            dfmax = df(idMax) * fres;
        end
        markerText = sprintf('%.2f @ %.2fHz %.2f°',  fmax, dfmax, angle(pcRange(idMax))*180/pi);
        plot(df(idMax), fmax, 'r.','MarkerSize', 20);
        text(df(2), fmax, markerText); % 在图上标记最大值
    else
       fprintf('frameN %d data length error!\n', frameN); 
    end
    %pause(0.01);
end

fprintf('Data analyze finish, last frame %d\n', frameN);