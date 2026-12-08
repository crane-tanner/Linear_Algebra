function [lambda, q] = power_method_(A, k)
% Approximates the dominant eigenvalue (lambda) and eigenvector (q)
% of matrix A using k iterations of the normalized Power Method.

n = size(A, 1);       % Match the size of A automatically
q = rand(n, 1);       % Random starting vector to avoid eigenvector traps

for j = 1:k
    q = A * q;
    [~, index] = max(abs(q));
    lambda = q(index(1));
    q = q / lambda;
end
end

A = [2 -2 1; 0 1 0; 0 -2 3];
k = 40;

[lambda, v] = power_method_(A, k)


% For comparison 
[V,D] = eig(A)