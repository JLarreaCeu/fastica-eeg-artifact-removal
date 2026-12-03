%% Paso 10 filtro paso alto a 1 Hz antes de la ICA
clear; clc;
prep1_handle_nans;
close all;

fc    = 1;
order = 4;

[b, a] = butter(order, fc/(fs/2), 'high');

eyesMovingHP = filtfilt(b, a, eyesMovingFilled);

fprintf('Filtered size: %d x %d, NaNs: %d\n', ...
        size(eyesMovingHP,1), size(eyesMovingHP,2), sum(isnan(eyesMovingHP),'all'));

% Parte 2 comprobar el filtro en frecuencia (Fz antes vs después)
win = 2*fs;
ovl = 1*fs;

[pBefore, f] = pwelch(eyesMovingFilled(:,1), win, ovl, win, fs);
[pAfter,  ~] = pwelch(eyesMovingHP(:,1),     win, ovl, win, fs);

figure;
semilogy(f, pBefore, 'b', 'LineWidth', 1.2); hold on;
semilogy(f, pAfter,  'r', 'LineWidth', 1.2);
xline(1, '--k', '1 Hz');
xlim([0 20]);
xlabel('Frequency (Hz)'); ylabel('PSD (\muV^2/Hz)');
title('Fz spectrum before and after the 1 Hz high-pass');
legend('Before (filled)', 'After high-pass');
grid on;

% Parte 3 comprobar el filtro en el tiempo (Fz, ventana de 20 s)
t = (0:size(eyesMovingHP,1)-1) / fs;
idx = t >= 15 & t <= 35;

figure;
plot(t(idx), eyesMovingFilled(idx,1), 'b'); hold on;
plot(t(idx), eyesMovingHP(idx,1), 'r');
xlabel('Time (s)'); ylabel('Amplitude (\muV)');
title('Fz before and after the 1 Hz high-pass');
legend('Before (filled)', 'After high-pass');
grid on;