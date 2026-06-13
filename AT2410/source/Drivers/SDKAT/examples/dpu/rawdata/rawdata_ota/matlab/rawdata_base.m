%%  Copyright (c) 2025, Airtouching Intelligence Technology.
 %
 %  All rights reserved.
 %
 %  Redistribution and use in source and binary forms, with or without modification,
 %  are permitted provided that the following conditions are met:
 %
 %  1. Redistributions of source code must retain the above copyright notice, this
 %     list of conditions and the following disclaimer.
 %
 %  2. Redistributions in binary form, except as embedded into a Airtouching
 %     Intelligence Technology integrated circuit in a product or a software update for
 %     such product, must reproduce the above copyright notice, this list of
 %     conditions and the following disclaimer in the documentation and/or other
 %     materials provided with the distribution.
 %
 %  3. Any software provided in binary form under this license must not be reverse
 %     engineered, decompiled, modified and/or disassembled.
 %
 %  THIS SOFTWARE IS PROVIDED BY AIRTOUCHING TECHNOLOGY "AS IS" AND ANY EXPRESS
 %  OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
 %  OF MERCHANTABILITY, NONINFRINGEMENT, AND FITNESS FOR A PARTICULAR PURPOSE ARE
 %  DISCLAIMED. IN NO EVENT SHALL AIRTOUCHING TECHNOLOGY OR CONTRIBUTORS BE
 %  LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
 %  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE
 %  GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
 %  HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT
 %  LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT
 %  OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 %
 %/

%% Data format specification.
%{
The ADC data format is int16, with 256 points of two-channel data arranged sequentially as follows:
chirp0_rx1_sample0, chirp0_rx2_sample0, ... chirp0_rx1_sample255, chirp0_rx2_sample255,
chirp1_rx1_sample0, chirp1_rx2_sample0, ... chirp1_rx1_sample255, chirp1_rx2_sample255,
chirp2_rx1_sample0, chirp2_rx2_sample0, ... chirp2_rx1_sample255, chirp2_rx2_sample255,
...
chirpN_rx1_sample0, chirpN_rx2_sample0, ... chirpN_rx1_sample255, chirpN_rx2_sample255,
%}

clear;                                                                      % Clear workspace variable
close all;                                                                  % Close all graphics Windows
clc;                                                                        % Clear command window

%% specify radar configuration parameters.
start_freq_mhz     = 24000;
chirp_num          = 5;
rise_step_time     = 1;
rise_step_freq_khz = 108;
rise_step_num      = 2163;
gap_time           = 960;

samples            = 256;                                                   % Range FFT points.
chirpRbCn          = 60;                                                    % Output the first few RangeBins, from 1 to chirpFftPoint-1.
rx_num             = 2;                                                     % Number of receive antennas.
frame_head_size    = 280;
data_size = 2 * rx_num * samples * chirp_num;                               % Data length.

%% radar waveform design and resolution
c       = 3.0e8;
f0      = start_freq_mhz * 1000000;                                         % Initial frequency
fs      = 10.4e6;                                                           % Sampling rate
lambda  = c / f0;                                                           % Radar signal wavelength
chirps  = chirp_num;                                                        % Number of pulses per frame

T    = (rise_step_time * rise_step_num) * 12.5 / 1000000000;                % Sampling time
Tc   = (rise_step_time * rise_step_num + gap_time) * 12.5 / 1000000000;     % Total chirp period
B    = rise_step_freq_khz * rise_step_num * 1000;                           % Frequency modulation bandwidth
N    = samples;                                                             % Number of FFT points in the range direction
M    = chirps;                                                              % Doppler FFT points
K    = B / T;                                                               % Frequency sweep slope
Tf   = Tc * M;                                                              % Frame period
vres = lambda / (2 * Tf) * 3.6;                                             % Velocity resolution (in km/h)
fres = fs / N;                                                              % FFT frequency resolution
dres = (c * T * fres) / (2 * B);                                            % Range resolution

