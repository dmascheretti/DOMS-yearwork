function Hs = numhess(f, q0, wts)
% NUMHESS  Hessian of the weighted sum s(q) = wts' * f(q), by central differences.
%   Hs = numhess(f, q0, wts) returns Hs(i,j) = d^2 s / (dq_i dq_j) at q = q0.
%   Examples (Problem 1):
%     gravity: f = positions, wts = g*[0 m1 0 ...]'  ->  [K_G]
%     springs: f = elongations, wts = k.*dLe          ->  [K_el,II]
%   Used only to CHECK the stiffness matrix written by hand.
h = 1e-4;
n = length(q0);
s = @(q) wts(:)' * f(q);
Hs = zeros(n);
for i = 1:n
    for j = 1:n
        di = zeros(n, 1);  di(i) = h;
        dj = zeros(n, 1);  dj(j) = h;
        Hs(i, j) = (s(q0+di+dj) - s(q0+di-dj) - s(q0-di+dj) + s(q0-di-dj)) / (4*h^2);
    end
end
end
