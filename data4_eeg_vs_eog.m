% Paso 7 EEG vs EOG en el tiempo mientras se mueven los ojos (Fz > Cz > Pz)
data3_eye_segments;

labels = {'Fz','FC3','FC1','FCz','FC2','FC4','C5','C3','C1','Cz','C2','C4','C6', ...
          'CP3','CP1','CPz','CP2','CP4','P1','Pz','P2','POz', ...
          'EOG-left','EOG-central','EOG-right'};

a   = 15;
b   = 35;
rows = a*fs+1 : b*fs;
seg  = eyesMoving(rows, :);
t    = (rows - 1) / fs;

ch = [24 1 10 20];

figure;
for k = 1:numel(ch)
    ax(k) = subplot(numel(ch), 1, k);
    plot(t, seg(:, ch(k)));
    ylabel('\muV');
    title(labels{ch(k)});
end
xlabel('Time in eye-movement segment (s)');
linkaxes(ax, 'xy');
sgtitle(subject + ": EOG vs EEG during eye movements");

ok = ~any(isnan(eyesMoving), 2);
for c = [1 10 20]
    R = corrcoef(eyesMoving(ok, c), eyesMoving(ok, 24));
    fprintf('%s vs EOG-central: r = %.2f\n', labels{c}, R(1,2));
end