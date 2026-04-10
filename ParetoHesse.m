function [Hesse]=ParetoHesse(X, lam, xita, A)

v = lam*xita+X;
% calculate hessian
d2lam = -xita^2*sum(1./v.^2);
d1lam_1xita = sum(X./v.^2);
d2xita = 1/xita^2.*sum(X.*(2*lam*xita+X)./v.^2) + 2/xita^3.*sum(A-X);
Hesse=-2*[d2lam,d1lam_1xita;
        d1lam_1xita,d2xita];
end