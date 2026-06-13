clc
clear 
close all

%{
ADC数据格式为int16,256点两路数据依次排列如下:
chirp0_rx1_sample0, chirp0_rx2_sample0, ... chirp0_rx1_sample255, chirp0_rx2_sample255,
chirp1_rx1_sample0, chirp1_rx2_sample0, ... chirp1_rx1_sample255, chirp1_rx2_sample255,
chirp2_rx1_sample0, chirp2_rx2_sample0, ... chirp2_rx1_sample255, chirp2_rx2_sample255,
...
chirpN_rx1_sample0, chirpN_rx2_sample0, ... chirpN_rx1_sample255, chirpN_rx2_sample255,
%}

%% 文件名
fileName = 'AT2410/Receive.bin';% 输入Data文件名
[path, name] = fileparts(fileName);
gifName = [path, '/', name, '.gif']; % 输出文件名
gifOutEn = 1;%0=不输出gif图像,1=输出gif图像
dopplerEn = 0;%0=不输出多普勒图像,1=输出多普勒图像
angleEn = 0;%0=不输出peak点相位图像,1=输出peak点相位图像
mtiEn = 0;%0=不消除静态目标,1=消除静态目标

%% 帧头
strHead = 'FF7F02203C004608';%小端排列帧头

%% 按字节格式读取输入文件
fd = fopen(fileName, 'rb');% 打开文件
fileByte = fread(fd, 'uint8', 0, 'ieee-le');% 按格式读取文件
fclose(fd);% 关闭文件

