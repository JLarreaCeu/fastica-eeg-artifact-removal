% Paso 16 correlación EEG-EOG antes y después de quitar las componentes del ojo

clear; clc;
subject = "A01T";

% Parte 1 cargar los datos
load("../datasets/" + subject + "_prepared.mat", "eyesMovingHP", "badMask");
load("../datasets/" + subject + "_clean.mat", "Xfull", "Xclean");

good = ~badMask;
eog  = eyesMovingHP(good, 23:25);

% Parte 2 correlación antes de limpiar
rBefore = corr(Xfull(:, good)', eog);
size(rBefore)

chans = [1 10 20];
abs(rBefore(chans, 2))

% Parte 3 correlación después de limpiar
rAfter = corr(Xclean(:, good)', eog);
abs(rAfter(chans, 2))

% Parte 4 figura con los 22 canales de EEG frente a los 3 de EOG
eegLabels = {'Fz','FC3','FC1','FCz','FC2','FC4','C5','C3','C1','Cz','C2', ...
             'C4','C6','CP3','CP1','CPz','CP2','CP4','P1','Pz','P2','POz'};
eogLabels = {'EOG-left', 'EOG-central', 'EOG-right'};

figure;
for k = 1:3
    subplot(3, 1, k);
    bar([abs(rBefore(:, k)), abs(rAfter(:, k))]);
    title("|r| between each EEG channel and " + eogLabels{k});
    ylabel('|r|');
    ylim([0 1]);
    xticks(1:22);
    xticklabels(eegLabels);
    legend('Before ICA', 'After ICA', 'Location', 'northeast');
    grid on;
end

% Parte 5 resumen de los 22 canales de EEG (una fila por cada canal de EOG)
meanBefore = mean(abs(rBefore));
meanAfter  = mean(abs(rAfter));
[maxBefore, iBefore] = max(abs(rBefore));
[maxAfter,  iAfter]  = max(abs(rAfter));

summaryTable = table(meanBefore', meanAfter', ...
                     maxBefore', eegLabels(iBefore)', ...
                     maxAfter',  eegLabels(iAfter)', ...
    'RowNames', eogLabels, ...
    'VariableNames', {'MeanBefore', 'MeanAfter', 'MaxBefore', 'ChBefore', 'MaxAfter', 'ChAfter'})