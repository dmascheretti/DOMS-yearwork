function save_fig(name)
% Save the current figure as PNG (for the README) and PDF (for the printed copy).
set(gcf, 'PaperPositionMode', 'auto');            % print at the size shown on screen
print(gcf, [name '.png'], '-dpng', '-r150');
set(gcf, 'PaperUnits', 'inches');
pos = get(gcf, 'PaperPosition');                  % figure size on paper [in]
set(gcf, 'PaperSize', pos(3:4), 'PaperPosition', [0 0 pos(3:4)]);   % PDF page = figure
print(gcf, [name '.pdf'], '-dpdf');
end
