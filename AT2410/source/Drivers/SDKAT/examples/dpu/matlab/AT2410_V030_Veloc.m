clc
clear 
close all

%{
short GsVeloc[RX_ANTS][FFTN_RB][FFTN_VB][2]; /* 二阶FFT变换后的输出缓存 */
# DATAFORMAT
  - eg: rangefft: 256, dopplerfft: 16  valid rb: 64, chirp num :16
   
|        | v0   | v1   |v2   | v3  | ...| v16|
|------  | -----| -----|-----| --- |----|---- |
|**r0**  | vb0  | vb1  |vb3  |vb4  | ...|vb16|
|**r1**  | vb0  | vb1  |vb3  |vb4  | ...|vb16|
|**r2**  | vb0  | vb1  |vb3  |vb4  | ...|vb16|
|**r3**  | vb0  | vb1  |vb3  |vb4  | ...|vb16|
|**...** | ...  | ...  |...  |...  | ...| ...|
|**r64** | vb0  | vb1  |vb3  |vb4  | ...|vb16|

**note**: vb:32bit IQ DATA, I:S16,Q:S16
%}

%% 预设参数
fileName = 'AT2410/Receive.bin';% 输入Data文件名
[path, name] = fileparts(fileName);
gifName = [path, '/', name, '.gif']; % 输出文件名
strHead = 'FF7F02623C004608';%小端排列帧头

%% 按字节格式读取输入文件
fd = fopen(fileName, 'rb');% 打开文件
fileByte = fread(fd, 'uint8', 0, 'ieee-le');% 按格式读取文件
fclose(fd);% 关闭文件

hexstr = dec2hex(fileByte);
hexstr = reshape(hexstr.',[],1).';
framePos = strfind(hexstr,strHead);%搜索帧头

%% 直接指定250MHz带宽参数
start_freq_mhz     = 24008;
chirp_num          = 16;
rise_step_time     = 1;
rise_step_freq_khz = 108;
rise_step_num      = 2163;
gap_time           = 960;
samples  = 256;%距离向FFT点数
chirpRbCn = 64;%输出前多少个RangeBin,1~chirpFftPoint-1
n_RX = 2;      %RX天线通道数

%%
n_chirps = chirp_num; %每帧脉冲数
c =3.0e8;
fs = 10.4e6;%采样率
B =rise_step_freq_khz * 1000 * rise_step_num;       %调频带宽
N = samples; %距离维FFT点数
M = n_chirps;%速度维FFT点数
T =(rise_step_time * rise_step_num) * 12.5 / 1000000000;         %采样时间
K=B/T;       %调频斜率
Tc=(rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;     %chirp总周期
f0=start_freq_mhz*1000000;       %初始频率
lambda=c/f0;   %雷达信号波长
Tf = Tc * M;%帧周期

fres = fs / N;%FFT频率分辨率
dres = (c * T * fres)/ (2 * B);% 距离分辨率
vres = lambda / (2 * Tf);% 速度分辨率

frameMin = 1;%显示起始帧号
frameMax = length(framePos);% 显示结束帧号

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
fprintf('%d lane per chirp and output %d bins\n', n_RX, chirpRbCn);
fprintf('Adc sample rate = %.2fMHz\n', fs/1000000);
fprintf('Chirp Bandwidth = %.2fMHz\n', B / 1000000);
fprintf('Chirp interval  = %.2fuS\n', Tc * 1000000);
fprintf('fres = %.3fKHz, dres = %.3fm, vres = %.3fm/s\n', fres/1000, dres, vres);

%% 按帧循环显示并输出gif图像
frameSize = (2 * n_chirps * chirpRbCn * n_RX);%帧数据量大小
for frameN=frameMin:frameMax
    if (frameN < frameMax)
        fByte = (framePos(frameN + 1) - 1)/2 - (framePos(frameN) - 1)/2;
        if (fByte ~= (280 + frameSize * 2))
            fprintf('Frame %d Data length error found!\n', frameN);
            continue;
        end
    end
    skip = (framePos(frameN) - 1)/2 + 280;%文件偏移量
    %% 按dopplerfft格式读取输入文件
    fd = fopen(fileName, 'rb');% 打开文件
    fseek(fd, skip, -1);
    fileData = fread(fd, inf, 'int16', 'ieee-le');% 按格式读取文件
    fclose(fd);% 关闭文件

    if (length(fileData) >= frameSize)
        frameArray = reshape(fileData(1:frameSize), 2, n_chirps, chirpRbCn, n_RX);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放
        df=(0:1:(N-1));% 快时间维（距离）频点分布
        cVb = zeros(chirpRbCn, n_chirps);
        fig = figure (1); hold off;
        for rx=1:n_RX
            for rb=1:chirpRbCn
                real = squeeze(frameArray(1,:, rb, rx));%取出最后一个RX通道的vb实部
                image = squeeze(frameArray(2,:, rb, rx));%取出最后一个RX通道的vb虚部
                cVb(rb, :) = fftshift(real + 1i .* image);
            end
            if (n_RX ~= 1)
                subplot(1,n_RX,rx); hold off;
            end            
            [X,Y]=meshgrid((-M/2:M/2-1) * vres, (0:chirpRbCn-1)*dres);%meshgrid(x,y)生成length(y)行length(x)列的二维向量X,Y
            %mesh(X,Y,(abs(cVb))); view(-100,10);ylabel('距离(m)');xlabel('速度(m/s)');zlabel('信号幅值'); view(-10,30);%三维方式呈现
            pcolor(X,Y,(abs(cVb)));ylabel('距离(m)');xlabel('速度(m/s)');%二维热力图方式呈现
            %dTick = round((0:n_Range-1) .* 100 .* dres) ./ 100; set(gca,'YTick',dTick);%设置要显示Y轴坐标刻度
            str = sprintf('Frame %d Rx %d 多普勒图', frameN, rx);% 显示的标题
            title(str);
        end
        
        %制作动画
        frame = getframe(fig);
        im{frameN} = frame2im(frame);
        [A,map] = rgb2ind(im{frameN},256); %将 RGB 图像转换为索引图像 A。map 最多包含 n 个颜色。
        if frameN == 1
            imwrite(A,map,gifName,'gif','LoopCount',Inf,'DelayTime',0.1);%'DelayTime'为每帧图像播放时间
        else
            imwrite(A,map,gifName,'gif','WriteMode','append','DelayTime',0.1);
        end
    else
        fprintf('Frame %d Data length error found!\r\n', frameN);
    end
    pause(0.1);
end
