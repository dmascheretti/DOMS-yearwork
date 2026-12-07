function [w, wp, wpp] = beam_shape(coef, gamma, Ld, x, dom)
% BEAM_SHAPE  Mode shape w and its derivatives w', w'' at global abscissas x.
%   coef  : [A1 B1 C1 D1 A2 B2 C2 D2 ...], 4 coefficients per domain
%   gamma : wave number [1/m], gamma^4 = omega^2 m / EI (same m, EI everywhere)
%   Ld    : lengths of the domains, left to right, e.g. [L L]
%   x     : global abscissas, measured from the left end of domain 1
%   dom   : (optional) force the domain used for all x (for integrals per domain)
% In domain j, with LOCAL abscissa xl from 0 (left end) to Ld(j):
%   w = A cos(gamma xl) + B sin(gamma xl) + C cosh(gamma xl) + D sinh(gamma xl)
% A point on the border between two domains is taken in the left one.
edges = [0 cumsum(Ld)];
w = zeros(size(x));  wp = w;  wpp = w;
for n = 1:numel(x)
    if nargin == 5
        j = dom;
    else
        j = find(x(n) <= edges(2:end) + 1e-12, 1);
        if isempty(j), j = length(Ld); end
    end
    c  = coef(4*j-3 : 4*j);
    gx = gamma * (x(n) - edges(j));
    w(n)   =           c(1)*cos(gx) + c(2)*sin(gx) + c(3)*cosh(gx) + c(4)*sinh(gx);
    wp(n)  = gamma   *(-c(1)*sin(gx) + c(2)*cos(gx) + c(3)*sinh(gx) + c(4)*cosh(gx));
    wpp(n) = gamma^2 *(-c(1)*cos(gx) - c(2)*sin(gx) + c(3)*cosh(gx) + c(4)*sinh(gx));
end
end
