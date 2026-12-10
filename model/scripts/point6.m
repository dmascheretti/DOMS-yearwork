% point6.m - response to the conductor failure (yearwork point 6)
% Vertical force at A: f(t) = Fmax*sin(pi*t/dT) for 0 <= t <= dT, then 0.
%
% Method: the DFT, as in the slides "Periodic excitation - Fourier series and
% Fourier transform" (slides 7-10):
%   F_k = sum_j f_j exp(-i*2*pi*k*j/N)                      -> fft
%   X_k = G(i*Omega_k) F_k, Omega_k = 2*pi*k/T, k = 0..NF   (NF = floor(N/2 - 1))
%   X_(N-k) = conj(X_k)
%   x_j = 1/N sum_k X_k exp(i*2*pi*k*j/N)                   -> ifft
% G is the FRF of the full FE model, computed at each Omega_k. It is used only
% up to 16 Hz (the range the model was built for); the harmonics above are 0.
% The DFT treats the force as periodic with period T: this is why the result
% changes with T. A long T (40 s) is used as the reference (true transient).
clear; close all;
tower_load

Fmax = 40000;          % peak force [N]
dT   = 0.3;            % pulse duration [s]
dt   = 0.005;          % time step [s] (sampling frequency 200 Hz)
fcut = 16;             % highest frequency used [Hz]
Tlist = [1 2 4 6];     % time-history lengths asked by the assignment [s]
Tref  = 40;            % long T for the reference curve [s]
jA = idb(nA,2);        % vertical dof of A

allT = [Tlist Tref];
res = cell(numel(allT), 1);
for n = 1:numel(allT)
    T = allT(n);
    N = round(T/dt);
    t = (0:N-1)*dt;                        % t_j = j*dt, j = 0..N-1
    fA = Fmax*sin(pi*t/dT) .* (t <= dT);   % half-sine pulse, then zero
    Fk = fft(fA);                          % DFT of the force
    fk = (0:N-1)/T;                        % frequency of harmonic k [Hz]
    NF = floor(N/2 - 1);
    Xk = zeros(1, N);                      % displacement harmonics
    Ak = zeros(1, N);                      % acceleration harmonics
    for k = 0:NF                           % harmonic k is element k+1 in MATLAB
        if fk(k+1) > fcut
            break;                         % model valid only up to 16 Hz
        end
        Wk = 2*pi*fk(k+1);
        XF = (-Wk^2*Mff + 1i*Wk*Cff + Kff) \ Fy;   % FRF column: unit vertical force at A
        Xk(k+1) = XF(jA) * Fk(k+1);
        Ak(k+1) = -Wk^2 * Xk(k+1);         % acceleration = -Omega^2 * displacement
    end
    for k = 1:NF                           % X_(N-k) = conj(X_k)
        Xk(N-k+1) = conj(Xk(k+1));
        Ak(N-k+1) = conj(Ak(k+1));
    end
    res{n}.T = T;
    res{n}.t = t;
    res{n}.f = fA;
    res{n}.x = real(ifft(Xk));             % back to time; real() removes round-off
    res{n}.a = real(ifft(Ak));
end

% table of results, compared with the reference (long T)
ref = res{end};
fprintf('   T [s]   max|x_A| [mm]   x_A(0) [mm]   max|a_A| [m/s^2]   error vs reference\n');
for n = 1:numel(allT)
    r = res{n};
    xr = interp1(ref.t, ref.x, r.t);       % reference on the same samples
    err = max(abs(r.x - xr)) / max(abs(ref.x));
    [xmax, imax] = max(abs(r.x));
    fprintf('%7.0f %12.2f at %.3f s %10.2f %16.2f %18.0f %%\n', r.T, 1e3*xmax, r.t(imax), ...
        1e3*r.x(1), max(abs(r.a)), 100*err);
end

% force
figure('Position', [100 100 800 300]);
plot(res{end}.t, res{end}.f/1000, 'LineWidth', 1);
xlim([0 1]);
grid on;
xlabel('time [s]');
ylabel('f(t) [kN]');
title('Conductor failure: vertical force at A (half-sine, 0.3 s, 40 kN)');
save_fig('results/point6_force');

% displacement and acceleration of A, one panel per T, reference dashed
qty    = {'x', 'a'};
scale  = [1e3 1];
ylab   = {'x_{A,y} [mm]', 'a_{A,y} [m/s^2]'};
fname  = {'results/point6_displacement', 'results/point6_acceleration'};
ttl    = {'vertical displacement of A', 'vertical acceleration of A'};
for q = 1:2
    figure('Position', [100 100 900 800]);
    for n = 1:numel(Tlist)
        r = res{n};
        subplot(numel(Tlist), 1, n);
        in = ref.t < r.T;
        plot(r.t, scale(q)*r.(qty{q}), 'LineWidth', 1); hold on;
        plot(ref.t(in), scale(q)*ref.(qty{q})(in), 'k--', 'LineWidth', 0.8);
        grid on;
        xlim([0 r.T]);
        ylabel(ylab{q});
        title(sprintf('%s, T = %g s', ttl{q}, r.T));
        if n == 1
            legend({sprintf('DFT, T = %g s', r.T), sprintf('reference (T = %g s)', Tref)}, ...
                'Location', 'northeast');
        end
    end
    xlabel('time [s]');
    save_fig(fname{q});
end
