% Paso 5 pintar un canal de EEG (Fz) y uno de EOG (EOG-central) en el tiempo
clear; close all;
load("../datasets/A01T.mat");

N  = 10 * fs;
fz  = signals(1:N, 1);
eog = signals(1:N, 24);
t   = (0:N-1) / fs;

any(isnan(fz))
any(isnan(eog))

figure;
ax1 = subplot(2,1,1);
plot(t, fz);
ylabel('Amplitude (\muV)'); title('Fz (EEG)');

ax2 = subplot(2,1,2);
plot(t, eog);
ylabel('Amplitude (\muV)'); title('EOG-central');
xlabel('Time (s)');

linkaxes([ax1 ax2], 'xy');