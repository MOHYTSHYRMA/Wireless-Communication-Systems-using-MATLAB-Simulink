
clc;
close all;



% Run Simulink Model
out = sim('QAM_5G_Communication');

% Extract transmitted and received bits
tx = out.tx_data(:);
rx = out.rx_data(:);

% Match signal lengths
L = min(length(tx), length(rx));

tx = tx(1:L);
rx = rx(1:L);

% Calculate Bit Errors
error_bits = (tx ~= rx);

bit_errors = sum(error_bits);

% Calculate BER
BER = bit_errors / L;

% Display BER Results
fprintf('\n======= BER RESULTS =======\n');
fprintf('Total Transmitted Bits = %d\n', L);
fprintf('Total Bit Errors       = %d\n', bit_errors);
fprintf('Bit Error Rate (BER)   = %.6f\n', BER);

