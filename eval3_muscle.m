% Paso 18 ruido muscular (EMG). ¿Dónde están las componentes de músculo y qué pasa si las quitamos?

clear; clc; close all;
subject = "A01T";

% Parte 1 topografía de las componentes que parecen de músculo
load("../datasets/" + subject + "_ica.mat", "A");

eegLabels = {'Fz','FC3','FC1','FCz','FC2','FC4','C5','C3','C1','Cz','C2', ...
             'C4','C6','CP3','CP1','CPz','CP2','CP4','P1','Pz','P2','POz'};
muscleICs = [2 17];

figure;
bar(abs(A(:, muscleICs)));
xticks(1:22);
xticklabels(eegLabels);
ylabel('|Weight| (\muV)');
legend('IC2', 'IC17');
title('Topography of the muscle candidates: weight of each component on each channel');
grid on;

for m = muscleICs
    [~, order] = sort(abs(A(:, m)), 'descend');
    fprintf('IC%d: largest weights at %s, %s, %s\n', m, eegLabels{order(1:3)});
end

% Parte 2 quitar también las de músculo y comparar los espectros en C5 y C6
load("../datasets/" + subject + "_clean.mat", "Xfull", "Xclean");
load("../datasets/" + subject + "_ica.mat", "W");
load("../datasets/" + subject + "_prepared.mat", "fs");

Sfull      = W * Xfull;
musclePart = A(:, muscleICs) * Sfull(muscleICs, :);
XcleanM    = Xclean - musclePart;

win = 2*fs;
ovl = fs;
plotChans = [7 13];

figure;
for k = 1:2
    ch = plotChans(k);
    [pB, f] = pwelch(Xclean(ch, :)',  win, ovl, [], fs);
    pA      = pwelch(XcleanM(ch, :)', win, ovl, [], fs);

    subplot(2, 1, k);
    semilogy(f, pB, 'Color', [0.6 0.6 0.6], 'LineWidth', 2); hold on;
    semilogy(f, pA, 'b', 'LineWidth', 1);
    xlim([0 60]);
    xlabel('Frequency (Hz)');
    ylabel('Power (\muV^2/Hz)');
    title(eegLabels{ch} + " - eye-movement recording: before vs after removing IC2 and IC17");
    legend('Eye removed', 'Eye + muscle removed');
    grid on;
end

% Parte 3 el burst de músculo en el tiempo en C5 y C6, antes vs después de quitar IC2 e IC17
load("../datasets/" + subject + "_prepared.mat", "badMask");

t     = (0:size(Xclean, 2) - 1) / fs;
inWin = t >= 30 & t <= 40;

figure;
for k = 1:2
    ch     = plotChans(k);
    before = Xclean(ch, :);
    after  = XcleanM(ch, :);
    before(badMask) = NaN;
    after(badMask)  = NaN;

    ax(k) = subplot(2, 1, k);
    plot(t(inWin), before(inWin), 'Color', [0.6 0.6 0.6], 'LineWidth', 1.5); hold on;
    plot(t(inWin), after(inWin), 'b', 'LineWidth', 0.8);
    xlabel('Time (s)');
    ylabel('Amplitude (\muV)');
    title(eegLabels{ch} + " - before vs after removing IC2 and IC17 (eye already removed)");
    legend('Eye removed', 'Eye + muscle removed');
    grid on;
end
linkaxes(ax, 'xy');