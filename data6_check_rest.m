% Paso 8b mirar qué hacían los ojos en los dos tramos de reposo
data3_eye_segments;

tOpen   = (0:size(eyesOpen,1)-1)   / fs;
tClosed = (0:size(eyesClosed,1)-1) / fs;

figure;
ax(1) = subplot(2,1,1);
plot(tOpen, eyesOpen(:, 24));
ylabel('\muV'); title('EOG-central, eyes open (276)');

ax(2) = subplot(2,1,2);
plot(tClosed, eyesClosed(:, 24));
ylabel('\muV'); title('EOG-central, eyes closed (277)');
xlabel('Time in segment (s)');

linkaxes(ax, 'y');
sgtitle(subject + ": eye activity during rest");

win = 2*fs; ovl = fs;
x1 = eyesOpen(:, 22);           x1 = x1(~isnan(x1));
x2 = eyesClosed(1:55*fs, 22);   x2 = x2(~isnan(x2));
[p1, f] = pwelch(x1, win, ovl, [], fs);
[p2, ~] = pwelch(x2, win, ovl, [], fs);

figure;
semilogy(f, p1); hold on;
semilogy(f, p2);
xlim([0 40]); grid on;
xlabel('Frequency (Hz)'); ylabel('PSD (\muV^2/Hz)');
legend('POz eyes open', 'POz eyes closed (first 55 s only)');
title(subject + ": alpha check with the truly closed part");