% Output the Std error of params and CI is (1-alpha) confidence area
% =========================================================================
function [ERR, CI] = ParetoHesseAnalysis(X,Hesse, Newparam, alpha)
% =========================================================================
% !!! Most functions need params matrix is horizontal but not vertical !!!
if nargin < 5 || isempty(alpha)
    alpha = 0.05;
end
% 1. Check the Hessian
eigenvalues = eig(Hesse);
if any(eigenvalues <= 0)
    warning('Hesse is not positive');
end

% 2. Calculate the covariance matrix：
% The input is the negative log-likelihood function,(AIC)
% so the returned value is the Hessian of the
% negative log-likelihood function, which is the observed Fisher
% information matrix. This Hesse matrix is positive definite and
% uses the inverse of the Hessian as the covariance matrix.
Cov = inv(Hesse);

% 3. Std errors (In python we can use <scipy>)
ERR = sqrt(diag(Cov));

% 4. CI of <1-alpha>%
N = length(X);
K = length(Newparam);
tc = tinv(1-alpha/2, N-K); % Critical t value
CI = [Newparam'-tc*ERR, Newparam'+tc*ERR];

Names = {'μ', 'K', 'α', 'c', 'p'};
fprintf('\n=== ETAS Parameter ===\n');
fprintf('Param\tValue\tStd\t %.1f%%CI\n', (1-alpha)*100);
for i = 1:length(Newparam)
    fprintf('  %s\t %.4f\t %.4f\t[%.4f, %.4f]\n', ...
        Names{i}, Newparam(i), ERR(i), ...
        CI(i,1), CI(i,2));
end
end

