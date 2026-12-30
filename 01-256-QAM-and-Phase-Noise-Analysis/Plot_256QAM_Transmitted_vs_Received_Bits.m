
clc;
close all;

% Run Simulink model
out = sim('QAM_5G_Communication');

% Extract transmitted and received data
tx = out.tx_data(:);
rx = out.rx_data(:);

% Match signal lengths
L = min(length(tx), length(rx));

tx = tx(1:L);
rx = rx(1:L);

% Plot TX vs RX
N = min(100,L);

figure('Color','w');

subplot(2,1,1);
stem(1:N, tx(1:N), 'filled');
grid on;
title('Transmitted Bits (TX)');
xlabel('Bit Index');
ylabel('Bit Value');
ylim([-0.2 1.2]);

subplot(2,1,2);
stem(1:N, rx(1:N), 'filled');
grid on;
title('Received Bits (RX)');
xlabel('Bit Index');
ylabel('Bit Value');
ylim([-0.2 1.2]);

% Calculate BER
bit_errors = sum(tx ~= rx);
BER = bit_errors/L;

fprintf('\n===== SIMULATION RESULTS =====\n');
fprintf('Total Bits = %d\n',L);
fprintf('Bit Errors = %d\n',bit_errors);
fprintf('BER = %.6f\n',BER);
