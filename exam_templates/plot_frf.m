function plot_frf(f, G, name, unit)
% PLOT_FRF  Modulus and phase of a frequency response function in a new figure.
%   f    : frequency vector [Hz]
%   G    : complex FRF, same length as f
%   name : title, e.g. 'y_{G2}/y_0'
%   unit : unit of the modulus, e.g. 'm/m' or 'N/m'
figure
subplot(2, 1, 1)
plot(f, abs(G)), grid on
ylabel(['|' name '|  [' unit ']']), title(name)
subplot(2, 1, 2)
plot(f, angle(G)*180/pi), grid on
xlabel('frequency [Hz]'), ylabel('phase [deg]')
end