hexstr = dec2hex(fileByte);
hexstr = reshape(hexstr.',[],1).';
framePos = strfind(hexstr,strHead);%搜索帧头

%% 直接指定250MHz带宽参数
% start_freq_mhz     = 24008;
% chirp_num          = 64;
% rise_step_time     = 4;
% rise_step_freq_khz = 100;
% rise_step_num      = 2100;
% gap_time           = 1163;
% samples  = 512;%距离向FFT点数
% chirpRbCn = 64;%输出前多少个RangeBin,1~chirpFftPoint-1

start_freq_mhz     = 24008;
chirp_num          = 64;
rise_step_time     = 4;
rise_step_freq_khz = 200;
rise_step_num      = 2100;
gap_time           = 1956;
samples  = 512;%距离向FFT点数
chirpRbCn = 64;%输出前多少个RangeBin,1~chirpFftPoint-1

%%
c =3.0e8;
f0 = start_freq_mhz * 1000000;%初始频率
fs = 5.2e6;%采样率
lambda=c/f0;   %雷达信号波长
chirps = chirp_num; %每帧脉冲数

B = rise_step_freq_khz * rise_step_num * 1000; %调频带宽
N = samples; %距离向FFT点数
T = (rise_step_time * rise_step_num) * 12.5 / 1000000000;%采样时间
Tc = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;%chirp总周期
M = chirps;%速度维FFT点数
K = B / T;       %调频斜率
Tf = Tc * M;%帧周期
vres = lambda/ (2 * Tf) * 3.6;% 速度分辨率 Km/h
fres = fs / N;%FFT频率分辨率
dres = (c * T * fres)/ (2 * B);% 距离分辨率

%%
n_Range = chirpRbCn;%fix(N/2);%输出前多少个RangeBin,1~chirpFftPoint-1
n_RX = 2;      %RX天线通道数

%%
%n_RX = 2;        %RX天线通道数
% n_Range = min(20,samples/2);%输出前chirpRbCn+1个RangeBin,1~chirpFftPoint-1
%n_Range = fix(N/2);%输出前多少个RangeBin,1~chirpFftPoint-1
frameMin = 1;%显示起始帧号
frameMax = length(framePos);% 显示结束帧号
maxdBStart = 3;%最后一个Chirp的最大幅值频点搜索起始位置,1~chirpRbCn

%%帧参数约束
if (frameMax < frameMin)
    fprintf('Max frameN = %d\n', length(framePos));
end
if (frameMax > length(framePos))
    frameMax = length(framePos);
    fprintf('Max frameN = %d\n', length(framePos));
end

fprintf('Max frameN = %d\n', length(framePos));
fprintf('%d fft @ %d chirps per frame and ', N, chirps);
fprintf('%d lane per chirp and output %d bins\n', n_RX, n_Range);
fprintf('Adc sample rate = %.2fMHz\n', fs/1000000);
fprintf('Chirp Bandwidth = %.2fMHz\n', B / 1000000);
fprintf('Chirp interval  = %.2fuS\n', Tc * 1000000);
fprintf('Maximum amplitude search start at %d\n', maxdBStart); 

angleMax = zeros(n_RX, chirps, frameMax);

%% 按帧循环显示并输出gif图像
frameSize = samples * n_RX * chirps;%帧数据量大小
for frameN=frameMin:frameMax
    if (frameN < frameMax)
        fByte = (framePos(frameN + 1) - 1)/2 - (framePos(frameN) - 1)/2;
        if (fByte ~= (280 + frameSize * 2))
            fprintf('Frame %d Data length error found!\n', frameN);
            continue;
        end
    end
    skip = (framePos(frameN) - 1)/2 + 280;%文件偏移量

    %% 按ADC采样值格式读取输入文件
    fd = fopen(fileName, 'rb');% 打开文件
    fseek(fd, skip, -1);
    fileData = fread(fd, inf, 'int16', 'ieee-le');% 按格式读取文件
    fclose(fd);% 关闭文件

    %% 按通道解析采样点数据到三维向量frame中,按"行x列x纵"排列，列(col)为快时间维chirp数据，行(row)为chirp的慢时间维，纵(dep)为帧维度
    if (length(fileData) >= frameSize)
        samplesArray = reshape(fileData(1:frameSize), n_RX, samples, chirps);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放    
 
        figure(1);
        dt=(0:1:samples-1);
        dv=(-chirps/2:1:(chirps / 2 -1));% 快时间维（距离）频点分布
        cRange = zeros(chirps,n_Range,n_RX);
        cVb = zeros(n_Range, chirps, n_RX);
        rWin = hanning(N); rWin = rWin';%距离维窗序列   
        vWin = hanning(chirps); vWin = vWin';%速度维窗序列
    
        for lane=1:n_RX
            fig = figure(1); 
            str = sprintf('Frame %d  RX %d 时域波形', frameN, lane);% 显示的标题
            subplot(2,2,lane); hold off;
            chirpSum = zeros(1, N);
            for chirp=1:chirps - 1
                if (mtiEn == 0)
                chirpData = squeeze(samplesArray(lane, :, chirp));%
                else
                chirpData = squeeze(samplesArray(lane, :, chirp+1) - samplesArray(lane, :, chirp));%
                end
                %chirpData = chirpData .* rWin;
                %chirpData = detrend(chirpData);%去掉DC分量
                plot(dt, chirpData);hold on
                rangFft = fft(chirpData, N);% 快时间维（距离）FFT数据, FFT点数与chirp采样点数相同
                cRange(chirp,:,lane) = rangFft(1:n_Range);
            end
            set(gca,'XLim',[0 dt(samples)]);%单独设置X轴的数据显示范围 %set(gca,'YLim',[-1000 4000]);%单独设置Y轴的数据显示范围
            grid on; xlabel('Sample');  ylabel('Value'); title(str);
            
            subplot(2,2,2 + lane); hold off;    
            for chirp=1:chirps - 1
                if (mtiEn == 0)
                    chirpData = squeeze(samplesArray(lane, :, chirp));
                else
                    chirpData = squeeze(samplesArray(lane, :, chirp+1) - samplesArray(lane, :, chirp));%
                end
                chirpData = chirpData .* rWin;
                dfft = fft(chirpData, N);%cRange(chirp,:,lane)';% 快时间维（距离）FFT数据, FFT点数与chirp采样点数相同
                absDfft = abs(dfft) .* [1, 2 .* ones(1, N - 1)] / N ;% 取得真实幅值
                dBFSfft = 20*log10(absDfft/32768);
                df=(0:1:(N-1));% 快时间维（距离）频点分布
                plot(df(1:n_Range), dBFSfft(1:n_Range)); hold on
            end
            
            % 标注点信息
            [dBFSmax, idx] = max(dBFSfft(maxdBStart:n_Range+1));% 找出最大值及其下标
            idMax = maxdBStart + idx - 1;
            
            dfmax = df(idMax);
            markerText = sprintf(' Marker:%.2fdB @ %.3f米)',  dBFSmax, dfmax * dres);
            plot(dfmax, dBFSmax, 'r.','MarkerSize', 20);
            text(df(2), -10, markerText); % 在图上标记最大值

            %设置x轴范围和刻度
            grid on; 
            axis([0 df(n_Range+1) -150 0]);%设置坐标轴显示范围 %set(gca,'XLim',[0 df(plotRbCn+1)]);%单独设置X轴的数据显示范围
            str = sprintf('距离=频点 x %.3f米', dres);% 显示的标题 %set(gca,'XTick',(0:df(2):df(chirpRbCn)));%设置要显示X轴坐标刻度
            xlabel(str); ylabel('dBFS');
            str = sprintf('Frame %d  RX %d 频谱', frameN, lane);% 显示的标题
            title(str);
            
            % 记录速度维信息
            for rb=1:n_Range
                cRbData = cRange(:, rb, lane);
                cRbData = cRbData';
                cRbData = cRbData .* vWin;
                vFft = fft(cRbData, chirps);
                vFft = fftshift(vFft);
                cVb(rb, :, lane) = vFft;
            end
            
            %记录相位信息
            %idMax = 17;
            for chirp=1:chirps
                angleMax(lane, chirp, frameN) = rad2deg(angle(cRange(chirp, idMax, lane)));
            end
            
            if (dopplerEn == 1)
                figure(2);
                subplot(1,2,lane); hold off;
                [X,Y]=meshgrid((-M/2:M/2-1) * vres, (0:n_Range-1)*dres); % meshgrid(x,y)生成length(y)行length(x)列的二维向量X,Y
                %mesh(X,Y,(abs(cVb(:,:, lane)))); view(-15,50);ylabel('距离(m)');xlabel('速度(Km/h)');zlabel('信号幅值'); view(-15,50);%三维方式呈现
                pcolor(X,Y,(abs(cVb(:,:, lane))));ylabel('距离(m)');xlabel('速度(Km/h)');%二维热力图方式呈现
                dTick = round((0:n_Range-1) .* 100 .* dres) ./ 100;
                %set(gca,'YTick',dTick);%设置要显示Y轴坐标刻度
                str = sprintf('Frame %d RX %d 多普勒图', frameN, lane);% 显示的标题
                title(str); 
            end
        end
        
        if (angleEn == 1)
            figure(3);
            for lane=1:n_RX
                subplot(2,1,lane); hold off;  
                for chirp=1:chirps
                    cAngle = squeeze(angleMax(lane, chirp, :));
                    plot(cAngle(1:frameMax)); hold on
                end
                str = sprintf('RX %d 相位图', lane);% 显示的标题
                title(str);
                set(gca,'YLim',[-200 200]);%单独设置Y轴的数据显示范围
            end            
        end
        
        if (gifOutEn == 1)%制作动画
            frame = getframe(fig);
            im{frameN} = frame2im(frame);
            [A,map] = rgb2ind(im{frameN},256); %将 RGB 图像转换为索引图像 A。map 最多包含 n 个颜色。
            if (frameN == frameMin)
                imwrite(A,map,gifName,'gif','LoopCount',Inf,'DelayTime',0.1);%'DelayTime'为每帧图像播放时间
            else
                imwrite(A,map,gifName,'gif','WriteMode','append','DelayTime',0.1);
            end
        end
    else
        fprintf('Frame %d Data length error found!\n', frameN);
    end
    pause(0.1);
end;
