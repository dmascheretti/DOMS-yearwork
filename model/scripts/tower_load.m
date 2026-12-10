% tower_load.m - load the matrices exported by dmb_fem2 and partition them.
%
% Used by point4.m, point5.m and point6.m. Run those scripts in the folder that
% contains tower_mkr.mat (dmb_fem2: File -> Load structure -> tower.inp, then
% Export -> Structural matrices). The figures are saved in results/.
%
% dmb_fem2 numbers the free dofs first and the constrained ones last
% (manual, section 5), so each partition is a block of the full matrices.

load tower_mkr.mat                 % M, K, R (damping matrix), idb
C = R;                             % [C] = alpha*[M] + beta*[K]; dmb_fem2 calls it R

nC = 6;                            % constrained dofs: O1 and O2 clamped (x, y, theta)
nF = size(M,1) - nC;               % free dofs (117)
iF = 1:nF;                         % numbers of the free dofs
iC = nF+1:size(M,1);               % numbers of the constrained dofs

% key nodes (see tower.inp and model/README.md, section 5)
nO1 = 1;  nO2 = 2;  nD = 10;  nA = 21;  nB = 26;

% check: the dofs of O1 and O2 must be the last six
if any(idb(nO1,:) <= nF) || any(idb(nO2,:) <= nF)
    error('O1 and O2 are not the last six dofs: check idb');
end

% partitions (L10): FF for the motion, CF for the reactions
Mff = M(iF,iF);  Cff = C(iF,iF);  Kff = K(iF,iF);
Mcf = M(iC,iF);  Ccf = C(iC,iF);  Kcf = K(iC,iF);

% unit forces at A, on the free dofs
Fy = zeros(nF,1);  Fy(idb(nA,2)) = 1;     % vertical (direction 2)
Fx = zeros(nF,1);  Fx(idb(nA,1)) = 1;     % horizontal (direction 1)

if ~exist('results', 'dir')
    mkdir('results');
end
