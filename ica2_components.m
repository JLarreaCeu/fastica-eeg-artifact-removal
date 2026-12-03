%% Paso 13 ver las componentes de la ICA (tiempo, frecuencia y curtosis)
clear; clc; close all;
load('../datasets/A01T_prepared.mat');
load('../datasets/A01T_ica.mat');

nIC = size(S, 1);
t   = (0:size(S,2)-1) / fs;

eogC = eyesMovingHP(~badMask, 24)';
eogC = zscore(eogC);

% Parte 1 todas las componentes en el tiempo, de 15 a 35 s (misma ventana que en el paso 7)
win    = t >= 15 & t <= 35;
offset = 10;

figure; hold on;
plot(t(win), eogC(win), 'k', 'LineWidth', 1);
for k = 1:nIC
    plot(t(win), S(k, win) - k*offset);
end
yticks(-(nIC:-1:0) * offset);
yticklabels([compose('IC%d', nIC:-1:1), {'EOG-c'}]);
xlabel('Time (s)');
title('ICA components, 15-35 s of the eye-movement segment (A01T)');
xlim([15 35]); ylim([-(nIC+1)*offset, 2*offset]);

% Parte 2 curtosis de cada componente (3 = gaussiana, más de 3 = con picos)
kurt = kurtosis(S');

figure;
bar(1:nIC, kurt);
yline(3, '--', 'Gaussian (3)');
xticks(1:nIC);
xlabel('Component (IC)'); ylabel('Kurtosis');
title('Kurtosis of the ICA components (A01T, eye-movement segment)');

[kSorted, order] = sort(kurt, 'descend');
fprintf('\nComponents sorted by kurtosis:\n');
for i = 1:nIC
    fprintf('IC%-3d  kurtosis = %6.2f\n', order(i), kSorted(i));
end

% Parte 3 las componentes sospechosas en TODO el tramo, junto a los 3 canales de EOG
suspects = [20 21 2 17 12];
eogAll   = zscore(eyesMovingHP(~badMask, 23:25))';
eogNames = {'EOG-left', 'EOG-central', 'EOG-right'};

nE     = size(eogAll, 1);
nLines = nE + numel(suspects);
offset = 20;

figure; hold on;
for e = 1:nE
    plot(t, eogAll(e,:) - (e-1)*offset, 'k');
end
for i = 1:numel(suspects)
    plot(t, S(suspects(i),:) - (nE+i-1)*offset);
end

pos    = -(0:nLines-1) * offset;
labels = [eogNames, compose('IC%d', suspects)];
yticks(fliplr(pos)); yticklabels(fliplr(labels));
xlabel('Time (s)'); xlim([0 t(end)]); ylim([-nLines*offset, offset]);
title('Suspect components vs EOG, whole eye-movement segment (A01T)');

% Parte 4 espectro de las componentes sospechosas (mismos ajustes que en el paso 8)
[pxx, f] = pwelch(S(suspects,:)', 2*fs, fs, [], fs);

figure;
semilogy(f, pxx, 'LineWidth', 1);
xlim([0 60]);
xlabel('Frequency (Hz)'); ylabel('Power (a.u.)');
legend(compose('IC%d', suspects));
title('Spectrum of the suspect components (A01T, eye-movement segment)');
grid on;