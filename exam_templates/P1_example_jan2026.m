%% DOMS written exam - Problem 1 - worked example: test of 12 January 2026
% Use it as a TEMPLATE when the input is an imposed displacement at the END
% OF A SPRING-DAMPER (simplified approach) and point 4 asks for the contact
% forces of a disk rolling without sliding.
%
% System (vertical plane):
%   - disk (m1, J1, r) rolling without sliding under a fixed circular guide
%     of radius RG and centre O; spring k1 between O and the disk centre C
%     (its preload keeps the disk on the guide);
%   - massless bar of length 2L hinged at C, rigid body (M2, J2) at its end,
%     centre of mass G2 at distance 2L+a from C;
%   - vertical spring-damper (k2, c2) at the middle A of the bar, lower end
%     moved by y0*exp(i*Omega*t);
%   - horizontal spring-damper (k3, c3) between a wall on the left and C.
% Free coordinates (2 dof): q = [psi; theta]
%   psi   : angle of OC from the downward vertical (C moves along a circle of radius R = RG + r)
%   theta : angle of the bar from the horizontal
%
% Expected output (official solution): f = 1.2942, 3.8708 Hz,
% N_static = 1954.3 N, y0_max = 0.0201 m.
%
% Sections marked EDIT change from exam to exam; the others stay the same.

clear; close all; clc
make_plots = true;      % false: no figures (e.g. to test the script quickly)
save_figs  = false;     % true in the exam: saves the .fig files with your code
code       = 'SNxxxx';  % EDIT: first letter of surname, of name, last 4 digits of Person Code

%% EDIT - data (SI units)
m1 = 10;  M2 = 5;  J1 = 0.3;  J2 = 0.01;
L = 0.5;  r = 0.25;  a = 0.05;  RG = 3.0;
k1 = 40e3;  k2 = 2000;  k3 = 12e3;
c2 = 3;  c3 = 3;
dL1e = 0.05;  dL2e = -0.0515;  dL3e = -0.0033;     % static elongations (preloads)
psie = pi/12;  thetae = pi/6;                        % equilibrium position
g = 9.81;

R   = RG + r;      % radius of the circle described by C
eta = R/r;         % rolling without sliding on the outside of the guide: phi = eta*psi
qe  = [psie; thetae];

%% EDIT - point 1: physical coordinates and their Jacobians at equilibrium
% Origin in O, x to the right, y up. Nonlinear kinematics:
%   xC  = R sin(psi)                    yC  = -R cos(psi)
%   phi = eta*psi                       (absolute rotation of the disk)
%   xG2 = xC + (2L+a) cos(theta)        yG2 = yC + (2L+a) sin(theta)
%   theta2 = theta                      (rotation of the body M2)
% Kinetic energy: T = 1/2 * dy' * mph * dy, with dy = Lm * dq
mph = diag([m1 m1 J1 M2 M2 J2]);
Lm  = [ R*cos(psie)    0;
        R*sin(psie)    0;
        eta            0;
        R*cos(psie)   -(2*L+a)*sin(thetae);
        R*sin(psie)    (2*L+a)*cos(thetae);
        0              1 ];

% Spring and damper elongations (increments from equilibrium):
%   dl2 = yA - y0,  yA = yC + L sin(theta)   (k2, c2 below A; y0 = imposed end)
%   dl3 = xC                                 (k3, c3: wall on the left, C on the right)
% k1 joins O and C, whose distance is always R: dl1 never changes, so k1 gives
% no stiffness. Its preload only holds the disk on the guide (points 4-5).
kph = diag([k2 k3]);
cph = diag([c2 c3]);
Lk  = [ R*sin(psie)    L*cos(thetae);
        R*cos(psie)    0 ];
Lc  = Lk;

% Imposed displacement at the end of k2, c2 (simplified approach):
% V = 1/2 k2 (yA - y0)^2  ->  generalised force Q = Lf' * (k2 + i*Omega*c2) * y0
Lf = Lk(1, :);           % = d(yA)/dq

% Second-order terms of the potential energy:
%   gravity: V_g = m1 g yC + M2 g yG2           -> KG = sum m g d2(y)/dq2
%   preload: V_el = sum 1/2 k (dLe + dl)^2      -> KelII = sum k dLe d2(dl)/dq2
KG    = m1*g*[R*cos(psie) 0; 0 0] + M2*g*[R*cos(psie) 0; 0 -(2*L+a)*sin(thetae)];
KelII = k2*dL2e*[R*cos(psie) 0; 0 -L*sin(thetae)] + k3*dL3e*[-R*sin(psie) 0; 0 0];

%% Assembly (same in every exam)
M = Lm' * mph * Lm;
C = Lc' * cph * Lc;
K = Lk' * kph * Lk + KG + KelII;
disp('Point 1: linearised equations  M*qdd + C*qd + K*q = Q')
M, C, K

%% EDIT - check of point 1 with numerical derivatives of the NONLINEAR kinematics
% If you made a mistake in Lm, Lk, KG or KelII, the errors below are not small.
pos = @(q) [ R*sin(q(1));  -R*cos(q(1));  eta*q(1);
             R*sin(q(1)) + (2*L+a)*cos(q(2));  -R*cos(q(1)) + (2*L+a)*sin(q(2));  q(2) ];
