%% Paso 9 arreglar los NaN
% Parte 1 buscar el separador entre runs (100 muestras con todos los canales a NaN)

clear; clc;
data3_eye_segments;

isSeparator = all(isnan(eyesMoving), 2);

sepIdx = find(isSeparator);

fprintf('Separator samples: %d\n', numel(sepIdx));
fprintf('Separator starts at %.2f s and ends at %.2f s\n', ...
        sepIdx(1)/fs, sepIdx(end)/fs);
fprintf('Eye-movement segment length: %.2f s\n', size(eyesMoving,1)/fs);

% Parte 2 quitar el separador y quedarnos solo con la grabación continua
eyesMoving = eyesMoving(~isSeparator, :);
fprintf('After removing separator: %.2f s, Fz NaN samples: %d\n', ...
        size(eyesMoving,1)/fs, sum(isnan(eyesMoving(:,1))));

% Parte 3 medir los huecos de saturación en Fz
fzNan = isnan(eyesMoving(:,1));

d = diff([0; fzNan; 0]);
gapStart = find(d == 1);
gapEnd   = find(d == -1) - 1;
gapLen   = gapEnd - gapStart + 1;

fprintf('Number of gaps in Fz: %d\n', numel(gapLen));
fprintf('Gap length (samples): min %d, median %d, max %d\n', ...
        min(gapLen), round(median(gapLen)), max(gapLen));
fprintf('Longest gap: %.0f ms\n', max(gapLen)/fs*1000);

% Parte 4 máscara de muestras saturadas + interpolación lineal
eegCh = 1:22;

badMask = any(isnan(eyesMoving(:, eegCh)), 2);
fprintf('Masked samples: %d (%.1f %% of the segment)\n', ...
        sum(badMask), 100*mean(badMask));

eyesMovingFilled = fillmissing(eyesMoving, 'linear');
fprintf('NaNs left after filling: %d\n', sum(isnan(eyesMovingFilled), 'all'));

% Parte 5 Fz antes y después de rellenar, alrededor del hueco más largo
[~, iLong] = max(gapLen);
center = gapStart(iLong);
win = (center - fs) : (center + fs);
t = win / fs;

figure;
plot(t, eyesMovingFilled(win,1), 'r', 'LineWidth', 1); hold on;
plot(t, eyesMoving(win,1), 'b', 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('Amplitude (\muV)');
title('Fz around the longest saturation gap');
legend('Filled (interpolated)', 'Original (NaN = gap)');
grid on;
ylim([-150 150]);
yline(100, '--k', 'Amplifier limit (+100 \muV)');