function [fval,grad]=ParetoHandel(X, lam, xita, A)
[fval]=ParetoAIC(X, lam, xita, A);
[grad]=ParetoGrad(X, lam, xita, A);
end