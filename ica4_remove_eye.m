%% Paso 15 quitar las componentes del ojo y reconstruir el EEG
clear; clc; close all;
load('../datasets/A01T_prepared.mat');
load('../datasets/A01T_ica.mat');

Xfull = eyesMovingHP(:, 1:22)';
Sfull = W * Xfull;

eyePart = A(:, eyeICs) * Sfull(eyeICs, :);
Xclean  = Xfull - eyePart;

fprintf('Removed components: %s\n', mat2str(eyeICs));
fprintf('Xfull: %d x %d   Xclean: %d x %d\n', size(Xfull), size(Xclean));

% Parte 1 amplitud típica (std) antes y después, solo con muestras reales
chans = [1 10 20];
names = {'Fz', 'Cz', 'Pz'};
for i = 1:numel(chans)
    c = chans(i);
    sBefore = std(Xfull(c, ~badMask));
    sAfter  = std(Xclean(c, ~badMask));
    fprintf('%-3s  std before = %6.2f uV   after = %6.2f uV   (%.0f %% lower)\n', ...
            names{i}, sBefore, sAfter, 100*(1 - sAfter/sBefore));
end

% Parte 2 antes vs después en el tiempo, de 15 a 35 s (misma ventana que en el paso 7)
t   = (0:size(Xfull,2)-1) / fs;
eog = eyesMovingHP(:, 24)';

figure;
ax(1) = subplot(4,1,1);
plot(t, eog, 'k');
ylabel('EOG-c (\muV)'); title('Before vs after removing the eye components (A01T)');

for i = 1:numel(chans)
    c = chans(i);
    ax(i+1) = subplot(4,1,i+1);
    xb = Xfull(c,:);  xb(badMask) = NaN;
    xa = Xclean(c,:); xa(badMask) = NaN;
    plot(t, xb, 'Color', [0.7 0.7 0.7]); hold on;
    plot(t, xa, 'b');
    ylabel([names{i} ' (\muV)']);
end
legend('Before', 'After', 'Location', 'northeast');
xlabel('Time (s)');
linkaxes(ax, 'x'); xlim([15 35]);

% Parte 3 guardar el EEG limpio para la fase 5 (evaluación)
save('../datasets/A01T_clean.mat', 'Xfull', 'Xclean', 'eyePart');
fprintf('Saved A01T_clean.mat\n');