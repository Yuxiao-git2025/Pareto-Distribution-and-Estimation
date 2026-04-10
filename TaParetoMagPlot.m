function TaParetoMagPlot(mag,lam,xita,Mmin)
mag0=linspace(min(mag),max(mag),100);
denmag=dtappareto(mag0,lam,xita,Mmin);
figure;
% normaliza to integral of 1 (pdf)
histogram(mag,mag0,'Normalization','pdf','LineWidth',1,'EdgeColor',[ 0.149  0.149  0.149], ...
    'FaceColor',[0.8 0.8 0.8],'FaceAlpha',0.6,'EdgeAlpha',0.6,'DisplayName','Observed Events'); 
Coutp=histcounts(mag,mag0,'Normalization','pdf');
hold on;
plot(mag0,denmag,'LineWidth',2.2,'Color',[1 0 0],'Marker','none', ...
    'DisplayName','Tapered Pareto Fitting');
legend('Location','northeast')
Fun_defaultAxes; box on;
ylim([0 1.1*max(Coutp)]);
xlim([min(mag0) max(mag0)]);
title('Tapered Pareto');
hold off;
end