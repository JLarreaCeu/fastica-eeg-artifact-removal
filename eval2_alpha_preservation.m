% Paso 17 ¿se mantiene la actividad cerebral? Quitamos el ojo también en la grabación de ojos abiertos

clear; clc; close all;
subject = "A01T";

% Parte 1 cargar los datos
load("../datasets/" + subject + "_prepared.mat", "eyesOpenHP", "badMaskOpen", "fs");
load("../datasets/" + subject + "_ica.mat", "W", "A", "eyeICs");

% Parte 2 quitar las componentes del ojo de la grabación de ojos abiertos
XopenFull   = eyesOpenHP(:, 1:22)';
Sopen       = W * XopenFull;
eyePartOpen = A(:, eyeICs) * Sopen(eyeICs, :);
XopenClean  = XopenFull - eyePartOpen;

goodOpen  = ~badMaskOpen;
chans     = [1 22];
stdBefore = std(XopenFull(chans, goodOpen), 0, 2)
stdAfter  = std(XopenClean(chans, goodOpen), 0, 2)
changePct = 100 * (stdAfter - stdBefore) ./ stdBefore

% Parte 3 espectro antes vs después (con la señal continua entera)
win = 2*fs;
ovl = fs;
plotChans = [22 1];
plotNames = {'POz', 'Fz'};

figure;
for k = 1:2
    ch = plotChans(k);
    [pBefore, f] = pwelch(XopenFull(ch, :)',  win, ovl, [], fs);
    pAfter       = pwelch(XopenClean(ch, :)', win, ovl, [], fs);

    subplot(2, 1, k);
    semilogy(f, pBefore, 'Color', [0.6 0.6 0.6], 'LineWidth', 2); hold on;
    semilogy(f, pAfter, 'b', 'LineWidth', 1);
    xline(10.5, '--k');
    xlim([0 40]);
    xlabel('Frequency (Hz)');
    ylabel('Power (\muV^2/Hz)');
    title(plotNames{k} + " - eyes open, before vs after removing the eye components");
    legend('Before', 'After', 'Alpha (10.5 Hz)');
    grid on;
end

% Parte 4 potencia por bandas antes vs después (con la señal entera, igual que el espectro)
bands     = [1 4; 8 13];
bandNames = {'1-4 Hz (eye)', '8-13 Hz (alpha)'};
chans     = [1 22];
chNames   = {'Fz', 'POz'};

for c = 1:2
    for b = 1:2
        pB = bandpower(XopenFull(chans(c), :)',  fs, bands(b, :));
        pA = bandpower(XopenClean(chans(c), :)', fs, bands(b, :));
        fprintf('%-4s %-16s before %7.2f   after %7.2f   change %6.1f %%\n', ...
            chNames{c}, bandNames{b}, pB, pA, 100 * (pA - pB) / pB);
    end
end

% Parte 5 ¿qué le hemos quitado a Fz? Espectro de la parte del ojo
[pB, f] = pwelch(XopenFull(1, :)',   win, ovl, [], fs);
pA      = pwelch(XopenClean(1, :)',  win, ovl, [], fs);
pEye    = pwelch(eyePartOpen(1, :)', win, ovl, [], fs);

figure;
semilogy(f, pB, 'Color', [0.6 0.6 0.6], 'LineWidth', 2); hold on;
semilogy(f, pA, 'b', 'LineWidth', 1);
semilogy(f, pEye, 'r', 'LineWidth', 1.5);
xline(10.5, '--k');
xlim([0 40]);
xlabel('Frequency (Hz)');
ylabel('Power (\muV^2/Hz)');
title('Fz - eyes open: before, after and the removed eye part');
legend('Before', 'After', 'Removed (eye part)', 'Alpha (10.5 Hz)');
grid on;