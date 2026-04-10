function d=dtappareto(X, lam, xita, A)
d=zeros(size(X));
ind=(X>=A);

d(ind) = (lam./X(ind)+1/xita) .* ...
                (A./X(ind)).^lam .* ...
                exp((A-X(ind))./xita);

end