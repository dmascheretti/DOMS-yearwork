function H = H_jan2026(gL, p)
% H matrix of the beam of the test of 12 January 2026.
%   Two spans of length L (domain 1: 0..L, domain 2: L..2L, local x from the
%   left end of each span). Spring k to ground at both ends, pin in the middle.
%   p.L, p.EI, p.k : parameters.  Unknowns X = [A1 B1 C1 D1 A2 B2 C2 D2].
% Each row is divided by the power of gamma of its derivative:
%   w/1, w'/gamma, w''/gamma^2, w'''/gamma^3.  At local x = 0:
%   w = A + C,  w'/g = B + D,  w''/g^2 = -A + C,  w'''/g^3 = -B + D
g  = gL / p.L;
cc = p.k / (p.EI * g^3);          % spring term: k*w / (EI*gamma^3)
c = cos(gL);  s = sin(gL);  ch = cosh(gL);  sh = sinh(gL);
H = zeros(8);
H(1, 1:4) = [-1  0  1  0];         % w1''(0) = 0              no moment at the left end
H(2, 1:4) = [cc -1 cc  1];         % EI w1'''(0) = -k w1(0)   spring at the left end
H(3, 1:4) = [ c  s ch sh];         % w1(L) = 0                pin
H(4, 5:8) = [ 1  0  1  0];         % w2(0) = 0                pin
H(5, :)   = [-s  c sh ch   0 -1  0 -1];   % w1'(L) = w2'(0)    rotation continuous
H(6, :)   = [-c -s ch sh   1  0 -1  0];   % w1''(L) = w2''(0)  moment continuous
H(7, 5:8) = [-c -s ch sh];         % w2''(L) = 0              no moment at the right end
H(8, 5:8) = [s -c sh ch] - cc*[c s ch sh];   % EI w2'''(L) = k w2(L)  spring at the right end
end
