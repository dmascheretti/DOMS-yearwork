function bode_lin(f, H, amp_label, title_text, legend_text)
% Bode diagram in linear scales: amplitude on top, phase in degrees below.
% f: frequencies [Hz]; H: FRF, one column per curve; legend_text: optional cell array.
figure('Position', [100 100 800 600]);

subplot(2,1,1);
plot(f, abs(H), 'LineWidth', 1);
grid on;
xlim([f(1) f(end)]);
ylabel(amp_label);
title(title_text);
if nargin > 4
    legend(legend_text, 'Location', 'best');
end

subplot(2,1,2);
plot(f, angle(H)*180/pi, 'LineWidth', 1);
grid on;
xlim([f(1) f(end)]);
ylim([-180 180]);
set(gca, 'YTick', -180:90:180);
xlabel('frequency [Hz]');
ylabel('phase [deg]');
end
