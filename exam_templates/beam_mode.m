function [coef, quality] = beam_mode(H)
% BEAM_MODE  Coefficients of a mode shape: non-trivial solution of H*X = 0.
%   coef = beam_mode(H) with H evaluated at a natural frequency returns
%   X = [A1 B1 C1 D1 A2 B2 C2 D2 ...] (any scale).
%   H is singular there, so H*X = 0 has a non-zero solution. Numerically H is
%   only nearly singular: the right singular vector of the smallest singular
%   value is the X that H maps closest to zero.
%   quality = smallest / largest singular value: ~1e-10 or less at a true root.
%   (The course script does the same by setting one coefficient to 1, dropping
%   one equation and solving the remaining square system.)
[~, S, V] = svd(H);
coef    = V(:, end);
quality = S(end, end) / S(1, 1);
end
