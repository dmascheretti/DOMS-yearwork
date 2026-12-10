% point4.m - FRFs of the constraint forces (yearwork point 4)
%   f) vertical reaction at O1   / vertical force at A
%   g) horizontal reaction at O2 / vertical force at A
%
% Partitioned equations of motion (L10), with x_C = 0 and no external force on
% the constrained dofs. The first row gives the motion, the second row the
% reactions:
%   X_F(Omega) = (-Omega^2*Mff + i*Omega*Cff + Kff) \ F_F
%   R(Omega)   = (-Omega^2*Mcf + i*Omega*Ccf + Kcf) * X_F(Omega)
% R is the force of the ground on the tower.
clear; close all;
tower_load

f = 0:0.01:16;                 % same frequency range and step as point 3 [Hz]
W = 2*pi*f;                    % [rad/s]
Hf = zeros(size(f));
Hg = zeros(size(f));
for k = 1:numel(f)
    D  = -W(k)^2*Mff + 1i*W(k)*Cff + Kff;          % dynamic stiffness of the free part
    XF = D \ Fy;                                   % free dofs, unit vertical force at A
    Rc = (-W(k)^2*Mcf + 1i*W(k)*Ccf + Kcf) * XF;   % reactions on the 6 constrained dofs
    Hf(k) = Rc(idb(nO1,2) - nF);                   % O1, vertical
    Hg(k) = Rc(idb(nO2,1) - nF);                   % O2, horizontal
end

% static check (Omega = 0): the ground must balance the unit force at A
R0 = Kcf * (Kff \ Fy);
sum_y = R0(idb(nO1,2) - nF) + R0(idb(nO2,2) - nF);
sum_x = R0(idb(nO1,1) - nF) + R0(idb(nO2,1) - nF);
fprintf('Static check: sum of vertical reactions   = %.6f N/N (must be -1)\n', sum_y);
fprintf('              sum of horizontal reactions = %.2e N/N (must be 0)\n', sum_x);
fprintf('f) at 0 Hz: %.4f N/N;  g) at 0 Hz: %.4f N/N\n', real(Hf(1)), real(Hg(1)));

% the three largest peaks of each FRF
for name = {'f', 'g'}
    if strcmp(name{1}, 'f'), H = Hf; else, H = Hg; end
    a = abs(H);
    ip = find(a(2:end-1) > a(1:end-2) & a(2:end-1) > a(3:end)) + 1;   % local maxima
    [~, s] = sort(a(ip), 'descend');
    ip = sort(ip(s(1:min(3, numel(s)))));
    fprintf('%s) peaks: ', name{1});
    fprintf('%.3f N/N at %.2f Hz;  ', [a(ip); f(ip)]);
    fprintf('\n');
end

bode_lin(f, Hf, '|R_{O1,y} / F_{A,y}| [N/N]', ...
    'f) vertical reaction at O1 / vertical force at A');
save_fig('results/point4_FRF_f');

bode_lin(f, Hg, '|R_{O2,x} / F_{A,y}| [N/N]', ...
    'g) horizontal reaction at O2 / vertical force at A');
save_fig('results/point4_FRF_g');
