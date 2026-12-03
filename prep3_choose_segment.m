%% Paso 11 elegir el tramo para la ICA
clear; clc;
prep2_highpass;
close all;

nCh     = 22;
nGood   = sum(~badMask);
nNeeded = 20 * nCh^2;

fprintf('Usable samples: %d (%.1f s)\n', nGood, nGood/fs);
fprintf('Rule of thumb:  %d (%.1f s)\n', nNeeded, nNeeded/fs);
fprintf('Ratio: %.1f x the minimum\n', nGood/nNeeded);

% Parte 2 preparar ojos abiertos igual que en los pasos 9 y 10
sepOpen = all(isnan(eyesOpen), 2);
fprintf('Eyes open separator samples: %d\n', sum(sepOpen));
eyesOpen = eyesOpen(~sepOpen, :);

badMaskOpen = any(isnan(eyesOpen(:, 1:22)), 2);
fprintf('Eyes open masked samples: %d\n', sum(badMaskOpen));

eyesOpenFilled = fillmissing(eyesOpen, 'linear');
eyesOpenHP = filtfilt(b, a, eyesOpenFilled);
fprintf('Eyes open filtered: %d x %d, NaNs: %d\n', ...
        size(eyesOpenHP,1), size(eyesOpenHP,2), sum(isnan(eyesOpenHP),'all'));

% Parte 3 guardar los datos preparados para la fase 4
save('../datasets/A01T_prepared.mat', ...
     'eyesMovingHP', 'badMask', 'eyesOpenHP', 'badMaskOpen', 'fs');
fprintf('Saved A01T_prepared.mat\n');