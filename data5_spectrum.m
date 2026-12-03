% Paso 8 espectro de potencia (Welch) de la actividad del ojo y del cerebro
data3_eye_segments;

labels = {'Fz','FC3','FC1','FCz','FC2','FC4','C5','C3','C1','Cz','C2','C4','C6', ...
          'CP3','CP1','CPz','CP2','CP4','P1','Pz','P2','POz', ...
          'EOG-left','EOG-central','EOG-right'};

win = 2*fs;
ovl = fs;

figure;

subplot(2,1,1);
for c = [24 1 20]
    x = eyesMoving(:, c);
    x = x(~isnan(x));
    [pxx, f] = pwelch(x, win, ovl, [], fs);
    semilogy(f, pxx); hold on;
end
xlim([0 60]); grid on;
xlabel('Frequency (Hz)'); ylabel('PSD (\muV^2/Hz)');
legend(labels([24 1 20]));
title('Eye movements: where is the eye in frequency?');

subplot(2,1,2);
x1 = eyesOpen(:, 22);   x1 = x1(~isnan(x1));
x2 = eyesClosed(:, 22); x2 = x2(~isnan(x2));
[p1, f] = pwelch(x1, win, ovl, [], fs);
[p2, ~] = pwelch(x2, win, ovl, [], fs);
semilogy(f, p1); hold on;
semilogy(f, p2);
xlim([0 60]); grid on;
xlabel('Frequency (Hz)'); ylabel('PSD (\muV^2/Hz)');
legend('POz eyes open', 'POz eyes closed');
title('Rest: is there alpha (8-12 Hz) at the back of the head?');

sgtitle(subject + ": power spectrum");