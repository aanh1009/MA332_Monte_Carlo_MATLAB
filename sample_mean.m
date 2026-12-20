function results = sample_mean()
% Estimate the integral by averaging function values on the unit cube.
cfg = settings_mc();
estimates = zeros(cfg.trials,numel(cfg.dims));
for j = 1:numel(cfg.dims)
    d = cfg.dims(j);
    rng(cfg.seed+d,'twister');
    for trial = 1:cfg.trials
        X = rand(cfg.N,d);              % Each row is one d-dimensional point
        values = cfg.f(X);              % One function value per row
        estimates(trial,j) = mean(values);
    end
end
% E[g(U)^2] = 13/9 for g(u) = (1+5u^4)/2, U uniform on [0,1].
theory = sqrt(((13/9).^cfg.dims - 1)/cfg.N);
results = report_mc(cfg,estimates,theory,'sample_mean','Sample mean');
end
