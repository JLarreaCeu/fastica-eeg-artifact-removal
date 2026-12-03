%% Paso 12 FastICA sobre los 22 canales de EEG
clear; clc;
load('../datasets/A01T_prepared.mat');

X = eyesMovingHP(~badMask, 1:22)';
fprintf('ICA input X: %d channels x %d samples (%.1f s)\n', size(X,1), size(X,2), size(X,2)/fs);

rng(0);
[S, A, W] = fastica(X, 'approach', 'symm', 'g', 'pow3');

fprintf('S: %d x %d   A: %d x %d   W: %d x %d\n', size(S), size(A), size(W));

Xrec = A * S;
recError = max(abs(X - Xrec), [], 'all');
fprintf('Max reconstruction error: %.2e uV\n', recError);

save('../datasets/A01T_ica.mat', 'S', 'A', 'W');
fprintf('Saved A01T_ica.mat\n');
