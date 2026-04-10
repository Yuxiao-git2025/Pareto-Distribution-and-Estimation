function [AIC]=ParetoAIC(X, lam, xita, A)
% log-likelihood for tapered Pareto (Sum the density get the loglik)
Loglik = sum(log(dtappareto(X, lam, xita, A)));
AIC=-2*Loglik+2*2;
end