dl  = @(q) [ -R*cos(q(1)) + L*sin(q(2));     % yA (the constant y0 does not matter)
              R*sin(q(1)) ];                 % xC
wg  = g * [0 m1 0 0 M2 0]';                  % V_g = wg' * pos(q)
Lm_num = numjac(pos, qe);
Lk_num = numjac(dl, qe);
K_num  = Lk_num'*kph*Lk_num + numhess(dl, qe, [k2*dL2e; k3*dL3e]) + numhess(pos, qe, wg);
fprintf('Check: max error Lm = %.1e, Lk = %.1e, relative error K = %.1e\n', ...
        max(abs(Lm(:) - Lm_num(:))), max(abs(Lk(:) - Lk_num(:))), ...
        max(abs(K(:) - K_num(:))) / max(abs(K(:))));

% Static equilibrium: dV/dq = Lk'*(k.*dLe) + Lm'*wg must be zero at q = qe
res = Lk' * [k2*dL2e; k3*dL3e] + Lm' * wg;
fprintf('Static check: dV/dq = [%.2f  %.2f] N m (should be ~0)\n', res);
% Here the psi equation gives about -87 N m: the dL3e in the text does not
% satisfy equilibrium (equilibrium needs dL3e = -0.99 mm). Use the data of the
% text anyway; the effect on the frequencies is below 0.01 %.

%% Point 2: natural frequencies and mode shapes (undamped)
[V, D] = eig(M \ K);
[lambda, order] = sort(diag(D));
V = V(:, order);
fn = sqrt(lambda) / (2*pi);
for j = 1:size(V, 2)               % scale each mode: largest component = 1
    [~, imax] = max(abs(V(:, j)));
    V(:, j) = V(:, j) / V(imax, j);
end
disp('Point 2: natural frequencies [Hz]'), disp(fn')
disp('Mode shapes (columns, rows = [psi; theta])'), disp(V)

%% Static contact force (needed in point 5)
% Free body of disk + bar + M2, vertical equilibrium (static T = 0, see below):
%   Fel1 cos(psi) - N cos(psi) - Fel2 - (m1 + M2) g = 0
% Fel2 from the moment balance of the massless bar about C:
%   -Fel2 L cos(theta) - M2 g (2L+a) cos(theta) = 0
Fel1e = k1 * dL1e;
Fel2e = -M2 * g * (2*L + a) / L;
Nst   = (Fel1e*cos(psie) - Fel2e - (m1 + M2)*g) / cos(psie);
fprintf('Static normal contact force N_st = %.1f N\n', Nst);

%% EDIT - points 3 and 4: FRF loop
f  = 0:0.01:5;          % EDIT: frequency range of the text [Hz]
y0 = 1;                 % unit input: every output is an FRF (output / y0)
nf = length(f);
G_yG2 = zeros(1, nf);   G_F3 = zeros(1, nf);
G_N   = zeros(1, nf);   G_T  = zeros(1, nf);
for n = 1:nf
    W  = 2*pi*f(n);
    Dyn = -W^2*M + 1i*W*C + K;               % dynamic stiffness matrix
    Q  = Lf' * (k2 + 1i*W*c2) * y0;          % force from the moving end of k2, c2
    q  = Dyn \ Q;                            % complex amplitudes of [psi; theta]

    % Point 3: outputs through the linearised kinematics
    G_yG2(n) = Lm(5, :) * q;                 % vertical displacement of G2
    dl2      = Lk(1, :) * q - y0;            % elongation of k2 (includes y0!)
    dl3      = Lk(2, :) * q;
    G_F3(n)  = (k3 + 1i*W*c3) * dl3;         % elastic + damping force in k3, c3
    Fel2     = (k2 + 1i*W*c2) * dl2;

    % Point 4: contact forces by dynamic equilibrium (D'Alembert)
    % N: force of the guide on the disk along OC (away from O), > 0 in contact
    % T: tangential force, positive along the motion of C for increasing psi
    phidd = -W^2 * eta * q(1);
    yCdd  = -W^2 * Lm(2, :) * q;
    yG2dd = -W^2 * Lm(5, :) * q;
    G_T(n) = -J1 * phidd / r;                % moments about C: J1*phidd = -T*r
    % vertical equilibrium of disk + bar + M2 (k1 has constant length: no dynamic force)
    G_N(n) = (G_T(n)*sin(psie) - Fel2 - m1*yCdd - M2*yG2dd) / cos(psie);
end

%% Point 5: loss of contact
% N(t) = Nst + |G_N| y0 cos(...) stays positive if y0 * max|G_N| < Nst
y0max = Nst / max(abs(G_N));
fprintf('Point 5: max |N/y0| = %.4g N/m at %.2f Hz -> y0_max = %.4g m\n', ...
        max(abs(G_N)), f(abs(G_N) == max(abs(G_N))), y0max);

%% Plots
if make_plots
    plot_frf(f, G_yG2, 'y_{G2}/y_0', 'm/m');  if save_figs, savefig([code '1.fig']); end
    plot_frf(f, G_F3,  'F_3/y_0',    'N/m');  if save_figs, savefig([code '2.fig']); end
    plot_frf(f, G_N,   'N/y_0',      'N/m');  if save_figs, savefig([code '3.fig']); end
    plot_frf(f, G_T,   'T/y_0',      'N/m');  if save_figs, savefig([code '4.fig']); end
end
