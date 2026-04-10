function Grad=ParetoGrad(X, lam, xita, A)
% calculate derivatives
v = lam*xita+X;
dlam = xita*sum(1./v) - sum(log(X./A));
dxita = -sum(X./v)/xita - sum(A-X)/xita^2;
Grad=-2*[dlam,dxita];
end