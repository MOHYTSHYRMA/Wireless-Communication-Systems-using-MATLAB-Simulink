
clc;

close all;

% Run Simulink model

out = sim('QAM_5G_Communication');

tx = out.tx_data(:);

rx = out.rx_data(:);

L = min(length(tx), length(rx));

tx = tx(1:L);

rx = rx(1:L);


fprintf('     SIMULINK SIMULATION RESULT\n');


fprintf('Total TX bits = %d\n', L);

fprintf('Total RX bits = %d\n', length(rx));

fprintf('TX ones       = %d\n', sum(tx));

fprintf('RX ones       = %d\n', sum(rx));

fprintf('Simulation completed successfully.\n');
