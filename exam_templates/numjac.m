function J = numjac(f, q0)
% NUMJAC  Jacobian of a vector function by central differences.
%   J = numjac(f, q0) returns J(i,j) = d f_i / d q_j at q = q0.
%   f must take a column vector q and return a column vector.
%   Used only to CHECK the Jacobians written by hand (point 1 of Problem 1).
h  = 1e-6;                 % step: small, but well above round-off
n  = length(q0);
f0 = f(q0);
J  = zeros(length(f0), n);
for j = 1:n
    dq = zeros(n, 1);
    dq(j) = h;
    J(:, j) = (f(q0 + dq) - f(q0 - dq)) / (2*h);
end
end
