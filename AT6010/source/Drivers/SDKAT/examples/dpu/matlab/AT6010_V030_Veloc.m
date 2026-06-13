clc
clear 
close all

%{
# DATAFORMAT
  - eg: rangefft: 256, dopplerfft: 64  valid rb: 60, chirp num :64
   
|        | v0   | v1   |v2   | v3  | ...| v63|
|------  | -----| -----|-----| --- |----|---- |
|**r0**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**r1**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**r2**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**r3**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**...** | ...  | ...  |...  |...  | ...| ...|
|**r59** | vb0  | vb1  |vb3  |vb4  | ...|vb63|

**note**: vb:32bit IQ DATA, I:S16,Q:S16
%}

%% 预设参数
fileName = 'AT6010/Receive.bin';% 输入Data文件名
[path, name] = fileparts(fileName);
gifName = [path, '/', name, '.gif']; % 输出文件名
strHead = 'FF7F02623C004608';%小端排列帧头
figureEn = 1;%1=对数据进行绘图展示；0=对数据不进行绘图展示
gifOutEn = 1;%1=对绘图进行gif输出；0=对绘图不进行gif输出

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
% n_Range = 64;%输出前多少个RangeBin,1~chirpFftPoint-1

%% 直接指定5GHz带宽参数
start_freq_mhz     = 59000;
chirp_num          = 16;
rise_step_time     = 1;
rise_step_freq_khz = 1136;
rise_step_num      = 4400;
gap_time           = 1010;
samples = 512;%距离向FFT点数
n_Range = 64;%输出前多少个RangeBin,1~chirpFftPoint-1
n_RX = 2;      %RX天线通道数

%% 以下参数请勿修改
n_chirps = chirp_num; %每帧脉冲数
c =3.0e8;
f0 = start_freq_mhz * 1000000;%初始频率
fs = 10e6;%采样率
B = rise_step_freq_khz * rise_step_num * 1000; %调频带宽
T = (rise_step_time * rise_step_num) * 12.5 / 1000000000;%采样时间
Tc = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;%chirp总周期
N = samples; %距离向FFT点数
M = n_chirps;%速度维FFT点数
K = B / T;       %调频斜率
Tf = Tc * M;%帧周期
lambda=c/f0;   %雷达信号波长
vres = lambda/ (2 * Tf);% 速度分辨率 m/s
fres = fs / N;%FFT频率分辨率
dres = (c * T * fres)/ (2 * B);% 距离分辨率

%% 以下数据请谨慎修改
frameMin = 1;%显示起始帧号
frameMax = length(framePos);% 显示结束帧号
%maxdBStart = 4;%最后一个Chirp的最大幅值频点搜索起始位置,1~chirpRbCn

%%帧参数约束
if (frameMax < frameMin)
    fprintf('Max frameN = %d\n', length(framePos));
end
if (frameMax > length(framePos))
    frameMax = length(framePos);
    fprintf('Max frameN = %d\n', length(framePos));
end

fprintf('Max frameN = %d\n', length(framePos));
fprintf('%d fft @ %d chirps per frame and ', N, n_chirps);
fprintf('%d lane per chirp and output %d bins\n', n_RX, n_Range);
fprintf('Adc sample rate = %.2fMHz\n', fs/1000000);
fprintf('Chirp Bandwidth = %.2fMHz\n', B / 1000000);
fprintf('Chirp interval  = %.2fuS\n', Tc * 1000000);
fprintf('fres = %.3fKHz, dres = %.3fm, vres = %.3fm/s\n', fres/1000, dres, vres);
%fprintf('Maximum amplitude search start at %d\n', maxdBStart);

%% 按帧循环显示并输出gif图像
frameSize = (2 * n_chirps * n_Range * n_RX);%帧数据量大小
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

        frameArray = reshape(frameData(1:frameSize), 2, n_chirps, n_Range, n_RX);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放
        df=(0:1:(N-1));% 快时间维（距离）频点分布
        cVb = zeros(n_Range, n_chirps);
        if ((figureEn == 1) || (gifOutEn == 1))
            fig = figure (1); hold off;
        end
        for rx=1:n_RX
            for rb=1:n_Range
                image = squeeze(frameArray(1,:, rb, rx));%取出最后一个RX通道的vb虚部
                real = squeeze(frameArray(2,:, rb, rx));%取出最后一个RX通道的vb实部
                cVb(rb, :) = fftshift(real + 1i .* image);
            end
            if ((figureEn == 1) || (gifOutEn == 1))
                if (n_RX ~= 1)
                    subplot(1,n_RX,rx); hold off;
                end            
                [X,Y]=meshgrid((-M/2:M/2-1) * vres, (0:n_Range-1)*dres);%meshgrid(x,y)生成length(y)行length(x)列的二维向量X,Y
                %mesh(X,Y,(abs(cVb))); view(-100,10);ylabel('距离(m)');xlabel('速度(m/s)');zlabel('信号幅值'); view(-10,30);%三维方式呈现
                pcolor(X,Y,(abs(cVb)));ylabel('距离(m)');xlabel('速度(m/s)');%二维热力图方式呈现
                %dTick = round((0:n_Range-1) .* 100 .* dres) ./ 100; set(gca,'YTick',dTick);%设置要显示Y轴坐标刻度
                str = sprintf('Frame%d Rx%d 多普勒图', frameN, rx);% 显示的标题
                title(str);
            end
        end
        
        if (gifOutEn == 1) %制作动画
            frame = getframe(fig);
            im{frameN} = frame2im(frame);
            [A,map] = rgb2ind(im{frameN},256); %将 RGB 图像转换为索引图像 A。map 最多包含 n 个颜色。
            if frameN == 1
                imwrite(A,map,gifName,'gif','LoopCount',Inf,'DelayTime',0.1);%'DelayTime'为每帧图像播放时间
            else
                imwrite(A,map,gifName,'gif','WriteMode','append','DelayTime',0.1);
            end
        end
    else
        fprintf('Frame %d Data length error found!\r\n', frameN);
    end
    %pause(0.01);
end

fprintf('Data analyze finish, last frame %d\n', frameN);
