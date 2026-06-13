clc
clear 
close all

%{
接收通道/NUM_ANT:2
扫频次数/CHIRP:16
输出Range/OUT_VALID_RB:100
rbx数据格式：[int16 虚部, int16 实部]
数据排列
RX0:
chirp0_rb0	chirp1_rb0	chirp2_rb0	...	chirp15_rb0
chirp0_rb1	chirp1_rb1	chirp2_rb1	...	chirp15_rb1
...
chirp0_rb99	chirp1_rb99	chirp2_rb99	...	chirp15_rb99

RX1:
chirp0_rb0	chirp1_rb0	chirp2_rb0	...	chirp15_rb0
chirp0_rb1	chirp1_rb1	chirp2_rb1	...	chirp15_rb1
...
chirp0_rb99	chirp1_rb99	chirp2_rb99	...	chirp15_rb99
%}


%% 预设参数
fileName = 'AT6010/Receive.bin';% 输入Data文件名
[path, name] = fileparts(fileName);
datafile  = fileName; % log文件名
gifName = [path, '/', name, '.gif']; % 输出文件名
figureEn = 0;%1=对数据进行绘图展示；0=对数据不进行绘图展示
gifOutEn = 1;%1=对绘图进行gif输出；0=对绘图不进行gif输出

%% 帧头
strHead = 'FF7F02623C004608';%小端排列帧头

%% 按字节格式读取输入文件
fd = fopen(fileName, 'rb');% 打开文件
fileByte = fread(fd, 'uint8', 0, 'ieee-le');% 按格式读取文件
fclose(fd);% 关闭文件

