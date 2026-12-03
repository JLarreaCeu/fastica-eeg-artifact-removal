function fig1_export_paper_figures()
% Exports the 4 paper figures at their real size in the paper (one column,
% 8.5 cm wide) and 600 dpi, into Desktop/Paper_figures.
% Each step script is run again and its figure 1 is exported.
% Titles are removed (the paper caption replaces them) and a single
% horizontal legend is placed above the plots so it does not cover data.

close all; ica2_components;            % Part 1: 22 components + EOG-central
exportOne(1, 'Fig1_ICA_components.png', 8, 7);

close all; ica4_remove_eye;            % before/after in time
exportOne(1, 'Fig2_before_after.png', 6.5, 8);

close all; eval1_eeg_eog_correlation;   % |r| bars, 3 panels
exportOne(1, 'Fig3_correlation_bars.png', 7.5, 8);

close all; eval2_alpha_preservation;    % Part 3: POz and Fz spectra
exportOne(1, 'Fig4_spectra.png', 5.5, 8);

close all;
disp('Done: figures saved in Desktop/Paper_figures');
end

function exportOne(num, name, heightCm, fontPt)
fig = findobj('Type', 'figure', 'Number', num);
fig.Units = 'centimeters';
fig.Position = [2 2 8.5 heightCm];
set(findall(fig, '-property', 'FontSize'), 'FontSize', fontPt);

% remove the titles: the caption in the paper says what the figure is
ax = findobj(fig, 'Type', 'axes');
for a = ax'
    title(a, '');
end

% stacked panels share the x axis: show its labels only on the bottom panel
if numel(ax) > 1
    ys = arrayfun(@(a) a.Position(2), ax);
    [~, iBottom] = min(ys);
    for k = 1:numel(ax)
        if k ~= iBottom
            ax(k).XTickLabel = [];
            xlabel(ax(k), '');
        end
    end
end

% keep only one legend, horizontal, above all the plots
lg = findobj(fig, 'Type', 'legend');
if ~isempty(lg)
    delete(lg(2:end));
    lg = lg(1);
    lg.Orientation = 'horizontal';
    lg.Units = 'normalized';
    % shrink all axes vertically to leave a strip at the top for the legend
    for a = ax'
        a.Units = 'normalized';
        p = a.Position;
        a.Position = [p(1) p(2)*0.93 p(3) p(4)*0.93];
    end
    lg.Position(1) = 0.5 - lg.Position(3)/2;
    lg.Position(2) = 1 - lg.Position(4) - 0.005;
end

drawnow;
outDir = fullfile(getenv('HOME'), 'Desktop', 'Paper_figures');
if ~exist(outDir, 'dir'), mkdir(outDir); end
exportgraphics(fig, fullfile(outDir, name), 'Resolution', 600);
end
