
clc;
clear;
close all;

% 256-QAM Constellation Simulation

M = 256;
k = log2(M);

N = 4000;                   % Number of symbols

EbN0dB = [-5 0 5 10 20 30];

rng(1);

% Generate random symbols
data = randi([0 M-1],N,1);

% 256-QAM modulation
tx = qammod(data,M);

% Average signal power
Es = mean(abs(tx).^2);

figure('Color','w','Position',[100 100 1200 650]);

for i = 1:length(EbN0dB)

    % Convert Eb/N0 into Es/N0
    EsN0dB = EbN0dB(i) + 10*log10(k);

    EsN0 = 10^(EsN0dB/10);

    % Calculate noise variance
    noisePower = Es/EsN0;

    % Generate complex AWGN
    noise = sqrt(noisePower/2) * ...
        (randn(N,1)+1i*randn(N,1));

    % Received signal
    rx = tx + noise;

    % Plot constellation
    subplot(2,3,i);

    scatter(real(rx),imag(rx),8,'filled');

    grid on;
    axis equal;

    xlim([-35 35]);
    ylim([-35 35]);

    xlabel('In-Phase');
    ylabel('Quadrature');

    title(sprintf('Eb/N0 = %d dB',EbN0dB(i)));

end

sgtitle('256-QAM Constellation at Different Eb/N0 Values');
