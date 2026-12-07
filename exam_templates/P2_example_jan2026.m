%% DOMS written exam - Problem 2 - worked example: test of 12 January 2026
% TEMPLATE for the beam problem. Write the function H_xxx.m on paper first
% (point 1), then edit only the sections marked EDIT.
%
% Beam: two spans of length L (m, EI), spring k to ground at both ends,
% pin in the middle. Force F0 at L/2 from the left end, output at the left end.
% Point 2: natural frequencies in 0-200 Hz and mode shapes.
% Point 3: FRF by mode superposition, h = 0.02 for all modes, log scale.
%
% Helper functions (same folder): beam_roots, beam_mode, beam_shape.

clear; close all; clc
make_plots = true;
save_figs  = false;
code       = 'SNxxxx';

%% EDIT - data and description of the beam
EI = 2e6;  m = 6;  L = 3;  k = 1e6;
p = struct('EI', EI, 'm', m, 'L', L, 'k', k);   % parameters used inside H
Hfun = @(gL) H_jan2026(gL, p);   % your H function, written in gamma*L
Ld   = [L L];                    % lengths of the domains, left to right
fmax = 200;                      % frequency range of the text [Hz]
% lumped elements (global x from the left end), needed in the modal parameters
springs  = [0 k; 2*L k];         % [x k]   translational springs to ground
rsprings = zeros(0, 2);          % [x kt]  rotational springs
bodies   = zeros(0, 3);          % [x M J] rigid bodies
% FRF
xin  = L/2;                      % position of the force
xout = 0;                        % position of the output displacement
h    = 0.02;                     % non-dimensional damping, all modes

%% Point 2: natural frequencies = zeros of det(H)
% gamma^4 = omega^2 m / EI  ->  largest gamma*L of the range
gLmax = sqrt(2*pi*fmax) * (m/EI)^0.25 * L;
gL    = beam_roots(Hfun, gLmax);
gam   = gL / L;
fn    = gam.^2 * sqrt(EI/m) / (2*pi);
nm    = length(fn);
fprintf('Point 2: %d natural frequencies in 0-%g Hz [Hz]:\n', nm, fmax);
disp(fn)

%% Mode shapes, modal mass and modal stiffness
xplot = linspace(0, sum(Ld), 1001);
edges = [0 cumsum(Ld)];
mk = zeros(1, nm);  kk = zeros(1, nm);
phi_in = zeros(1, nm);  phi_out = zeros(1, nm);
for i = 1:nm
    [coef, quality] = beam_mode(Hfun(gL(i)));
    % scale the mode so that its largest displacement is +1
    wplot = beam_shape(coef, gam(i), Ld, xplot);
    [~, imax] = max(abs(wplot));
    coef  = coef / wplot(imax);
    wplot = wplot / wplot(imax);

    % modal mass and stiffness: integrals domain by domain + lumped elements
    for j = 1:length(Ld)
        xj = linspace(edges(j), edges(j+1), 1001);
        [wj, ~, wppj] = beam_shape(coef, gam(i), Ld, xj, j);
        mk(i) = mk(i) + trapz(xj, m  * wj.^2);
        kk(i) = kk(i) + trapz(xj, EI * wppj.^2);
    end
    for r = 1:size(springs, 1)
        kk(i) = kk(i) + springs(r, 2) * beam_shape(coef, gam(i), Ld, springs(r, 1))^2;
    end
    for r = 1:size(rsprings, 1)
        [~, wpr] = beam_shape(coef, gam(i), Ld, rsprings(r, 1));
        kk(i) = kk(i) + rsprings(r, 2) * wpr^2;
    end
    for r = 1:size(bodies, 1)
        [wb, wpb] = beam_shape(coef, gam(i), Ld, bodies(r, 1));
        mk(i) = mk(i) + bodies(r, 2) * wb^2 + bodies(r, 3) * wpb^2;
    end
    phi_in(i)  = beam_shape(coef, gam(i), Ld, xin);
    phi_out(i) = beam_shape(coef, gam(i), Ld, xout);

    fprintf('mode %d: f = %8.3f Hz, singular-value check %.1e\n', i, fn(i), quality);
    if make_plots
        figure
        plot(xplot, wplot, 'LineWidth', 1.5), grid on, hold on
        plot(xplot, 0*xplot, 'k')
        xlabel('x [m]'), ylabel('w [-]')
        title(sprintf('Mode %d: %.2f Hz', i, fn(i)))
        if save_figs, savefig(sprintf('%sP2%d.fig', code, i)); end
    end
end

% check: sqrt(k_i/m_i) must give back the natural frequencies
% (if not, a lumped element is missing in mk or kk)
fprintf('check sqrt(k/m) vs det(H)=0: max difference %.1e %%\n', ...
        100 * max(abs(sqrt(kk./mk)/(2*pi) - fn) ./ fn));

%% Point 3: FRF by mode superposition  w(xout)/F(xin)
ck = 2 * h * sqrt(mk .* kk);             % modal damping
f  = 0:0.01:fmax;
W  = 2*pi*f;
G  = zeros(size(f));
for i = 1:nm
    G = G + phi_out(i) * phi_in(i) ./ (-W.^2*mk(i) + 1i*W*ck(i) + kk(i));
end
if make_plots
    figure
    subplot(2, 1, 1), semilogy(f, abs(G)), grid on
    ylabel('|w_{out}/F_{in}| [m/N]'), title('FRF by mode superposition')
    subplot(2, 1, 2), plot(f, angle(G)*180/pi), grid on
    xlabel('frequency [Hz]'), ylabel('phase [deg]')
    if save_figs, savefig([code 'P2FRF.fig']); end
end
