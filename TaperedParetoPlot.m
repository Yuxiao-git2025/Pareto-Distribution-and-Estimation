function TaperedParetoPlot(Xp,lam,xita,A)
X0p=linspace(min(Xp),max(Xp),1e2);
dXp=dtappareto(X0p,lam,xita,A);
figure;
% normaliza to integral of 1 (pdf)
histogram(Xp,X0p,'Normalization','pdf','LineWidth',1,'EdgeColor',[0 0 0], ...
    'FaceColor',[0.6510    0.6510    0.6510],'FaceAlpha',0.3,'EdgeAlpha',0.6); 
Coutp=histcounts(Xp,X0p,'Normalization','pdf');
hold on;
plot(X0p,dXp,'LineWidth',2,'Color','r','Marker','none');
Fun_defaultAxes; box on;
ylim([0 1.1*max(Coutp)]);
xlim([min(X0p) max(X0p)]);
title('Tapered Pareto');
hold off;

end