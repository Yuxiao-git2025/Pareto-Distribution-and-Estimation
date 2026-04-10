% =========================================================================
% Seed random points
% lam>0, a>0 and lam can be a vector
function X=rpareto(n,lam,A)
% <Y> conform to exponential distribution
Y=exprnd(1/lam, n, 1);
% Transform to Pareto distribution <X>
X=A*exp(Y);
end