hexstr = dec2hex(fileByte);
hexstr = reshape(hexstr.',[],1).';
framePos = strfind(hexstr,strHead);%搜索帧头
fileSize = length(fileByte);

%% 直接指定1GHz带宽参数
% start_freq_mhz     = 62000;
% chirp_num          = 16;
% rise_step_time     = 4;
% rise_step_freq_khz = 830;
% rise_step_num      = 1200;
% gap_time           = 880;
% samples  = 512;%距离向FFT点数
% chirpRbCn = 64;%输出前多少个RangeBin,1~samples-1

%% 直接指定5GHz带宽参数
start_freq_mhz     = 59000;
chirp_num          = 16;
rise_step_time     = 1;
rise_step_freq_khz = 1136;
rise_step_num      = 4400;
gap_time           = 1010;
samples = 512;%距离向FFT点数
n_Range = 64;%输出前多少个RangeBin,1~samples-1
n_RX = 2;      %RX天线通道数

%% 以下参数请勿修改或谨慎修改
chirps = chirp_num; %每帧脉冲数
c =3.0e8;
f0 = start_freq_mhz * 1000000;%初始频率
fs = 10e6;%采样率
B = rise_step_freq_khz * rise_step_num * 1000; %调频带宽
T = (rise_step_time * rise_step_num) * 12.5 / 1000000000;%采样时间
Tc = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;%chirp总周期
N = samples; %距离向FFT点数
M = chirps;%速度维FFT点数
K = B / T;       %调频斜率
Tf = Tc * M;%帧周期
lambda=c/f0;   %雷达信号波长
vres = lambda/ (2 * Tf);% 速度分辨率 m/s
fres = fs / N;%FFT频率分辨率
dres = (c * T * fres)/ (2 * B);% 距离分辨率

%% 以下数据请谨慎修改
frameMin = 1;%显示起始帧号
frameMax = length(framePos);% 显示结束帧号
maxdBStart = 4;%最后一个Chirp的最大幅值频点搜索起始位置,1~chirpRbCn

%最大功率值及信道功率积分统计参数
dBmMaxIdxS = maxdBStart;
dBmMaxIdxE = n_Range;
dBmChIdxS  = 3;
dBmChIdxE  = n_Range;
adcFullVoltage = 1.8; % 单位V，ADC满量程电压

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
fprintf('fres = %.3fKHz, dres = %.3fm, vres = %.3fm/s\n', fres/1000, dres, vres);
fprintf('Maximum amplitude search start at %d\n', maxdBStart);  

%% 按帧循环显示并输出gif图像
frameSize = (2 * n_Range * chirps * n_RX);%帧数据量大小
for frameN=frameMin:frameMax
    if (frameN < frameMax)
        fByte = (framePos(frameN + 1) - 1)/2 - (framePos(frameN) - 1)/2;
        if (fByte ~= (280 + frameSize * 2))
            fprintf('Frame %d Data length error found!\n', frameN);
            continue;
        end
    end
    skip = (framePos(frameN) - 1)/2 + 280;%文件偏移量
    fend = skip + frameSize * 2;%当前帧结束位置

    if (fend <= fileSize)
        %% 取得当前帧数据
        frameData = typecast(uint8(fileByte(skip + 1 : fend)),'int16');
        frameData = double(frameData);

        %% 按通道解析采样点数据到三维向量frameData中,按"行x列x纵"排列，列(col)为快时间维chirp数据，行(row)为chirp的慢时间维，纵(dep)为帧维度
        rangeArray = reshape(frameData(1:frameSize), 2, chirps, n_Range, n_RX);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放
        if ((figureEn == 1) || (gifOutEn == 1))
            fig = figure(1);
        end
        df=(0:1:(N-1));% 快时间维（距离）频点分布
        for lane=1:n_RX
            if ((figureEn == 1) || (gifOutEn == 1))
                subplot(1,n_RX,lane); hold off;
            end

            for chirp=1:chirps
                image = squeeze(rangeArray(1,chirp, :, lane));%取出RangeFFT虚部
                real = squeeze(rangeArray(2,chirp, :, lane));%取出RangeFFT实部
                rangFft=real + 1i .* image; %合成复数
                absfft = abs(rangFft);% 取得幅值
                dBFSfft = 20*log10(absfft(1:n_Range)/32768);
                if ((figureEn == 1) || (gifOutEn == 1))
                    plot(df(1:n_Range), dBFSfft); hold on
                end
            end

            % 标注点信息(dBFS)
            [dBFSmax, idx] = max(dBFSfft(maxdBStart:n_Range));% 找出最大值及其下标
            idxMax = df(maxdBStart + idx - 1);

            if ((figureEn == 1) || (gifOutEn == 1))
                plot(idxMax, dBFSmax, 'r.','MarkerSize', 20); hold on;
                % 标注点信息(dB)
                mwfft = (absfft * adcFullVoltage / 32768) .^2 / 50 * 1000; % mW，计算公式需要确认
                [mwMax, idx2] = max(mwfft(dBmMaxIdxS:dBmMaxIdxE));% 找出最大值及其下标
                markerText = sprintf(' Marker:%.2fdB\n %.6f MHz @ %.3f米\n', dBFSmax, idxMax * fres / 1000000, idxMax * dres);
                text(df(2), -10, markerText); % 在图上标记最大值
    
                grid on;
                %设置x轴范围和刻度        
                axis([0 df(n_Range+1) -100 0]);%设置坐标轴显示范围 
                %set(gca,'XLim',[0 df(chirpRbCn+1)]);%单独设置X轴的数据显示范围
                %set(gca,'XTick',[0:df(2):df(chirpRbCn)]);%设置要显示X轴坐标刻度 %set(gca,'XTickLabel'[0:1:10]);%给X坐标轴设置自定义标签
                str = sprintf('距离=频点 x %.3f米', dres);% 显示的标题
                xlabel(str);
                str = sprintf('Frame%d  RX%d RangeBin', frameN, lane);% 显示的标题
                ylabel('dBFS'); title(str); 
            end
        end

        if (gifOutEn == 1) %制作动画
            frame = getframe(gcf);
            im{frameN} = frame2im(frame);
            [A,map] = rgb2ind(im{frameN},256); %将 RGB 图像转换为索引图像 A。map 最多包含 n 个颜色。
            if frameN == 1
                imwrite(A,map,gifName,'gif','LoopCount',Inf,'DelayTime',0.1);%'DelayTime'为每帧图像播放时间
            else
                imwrite(A,map,gifName,'gif','WriteMode','append','DelayTime',0.1);
            end
        end
    else
        fprintf('Frame %d Data length error found!\n', frameN);
    end
    %pause(0.01);
end

fprintf('Data analyze finish, last frame %d\n', frameN);
