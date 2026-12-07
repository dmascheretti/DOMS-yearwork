function [gL, gLgrid, detH] = beam_roots(Hfun, gLmax, nscan)
% BEAM_ROOTS  Natural frequencies of a beam system: zeros of det(H(gammaL)).
%   gL = beam_roots(Hfun, gLmax) returns the values of gamma*L in (0, gLmax]
%   where det(H) = 0.  Hfun is a function handle: H = Hfun(gammaL).
%   Step 1: compute det(H) on a fine grid and look for sign changes
%           (det(H) is continuous, so a sign change brackets a zero).
%   Step 2: refine each zero inside its bracket with fzero.
%   [gL, gLgrid, detH] = ... also returns the scan, e.g. to plot det(H).
if nargin < 3
    nscan = 2000;
end
gLgrid = linspace(gLmax/nscan, gLmax, nscan);   % gammaL = 0 excluded
detH = zeros(1, nscan);
for n = 1:nscan
    detH(n) = det(Hfun(gLgrid(n)));
end
idx = find(sign(detH(1:end-1)) .* sign(detH(2:end)) < 0);
gL = zeros(1, length(idx));
for k = 1:length(idx)
    gL(k) = fzero(@(x) det(Hfun(x)), [gLgrid(idx(k)) gLgrid(idx(k)+1)]);
end
end
