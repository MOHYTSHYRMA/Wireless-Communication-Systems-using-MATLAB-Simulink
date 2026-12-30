%% 
K = 1024;
N = 2048;

rng(1);

A = sparse(K,K);

for col = 1:K
    rows = randperm(K,3);
    A(rows,col) = 1;
end

H = [A speye(K)];
