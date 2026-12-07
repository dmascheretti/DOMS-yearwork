%% DOMS written exam - Problem 1 - worked example: in-course test of 10 November 2025
% Use it as a TEMPLATE when the input is an imposed displacement of a
% CONSTRAINT (hinge, cart, slider): GENERAL APPROACH, the constraint
% displacement is kept as an extra coordinate and the matrices are partitioned.
% Point 4 (reaction of the constraint) and point 5 (new preloads) included.
%
% System (vertical plane):
%   - bar OA (m1, J1, length 2*L1) hinged in O; the hinge O moves horizontally,
%     X = y0*exp(i*Omega*t);
%   - bar AB (m2, J2, length 2*L2) welded to OA in A at a relative angle alpha;
%   - vertical spring-damper (k1, c1) between B and the ceiling;
%   - bar AC (m3, J3, length 2*L3) hinged in A, hanging down;
%   - horizontal spring-damper (k2, c2) between C and a wall on the right.
% Coordinates: q = [theta; phi; X]
%   theta : angle of OA from the horizontal (AB is at theta + alpha)
%   phi   : angle of AC from the downward vertical
%   X     : horizontal displacement of the hinge O (imposed: not free)
%
% Expected output (official solution): f = 2.9319, 5.2167 Hz;
% preloads for m3 = 8 kg: dL1e = 0.044905 m, dL2e = 0.013080 m.
%
% Sections marked EDIT change from exam to exam; the others stay the same.

clear; close all; clc
make_plots = true;
save_figs  = false;
code       = 'SNxxxx';

%% EDIT - data (SI units)
m1 = 10;  m2 = 7;  m3 = 5;
J1 = 0.8;  J2 = 0.4;  J3 = 0.15;
L1 = 0.5;  L2 = 0.4;  L3 = 0.3;
k1 = 3000;  k2 = 3000;  c1 = 3;  c2 = 3;
dL1e = 0.0384;  dL2e = 0.0082;
thetae = pi/12;  phie = pi/4;  alpha = pi/12;
g = 9.81;
qe = [thetae; phie; 0];
free = [1 2];           % EDIT: indices of the free coordinates (F)
cons = 3;               % EDIT: index of the imposed coordinate (C)

%% EDIT - point 1: physical coordinates and their Jacobians at equilibrium
% Origin in the initial position of O, x to the right, y up:
%   xG1 = X + L1 cos(th)                        yG1 = L1 sin(th)
%   xG2 = X + 2L1 cos(th) + L2 cos(th+alpha)    yG2 = 2L1 sin(th) + L2 sin(th+alpha)
%   xG3 = X + 2L1 cos(th) + L3 sin(phi)         yG3 = 2L1 sin(th) - L3 cos(phi)
%   rotations: th (OA), th (AB, welded), phi (AC)
st = sin(thetae);  ct = cos(thetae);
sa = sin(thetae + alpha);  ca = cos(thetae + alpha);
sp = sin(phie);  cp = cos(phie);
mph = diag([m1 m1 J1 m2 m2 J2 m3 m3 J3]);
Lm  = [ -L1*st              0       1;
         L1*ct              0       0;
         1                  0       0;
        -2*L1*st - L2*sa    0       1;
         2*L1*ct + L2*ca    0       0;
         1                  0       0;
        -2*L1*st            L3*cp   1;
         2*L1*ct            L3*sp   0;
         0                  1       0 ];

% Elongations (increments from equilibrium):
%   dl1 = -yB,  yB = 2L1 sin(th) + 2L2 sin(th+alpha)   (k1 above B)
%   dl2 = -xC,  xC = X + 2L1 cos(th) + 2L3 sin(phi)    (k2 to the right of C)
kph = diag([k1 k2]);
cph = diag([c1 c2]);
Lk  = [ -2*L1*ct - 2*L2*ca    0          0;
         2*L1*st             -2*L3*cp   -1 ];
Lc  = Lk;

KG    = m1*g*diag([-L1*st 0 0]) + m2*g*diag([-2*L1*st - L2*sa 0 0]) ...
      + m3*g*diag([-2*L1*st L3*cp 0]);
KelII = k1*dL1e*diag([2*L1*st + 2*L2*sa 0 0]) + k2*dL2e*diag([2*L1*ct 2*L3*sp 0]);

%% Assembly (same in every exam)
M = Lm' * mph * Lm;
C = Lc' * cph * Lc;
K = Lk' * kph * Lk + KG + KelII;
% partition: F = free coordinates, C = imposed coordinate
MFF = M(free, free);  MFC = M(free, cons);  MCF = M(cons, free);  MCC = M(cons, cons);
CFF = C(free, free);  CFC = C(free, cons);  CCF = C(cons, free);  CCC = C(cons, cons);
KFF = K(free, free);  KFC = K(free, cons);  KCF = K(cons, free);  KCC = K(cons, cons);
disp('Point 1: equations of the free coordinates')
disp('  MFF*qFdd + CFF*qFd + KFF*qF = -(MFC*Xdd + CFC*Xd + KFC*X)')
MFF, CFF, KFF, MFC, CFC, KFC

