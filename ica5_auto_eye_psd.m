% Paso 19 detectar automáticamente las componentes del ojo con la PSD, sin usar el EOG
clear; clc; close all;

load('../datasets/A01T_prepared.mat', 'fs');
load('../datasets/A01T_ica.mat', 'S', 'eyeICs', 'r');

nIC = size(S, 1);

%% Parte 1 ratio de baja frecuencia de cada componente
score = zeros(nIC, 1);
for k = 1:nIC
    [P, f] = pwelch(S(k, :), 2*fs, fs, [], fs);
    pLow   = bandpower(P, f, [1 4],  'psd');
    pTotal = bandpower(P, f, [1 40], 'psd');
    score(k) = pLow / pTotal;
end

[sorted, order] = sort(score, 'descend');
fprintf('Low-frequency ratio (1-4 Hz / 1-40 Hz), highest first:\n');
for i = 1:nIC
    fprintf('IC%-3d  %.2f\n', order(i), sorted(i));
end

%% Parte 2 gráfico de barras con las componentes del ojo (las que eligió el EOG) en otro color
figure;
b = bar(score);
b.FaceColor = 'flat';
b.CData(eyeICs, :) = repmat([0.85 0.33 0.10], numel(eyeICs), 1);
xlabel('Component (IC)');
ylabel('Power 1-4 Hz / power 1-40 Hz');
title('Low-frequency ratio of each ICA component (A01T). Orange: eye components chosen by the EOG');
xticks(1:nIC);
grid on;

%% Parte 3 criterio de la PSD vs criterio del EOG
maxR = max(abs(r), [], 2);
fprintf('\nTop 5 by PSD score, with their EOG correlation:\n');
fprintf('Rank  IC    PSD score  max |r| with EOG  Eye by EOG?\n');
for i = 1:5
    k = order(i);
    fprintf('%-5d IC%-3d %-10.2f %-17.2f %s\n', i, k, score(k), maxR(k), string(ismember(k, eyeICs)));
end
fprintf('\nEye components chosen by the EOG: %s\n', mat2str(eyeICs));
fprintf('Their PSD ranks: %s\n', mat2str(arrayfun(@(k) find(order == k), eyeICs)));