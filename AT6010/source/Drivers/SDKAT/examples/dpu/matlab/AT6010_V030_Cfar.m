clc
clear 
close all

%{
eg: rangefft: 512, dopplerfft: 64  valid rb: 60, chirp num :64 cfar:ca_cfar
|        | v0   | v1   |v2   | v3  | ...| v63|
|------  | -----| -----|-----| --- |----|---- |
|**r0**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**r1**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**r2**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**r3**  | vb0  | vb1  |vb3  |vb4  | ...|vb63|
|**...** | ...     | ...    |...   |...|.....|
|**r60** | vb0  | vb1  |vb3  |vb4  | ...|vb63|

dopper fft map to cfar bitmap 

|        | bitmap0                | bitmap1               |
|------  | -----                  |   ----                |
|**r0**  | bit0_vb0 ...bit31_vb31 | bit0_vb32...bit31_vb63|
|**r1**  | bit0_vb0 ...bit31_vb31 | bit0_vb32...bit31_vb63|
|**r2**  | bit0_vb0 ...bit31_vb31 | bit0_vb32...bit31_vb63|
|**r3**  | bit0_vb0 ...bit31_vb31 | bit0_vb32...bit31_vb63|
|**...** | bit0_vb0 ...bit31_vb31 | bit0_vb32...bit31_vb63|
|**r60** | bit0_vb0 ...bit31_vb31 | bit0_vb32...bit31_vb63|
%}

%% 预设参数
fileName = 'AT6010/Receive.bin';% 输入Data文件名
[path, name] = fileparts(fileName);
datafile  = fileName; % log文件名
gifName = [path, '/', name, '.gif']; % 输出文件名
gifOutEn = 1;%0=不输出gif图像,1=输出gif图像
rdmOutEn = 1;%0=不输出多普勒图像,1=输出多普勒图像
cbmOutEn = 1;%0=不输出CFAR图像,1=输出CFAR图像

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
% chirp_num          = 128;
% rise_step_time     = 2;
% rise_step_freq_khz = 830;
% rise_step_num      = 1200;
% gap_time           = 880;
% samples = 256;%距离向FFT点数
% n_Range = 30;%输出前多少个RangeBin,1~chirpFftPoint-1
% n_RX = 1;    %RX天线通道数

%% 直接指定5GHz带宽参数
start_freq_mhz     = 59000;
chirp_num          = 64;
rise_step_time     = 1;
rise_step_freq_khz = 1136;
rise_step_num      = 4400;
gap_time           = 1010;
samples = 512;%距离向FFT点数
n_Range = 96;%输出前多少个RangeBin,1~chirpFftPoint-1
n_RX = 1;    %RX天线通道数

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

%% 帧参数约束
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

%% 按帧循环显示并输出gif图像
rdmSize = n_chirps * n_Range * n_RX * 2;%帧数据个数
cbmByte = n_Range * fix((n_chirps + 31) / 32) * 4;%位图字节数
frameByte = rdmSize * 2 + cbmByte;%总字节数
for frameN=frameMin:frameMax
    if (frameN < frameMax)
        fByte = (framePos(frameN + 1) - 1)/2 - (framePos(frameN) - 1)/2;
        if (fByte ~= (280 + frameByte))
            fprintf('Frame %d Data length error found!\n', frameN);
            continue;
        end
    end
    skip = (framePos(frameN) - 1)/2 + 280;%文件偏移量
    fend = skip + frameByte;%当前帧结束位置

    if (fend <= fileSize)
        if (rdmOutEn == 1) % 取得rdm数据并处理
            rdmData = typecast(uint8(fileByte(skip + 1 : skip + rdmSize * 2)),'int16');
            rdmData = double(rdmData);
            rdmArray = reshape(rdmData(1:rdmSize), 2, n_chirps, n_Range, n_RX);% 按照列的顺序进行转换的，也就是第一列读完，读第二列，按列存放
    
            df=(0:1:(N-1));% 快时间维（距离）频点分布
            cVb = zeros(n_Range, n_chirps);
            for rb=1:n_Range
                image = squeeze(rdmArray(1,:, rb, n_RX));%取出最后一个RX通道的vb虚部
                real = squeeze(rdmArray(2,:, rb, n_RX));%取出最后一个RX通道的vb实部
                cVb(rb, :) = fftshift(real + 1i .* image);
            end

            % 绘图
            fig = figure (1); hold off;
            cVb = cVb';
            [X,Y]=meshgrid((0:n_Range-1)*dres, (-M/2:M/2-1) * vres);
            mesh(X,Y,(abs(cVb))); 
            view(-60,30);
            set(gca,'YDir','reverse'); %将y轴方向设置为反向
            xlabel('距离(m)');ylabel('速度(m/s)');zlabel('信号幅值');
            str = sprintf('Frame%d 多普勒图', frameN);% 显示的标题
            title(str);
        end

        if (cbmOutEn == 1) % 取得cfar数据并处理         
            bitmap = fileByte(skip + rdmSize * 2 + 1 : skip + frameByte);
            bitmap = dec2bin(bitmap,8);
            bitmap = fliplr(bitmap);
            bitmap = reshape (bitmap',[],1);
            bitmap = bin2dec(bitmap);
            bitmap = reshape(bitmap, fix((n_chirps + 31) / 32) * 32, n_Range);
            bitmap = bitmap';
            for rb=1:n_Range
                bitmap(rb, :) = fftshift(bitmap(rb, :));
            end
            [X,Y]=meshgrid((0:n_Range-1)*dres, (-M/2:M/2-1) * vres);
            
            % 绘图
            fig = figure (2); hold off;
            mesh(X,Y,bitmap');
            view(-60,30);
            set(gca,'YDir','reverse'); %将y轴方向设置为反向
            set(gca,'ZLim',[0 1]);%单独设置X轴的数据显示范围
            xlabel('距离(m)');ylabel('速度(m/s)');zlabel('信号幅值');
            str = sprintf('Frame%d Cfar-BitMap图', frameN);% 显示的标题;
            title(str);
        end
                
        if ((gifOutEn == 1) && ((rdmOutEn == 1) || (cbmOutEn == 1))) % 制作动画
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
