% =========================================================================
% Calculate the density of pareto
% lambda>0 & a>0
function d=dpareto(X,lam,A)
if min(X) < A
    error("Invalid data: x < a");
end
if (length(lam)~=1 && length(lam)~=length(X))
    error("Argument lambda is wrong length");
end

d=lam/A.*(A./X).^(lam+1);
end