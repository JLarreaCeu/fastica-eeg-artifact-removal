% Paso 6 sacar los tramos de ojos (ojos abiertos, ojos cerrados y movimientos) con los eventos
clear; close all;
subject = "A01T";
load("../datasets/" + subject + ".mat");

idx      = find(events.TYP == 276, 1);
s        = events.POS(idx);
L        = events.DUR(idx);
eyesOpen = signals(s : s+L-1, :);

idx        = find(events.TYP == 277, 1);
s          = events.POS(idx);
L          = events.DUR(idx);
eyesClosed = signals(s : s+L-1, :);

idx       = find(events.TYP == 1072, 1);
s         = events.POS(idx);
L         = events.DUR(idx);
eyesMoving = signals(s : s+L-1, :);

fprintf('Eyes open:     %.1f s, NaN samples: %d\n', size(eyesOpen,1)/fs,   sum(any(isnan(eyesOpen),2)));
fprintf('Eyes closed:   %.1f s, NaN samples: %d\n', size(eyesClosed,1)/fs, sum(any(isnan(eyesClosed),2)));
fprintf('Eye movements: %.1f s, NaN samples: %d\n', size(eyesMoving,1)/fs, sum(any(isnan(eyesMoving),2)));