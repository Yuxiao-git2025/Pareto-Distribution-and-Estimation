%                          Optimization
%                           (2025/8/13)
% =========================================================================
function [ParamNew, AICNew,Gradnew,HesseNew]=ParetoMLE(X, lam0, xita0, A)
fprintf('================================================ \n')
param0=[lam0,xita0];
if isempty(lam0) || isempty(A)
    param0=[2,2];
end
if isempty(A)
    error('Check the A value');
end
Opt = optimoptions('fmincon', ...
    'Algorithm', 'interior-point', ...
    'Display', 'iter', ...
    'MaxIterations', 1e2, ...
    'StepTolerance', 1e-6, ...
    'ConstraintTolerance', 1e-6, ...
    'SpecifyObjectiveGradient', true, ...
    'HessianApproximation', 'bfgs');

FuncHandel=@(param) ParetoHandel(X, param(1), param(2), A);
lb = [0.001, 0.001];         % Low
ub = [10 , 10];              % Up

[ParamNew,AICNew]=fmincon(FuncHandel,param0,[],[],[],[],lb,ub,[],Opt);

[Gradnew]=ParetoGrad(X, ParamNew(1), ParamNew(2), A);
[HesseNew]=ParetoHesse(X, ParamNew(1), ParamNew(2), A);
fprintf(['The New Parameter should be \n', num2str(ParamNew)]);
fprintf('\n');
fprintf(['The New AIC value should be \n', num2str(AICNew)]);
fprintf('\n');
fprintf(['The Gradient value should be \n', num2str(Gradnew)]);
fprintf('\n');
fprintf(['The Hesse value should be \n', mat2str(HesseNew)]);
fprintf('\n');

end