%% EDIT - check of point 1 with numerical derivatives of the NONLINEAR kinematics
pos = @(q) [ q(3) + L1*cos(q(1));                           L1*sin(q(1));  q(1);
             q(3) + 2*L1*cos(q(1)) + L2*cos(q(1)+alpha);    2*L1*sin(q(1)) + L2*sin(q(1)+alpha);  q(1);
             q(3) + 2*L1*cos(q(1)) + L3*sin(q(2));          2*L1*sin(q(1)) - L3*cos(q(2));  q(2) ];
dl  = @(q) [ -(2*L1*sin(q(1)) + 2*L2*sin(q(1)+alpha));
             -(q(3) + 2*L1*cos(q(1)) + 2*L3*sin(q(2))) ];
wg  = g * [0 m1 0 0 m2 0 0 m3 0]';
Lm_num = numjac(pos, qe);
Lk_num = numjac(dl, qe);
K_num  = Lk_num'*kph*Lk_num + numhess(dl, qe, [k1*dL1e; k2*dL2e]) + numhess(pos, qe, wg);
fprintf('Check: max error Lm = %.1e, Lk = %.1e, relative error K = %.1e\n', ...
        max(abs(Lm(:) - Lm_num(:))), max(abs(Lk(:) - Lk_num(:))), ...
        max(abs(K(:) - K_num(:))) / max(abs(K(:))));
res = Lk' * [k1*dL1e; k2*dL2e] + Lm' * wg;
fprintf('Static check (free coordinates): dV/dq = [%.2f  %.2f] N m (should be ~0)\n', res(free));

%% Point 2: natural frequencies and mode shapes (constraint fixed: X = 0)
[V, D] = eig(MFF \ KFF);
[lambda, order] = sort(diag(D));
V = V(:, order);
fn = sqrt(lambda) / (2*pi);
for j = 1:size(V, 2)
    [~, imax] = max(abs(V(:, j)));
    V(:, j) = V(:, j) / V(imax, j);
end
disp('Point 2: natural frequencies [Hz]'), disp(fn')
disp('Mode shapes (columns, rows = [theta; phi])'), disp(V)

%% EDIT - points 3 and 4: FRF loop
f  = 0:0.01:10;
y0 = 1;
nf = length(f);
G_yG2 = zeros(1, nf);  G_F2 = zeros(1, nf);
G_H   = zeros(1, nf);  G_V  = zeros(1, nf);  G_H_check = zeros(1, nf);
for n = 1:nf
    W   = 2*pi*f(n);
    DFF = -W^2*MFF + 1i*W*CFF + KFF;
    DFC = -W^2*MFC + 1i*W*CFC + KFC;
    DCF = -W^2*MCF + 1i*W*CCF + KCF;
    DCC = -W^2*MCC + 1i*W*CCC + KCC;
    qF  = DFF \ (-DFC * y0);         % free coordinates [theta; phi]
    q   = [qF; y0];                  % all coordinates (X = y0)

    % Point 3
    G_yG2(n) = Lm(5, :) * q;
    G_F2(n)  = (k2 + 1i*W*c2) * (Lk(2, :) * q);
    F1       = (k1 + 1i*W*c1) * (Lk(1, :) * q);

    % Point 4a: horizontal force applied by the hinge = generalised force on X
    G_H(n) = DCF * qF + DCC * y0;
    % Point 4b: vertical force of the hinge by dynamic equilibrium of the whole system
    %   V + F1 - sum(m g) = sum(m yGdd): dynamic part V = sum(m yGdd) - F1
    ydd = -W^2 * Lm * q;             % accelerations of all physical coordinates
    G_V(n) = m1*ydd(2) + m2*ydd(5) + m3*ydd(8) - F1;
    % check of 4a with the same method: H + F2 = sum(m xGdd)
    G_H_check(n) = m1*ydd(1) + m2*ydd(4) + m3*ydd(7) - G_F2(n);
end
fprintf('Check of point 4a (partition vs dynamic equilibrium): %.1e\n', ...
        max(abs(G_H - G_H_check)) / max(abs(G_H)));

%% EDIT - point 5: preloads for a new equilibrium (here m3 = 8 kg)
% Static equilibrium of the free coordinates:  Lk(:,F)' * Fe + Lm(:,F)' * wg = 0
% with Fe = k.*dLe the static spring forces: 2 equations, 2 unknowns.
m3new  = 8;
wg_new = g * [0 m1 0 0 m2 0 0 m3new 0]';
Fe     = -(Lk(:, free)') \ (Lm(:, free)' * wg_new);
dLe    = Fe ./ [k1; k2];
fprintf('Point 5: m3 = %g kg -> dL1e = %.6f m, dL2e = %.6f m\n', m3new, dLe);

%% Plots
if make_plots
    plot_frf(f, G_yG2, 'y_{G2}/y_0', 'm/m');  if save_figs, savefig([code '1.fig']); end
    plot_frf(f, G_F2,  'F_2/y_0',    'N/m');  if save_figs, savefig([code '2.fig']); end
    plot_frf(f, G_H,   'H_O/y_0',    'N/m');  if save_figs, savefig([code '3.fig']); end
    plot_frf(f, G_V,   'V_O/y_0',    'N/m');  if save_figs, savefig([code '4.fig']); end
end
