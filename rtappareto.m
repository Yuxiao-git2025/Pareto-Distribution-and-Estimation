% =========================================================================
% Generate random numbers following the tapered/truncated Pareto distribution
function z = rtappareto(n, lam, xita, A)
if lam <= 0
    error('lambda>0');end
if xita <= 0
    error('theta>0');end
if A <= 0
    error('a>0');end

% Generate a Pareto distribution
X=rpareto(n,lam,A); 

% Generate a truncated exponential random variable
W=A+exprnd(xita,n,1);

% Take the smaller value from the parallel vectors (Z = min(X, W))
z=min(X, W);
end