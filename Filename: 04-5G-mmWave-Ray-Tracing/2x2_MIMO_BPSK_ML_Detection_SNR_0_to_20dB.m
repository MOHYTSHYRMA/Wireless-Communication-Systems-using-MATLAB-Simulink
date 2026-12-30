clear; clc; close all;

numTx = 2;            % Transmit antennas
numRx = 2;            % Receive antennas
numSymbols = 20000;   % Symbols per SNR point
snr_dB = 0:2:20;      % SNR range

% All 4 possible BPSK pairs for 2 Tx antennas
cand     = [1 1; 1 -1; -1 1; -1 -1];
candBits = [0 0;  0 1;  1 0;  1 1];

ber = zeros(size(snr_dB));

for s = 1:length(snr_dB)
    noisePower = 1/(10^(snr_dB(s)/10));
    bits = randi([0 1], numSymbols, numTx);
    x = 1 - 2*bits;                       % BPSK: 0 -> +1, 1 -> -1
    errs = 0;
    for k = 1:numSymbols
        % Rayleigh fading channel
        H = (randn(numRx,numTx) + 1i*randn(numRx,numTx))/sqrt(2);
        n = sqrt(noisePower/2)*(randn(numRx,1) + 1i*randn(numRx,1));
        y = H*x(k,:).' + n;
        % ML detection
        d = sum(abs(y - H*cand.').^2, 1);
        [~, idx] = min(d);
        errs = errs + sum(bits(k,:) ~= candBits(idx,:));
    end
    ber(s) = errs/(numSymbols*numTx);
    fprintf('SNR = %2d dB  ->  BER = %.5f\n', snr_dB(s), ber(s));
end

% Graph
figure;
semilogy(snr_dB, ber, 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
title('2x2 MIMO System with BPSK, Rayleigh Fading, ML Detection');