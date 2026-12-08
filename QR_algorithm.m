% Steps for QR algorithm 
% Starting with A_0 = A for each iteration k= 1, 2, 3 ... 
% Compute QR decomposition where A_k = Q_kR_k where Q_k is orthogonal and 
% R_k is upper triangular 
% Reverse multiply with A_(k+1) = R_kQ_k
% Compute eigenvalues from diagonal entries of R_k 
% Repeat until eigenvalues converge within tolerance

A = [2 -2 1; 0 1 0; 0 -2 3];
eigenvalues = basic_qr(A, 100, 1e-12)

function eigs_out = basic_qr(A, max_iter, tol)
A_k = A;

for k = 1:max_iter
    [Q, R] = qr(A_k);
    A_k = R * Q;

    if norm(tril(A_k, -1)) < tol
        break
    end
end

eigs_out = diag(A_k);
end