%% read data and processing configuration
fileName  = 'AT2410/rawdata_base.log';                                      % Enter Data file name
fid       = fopen(fileName);
data      = fread(fid, 'uint8', 0, 'ieee-le');                              % Read the file according to the format.
data      = dec2hex(data);
data      = reshape(data.',[],1).';
fclose('all');
dopplerEn = 0;                                                              % 0: Choose not to output the Doppler image. 1: Choose to output the Doppler image.
angleEn   = 0;                                                              % 0: Do not output the peak point phase image. 1: Output the peak point phase image.
mtiEn     = 0;                                                              % 0: Do not remove static targets. 1: Remove static targets.

%% frame head and data arrangement
frame_head     = ['FF'; '7F'; '02'; '20'; '3C'; '00'; '46'; '08'];
frame_head     = sprintf('%s', frame_head');
framePos       = strfind(data, frame_head);                                 % Determine the position of the frame header.

%% corresponding frame data selection
frameMin    = 1;                                                            % Display starting frame number.
frameMax    = length(framePos);                                             % Display ending frame number.
maxdBStart  = 3;                                                            % Starting position for searching the maximum amplitude frequency point of Chirp, 1 to chirpRbCn.

if (frameMax < frameMin)                                                    % frame parameter range constraint
    fprintf('Max frameN = %d\n', length(framePos));
end
if (frameMax > length(framePos))
    frameMax = length(framePos);
    fprintf('Max frameN = %d\n', length(framePos));
end

fprintf('Max frameN = %d\n', length(framePos));
fprintf('%d fft @ %d chirps per frame and ', N, chirps);
fprintf('%d lane per chirp and output %d bins\n', rx_num, chirpRbCn);
fprintf('Adc sample rate = %.2fMHz\n', fs/1000000);
fprintf('Chirp Bandwidth = %.2fMHz\n', B / 1000000);
fprintf('Chirp interval  = %.2fuS\n', Tc * 1000000);
fprintf('Maximum amplitude search start at %d\n', maxdBStart);

angleMax = zeros(rx_num, chirps, frameMax);

%% loop through frames and display
for frameN=frameMin:frameMax
    if (frameN < frameMax)
        fByte = (framePos(frameN + 1) - 1)/2 - (framePos(frameN) - 1)/2;
        if (fByte ~= (samples * rx_num * chirps * 2 + frame_head_size))
            fprintf('Frame %d Data length error found!\n', frameN);
            continue;
        end
    end
    skip = (framePos(frameN) - 1)/2 + frame_head_size;

    %% Read the input file according to the ADC sampling value format.
    fd = fopen(fileName, 'rb');                                             % Open the file.
    fseek(fd, skip, -1);
    fileData = fread(fd, inf, 'int16', 'ieee-le');                          % Read the file according to the format.
    fclose(fd);                                                             % Close file.

    %% Parse the sampled data by channel into a 3D vector frame, arranged as "rows x columns x depth," where:
    % Columns (col) represent the fast-time dimension (chirp data),
    % Rows (row) represent the slow-time dimension (chirp),
    % Depth (dep) represents the frame dimension.
    frameSize = samples * rx_num * chirps;                                  % Frame data size.
    if (length(fileData) >= frameSize)
        samplesArray = reshape(fileData(1:frameSize), rx_num, samples, chirps);

        figure(1);
        dt = (0:1:samples-1);
        dv = (-chirps/2:1:(chirps / 2 -1));                                 % Fast time dimension (distance) frequency distribution.
        cRange = zeros(chirps,chirpRbCn,rx_num);
        cVb = zeros(chirpRbCn, chirps, rx_num);
        rWin = hanning(N); rWin = rWin';                                    % Distance dimensional window sequence.
        vWin = hanning(chirps); vWin = vWin';                               % Velocity dimensional window sequence.

        for lane = 1:rx_num
            fig = figure(1);
            str = sprintf('Frame %d  RX %d Time domain waveform', frameN, lane);
            subplot(2,2,lane);
            hold off;
            chirpSum = zeros(1, N);
            for chirp=1:chirps - 1
                if (mtiEn == 0)
                chirpData = squeeze(samplesArray(lane, :, chirp));
                else
                chirpData = squeeze(samplesArray(lane, :, chirp+1) - samplesArray(lane, :, chirp));
                end
                %chirpData = chirpData .* rWin;                             % Use the Hanning window.
                %chirpData = detrend(chirpData);                            % Remove DC component.
                plot(dt, chirpData);
                hold on
                rangFft = fft(chirpData, N);                                % Fast time dimension (distance) FFT data, FFT points are the same as chirp sampling points.
                cRange(chirp,:,lane) = rangFft(1:chirpRbCn);
            end
            set(gca,'XLim',[0 dt(samples)]);
            grid on;
            xlabel('Sample');
            ylabel('Value');
            title(str);

            subplot(2,2,2 + lane);
            hold off;
            for chirp = 1:chirps - 1
                if (mtiEn == 0)
                    chirpData = squeeze(samplesArray(lane, :, chirp));
                else
                    chirpData = squeeze(samplesArray(lane, :, chirp+1) - samplesArray(lane, :, chirp));
                end
                chirpData = chirpData .* rWin;
                dfft = fft(chirpData, N);
                absDfft = abs(dfft) .* [1, 2 .* ones(1, N - 1)] / N ;       % Get absolute value.
                dBFSfft = 20*log10(absDfft/32768);
                df=(0:1:(N-1));                                             % Fast time dimension (distance) frequency distribution.
                plot(df(1:chirpRbCn), dBFSfft(1:chirpRbCn));
                hold on
            end

            [dBFSmax, idx] = max(dBFSfft(maxdBStart:chirpRbCn+1));          % Label the point information and find the maximum value and its subscripts.
            idMax = maxdBStart + idx - 1;

            dfmax = df(idMax);
            markerText = sprintf(' Marker:%.2fdB @ %.3fm)',dBFSmax, dfmax * dres);
            plot(dfmax, dBFSmax, 'r.','MarkerSize', 20);
            text(df(2), -10, markerText);                                   % Mark the maximum value on the graph.

            grid on;                                                        % Set the X-axis range and scale.
            axis([0 df(chirpRbCn+1) -150 0]);
            str = sprintf('Distance = frequency point x %.3fm', dres);
            xlabel(str); ylabel('dBFS');
            str = sprintf('Frame %d  RX %d Frequency spectrum', frameN, lane);
            title(str);

            for rb = 1:chirpRbCn                                            % Records speed dimension information.
                cRbData = cRange(:, rb, lane);
                cRbData = cRbData';
                cRbData = cRbData .* vWin;
                vFft = fft(cRbData, chirps);
                vFft = fftshift(vFft);
                cVb(rb, :, lane) = vFft;
            end

            for chirp = 1:chirps                                            % Records phase information.
                angleMax(lane, chirp, frameN) = rad2deg(angle(cRange(chirp, idMax, lane)));
            end

            if (dopplerEn == 1)
                figure(2);
                subplot(1,2,lane);
                hold off;
                [X,Y] = meshgrid((-M/2:M/2-1) * vres, (0:chirpRbCn-1)*dres);
                pcolor(X,Y,(abs(cVb(:,:, lane))));ylabel('Distance(m)');xlabel('Velocity(Km/h)');
                dTick = round((0:chirpRbCn-1) .* 100 .* dres) ./ 100;
                str = sprintf('Frame %d RX %d The Doppler chart', frameN, lane);
                title(str);
            end
        end

        if (angleEn == 1)
            figure(3);
            for lane = 1:rx_num
                subplot(2,1,lane);
                hold off;
                for chirp = 1:chirps
                    cAngle = squeeze(angleMax(lane, chirp, :));
                    plot(cAngle(1:frameMax));
                    hold on
                end
                str = sprintf('RX %d Phase diagram', lane);
                title(str);
                set(gca,'YLim',[-200 200]);
            end
        end
    else
        fprintf('Frame %d Data length error found!\n', frameN);
    end
    pause(0.1);
end

