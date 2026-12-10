% point5.m - FRFs a), b), e) with a modal model of the first two modes,
% superimposed on the full FE model (yearwork point 5)
%   a) vertical displacement of A   / vertical force at A
%   b) vertical displacement of D   / vertical force at A
%   e) horizontal displacement of B / horizontal force at A
%
% Modal model: x = [Phi2] q, with [Phi2] = [phi1 phi2]. The modal matrices
% are diagonal (Rayleigh damping), so each mode is a 1-dof system:
%   (-Omega^2*m_i + i*Omega*c_i + k_i) q_i = phi_i' * F
clear; close all;
tower_load

% modes of the free structure (the symmetrisation only removes round-off)
Ks = (Kff + Kff')/2;
Ms = (Mff + Mff')/2;
[V, L] = eig(Ks, Ms);
[w2, s] = sort(diag(L));
V = V(:, s);
fprintf('first 6 natural frequencies [Hz]: %s\n', mat2str(sqrt(w2(1:6))'/(2*pi), 5));

P  = V(:, 1:2);                 % first two modes
m  = diag(P'*Mff*P);            % modal masses
c  = diag(P'*Cff*P);            % modal damping
kk = diag(P'*Kff*P);            % modal stiffnesses
fprintf('modal damping ratios h1, h2: %s (fit: 0.00301, 0.00494)\n', ...
    mat2str((c ./ (2*sqrt(kk.*m)))', 4));

jAy = idb(nA,2);  jDy = idb(nD,2);  jBx = idb(nB,1);   % output dofs

f = 0:0.01:16;
W = 2*pi*f;
Ha = zeros(numel(f), 2);        % column 1: full FE model, column 2: 2-mode model
Hb = zeros(numel(f), 2);
He = zeros(numel(f), 2);
for k = 1:numel(f)
    % full FE model (as in point 3)
    D  = -W(k)^2*Mff + 1i*W(k)*Cff + Kff;
    Xv = D \ Fy;                % vertical force at A
    Xh = D \ Fx;                % horizontal force at A
    % 2-mode model
    d   = -W(k)^2*m + 1i*W(k)*c + kk;       % modal dynamic stiffnesses (2 x 1)
    X2v = P * ((P'*Fy) ./ d);
    X2h = P * ((P'*Fx) ./ d);
    Ha(k,:) = [Xv(jAy)  X2v(jAy)];
    Hb(k,:) = [Xv(jDy)  X2v(jDy)];
    He(k,:) = [Xh(jBx)  X2h(jBx)];
end

leg = {'full FE model', 'modal model, 2 modes'};
bode_lin(f, Ha, '|x_{A,y} / F_{A,y}| [m/N]', ...
    'a) vertical displacement of A / vertical force at A', leg);
save_fig('results/point5_FRF_a');
bode_lin(f, Hb, '|x_{D,y} / F_{A,y}| [m/N]', ...
    'b) vertical displacement of D / vertical force at A', leg);
save_fig('results/point5_FRF_b');
bode_lin(f, He, '|x_{B,x} / F_{A,x}| [m/N]', ...
    'e) horizontal displacement of B / horizontal force at A', leg);
save_fig('results/point5_FRF_e');

% numbers to discuss: static value and error at the first two peaks
names = {'a', 'b', 'e'};
Hall = {Ha, Hb, He};
for n = 1:3
    H = Hall{n};
    fprintf('%s) at 0 Hz: full %.3e, 2 modes %.3e m/N (%.0f %%)\n', names{n}, ...
        real(H(1,1)), real(H(1,2)), 100*real(H(1,2))/real(H(1,1)));
end
