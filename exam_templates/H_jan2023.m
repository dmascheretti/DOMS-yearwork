function H = H_jan2023(gL, p)
% H matrix of the beam of the test of 31 January 2023.
%   Two spans of length L: clamp at the left end, rigid body (M, J) joining
%   the spans at x = L, free right end. Local x from the left end of each span.
%   p.L, p.m, p.M, p.J : parameters.  Unknowns X = [A1 B1 C1 D1 A2 B2 C2 D2].
% Body conditions divided by EI*gamma^3 (force) and EI*gamma^2 (moment),
% using omega^2 = EI*gamma^4/m:
%   force : EI w1'''(L) - EI w2'''(0) = -omega^2 M w  ->  w1'''/g^3 - w2'''/g^3 + (M g/m) w = 0
%   moment: EI w1''(L)  - EI w2''(0)  =  omega^2 J w' ->  w1''/g^2 - w2''/g^2 - (J g^3/m) w'/g = 0
g  = gL / p.L;
cM = p.M * g / p.m;
cJ = p.J * g^3 / p.m;
c = cos(gL);  s = sin(gL);  ch = cosh(gL);  sh = sinh(gL);
H = zeros(8);
H(1, 1:4) = [1 0 1 0];                    % w1(0) = 0     clamp
H(2, 1:4) = [0 1 0 1];                    % w1'(0) = 0    clamp
H(3, :)   = [ c  s ch sh  -1   0  -1   0];   % w1(L) = w2(0)
H(4, :)   = [-s  c sh ch   0  -1   0  -1];   % w1'(L) = w2'(0)
H(5, :)   = [-c -s ch sh   1 -cJ  -1 -cJ];   % moment balance of the body
H(6, :)   = [ s -c sh ch  cM   1  cM  -1];   % force balance of the body
H(7, 5:8) = [-c -s ch sh];                % w2''(L) = 0   free end
H(8, 5:8) = [ s -c sh ch];                % w2'''(L) = 0  free end
end
