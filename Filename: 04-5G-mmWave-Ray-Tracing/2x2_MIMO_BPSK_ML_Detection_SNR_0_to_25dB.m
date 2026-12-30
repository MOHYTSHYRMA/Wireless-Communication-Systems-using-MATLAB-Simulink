
clc; clear; close all;

N = 2000;                 % Number of symbols
SNRdB = 0:5:25;            % SNR range
BER = zeros(size(SNRdB));

% All possible 2x1 BPSK symbol combinations
candidates = [-1 -1; -1 1; 1 -1; 1 1];

for k = 1:length(SNRdB)
    errors = 0;
    totalBits = 0;
    snr = 10^(SNRdB(k)/10);

    for n = 1:N
        bits = randi([0 1], 1, 2);
        tx = 1 - 2*bits;

        % 2x2 Rayleigh fading MIMO channel
        H = (randn(2,2) + 1i*randn(2,2))/sqrt(2);

        % AWGN noise
        noise = sqrt(1/(2*snr)) * ...
            (randn(2,1) + 1i*randn(2,1));

        % Received signal
        y = H*tx.' + noise;

        % Maximum Likelihood (ML) detection
        predicted = H*candidates.';
        distance = sum(abs(predicted - y).^2, 1);
        [~, idx] = min(distance);

        detectedBits = (1 - candidates(idx,:))/2;

        errors = errors + sum(bits ~= detectedBits);
        totalBits = totalBits + 2;
    end

    BER(k) = errors/totalBits;
end

% Display results
disp(table(SNRdB.', BER.', ...
    'VariableNames', {'SNR_dB','BER'}));

% BER graph
semilogy(SNRdB, BER, '-o', 'LineWidth', 1.5);
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
title('2x2 MIMO System using BPSK and ML Detection');
