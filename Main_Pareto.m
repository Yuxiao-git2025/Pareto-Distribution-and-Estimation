%                        Parameter setting
lam=2;
n=1e3;
A=2;
%%                            Pareto
Xp=rpareto(n,lam,A);
ParetoPlot(Xp,lam,A);

%%                         Tapered Pareto
xita=3;
Xtp=rtappareto(n,lam,xita,A);
TaperedParetoPlot(Xtp,lam,xita,A);

%%                           MLE Procedure
clc;
lam0=4;
xita0=1;
[ParamNew, AICNew,GradNew,HesseNew]=ParetoMLE(Xtp, lam0, xita0, A);
lam1=ParamNew(1);
xita1=ParamNew(2);
%%                     Retrospect the distribution
Xtp1=rtappareto(n,lam1,xita1,A);
TaperedParetoPlot(Xtp1,lam1,xita1,A);

%%                           Standard error
[ERR, CI] = ParetoHesseAnalysis(Xtp,HesseNew, ParamNew);




% ========================================================================
%%                            Mag test from data

clc;
[time,mag,Mmin,lon,lat]=LoadGansu();
[Paramag]=ParetoMLE(mag, [], [], Mmin);
%%
TaParetoMagPlot(mag,Paramag(1),Paramag(2),Mmin)
