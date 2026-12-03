%% Paso 14 encontrar la componente del ojo por correlación con el EOG
clear; clc; close all;
load('../datasets/A01T_prepared.mat');
load('../datasets/A01T_ica.mat');

eog      = eyesMovingHP(~badMask, 23:25);
eogNames = {'EOG-left', 'EOG-central', 'EOG-right'};

r    = corr(S', eog);
absR = abs(r);

fprintf('\n  IC    |r| left   |r| central   |r| right\n');
for k = 1:size(S,1)
    fprintf('  IC%-3d   %5.2f      %5.2f         %5.2f\n', k, absR(k,1), absR(k,2), absR(k,3));
end

[maxR, bestIC] = max(absR);
for e = 1:3
    fprintf('Highest |r| with %-11s: IC%d (|r| = %.2f)\n', eogNames{e}, bestIC(e), maxR(e));
end

threshold = 0.5;
eyeICs = find(any(absR > threshold, 2))';
fprintf('\nOcular components (|r| > %.1f): %s\n', threshold, mat2str(eyeICs));

save('../datasets/A01T_ica.mat', 'eyeICs', 'r', '-append');