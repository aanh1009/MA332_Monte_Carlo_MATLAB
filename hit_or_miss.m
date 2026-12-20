function results = hit_or_miss()
% Estimate volume under f by counting hits in [0,1]^d x [0,3^d].
cfg = settings_mc();
estimates = zeros(cfg.trials,numel(cfg.dims));
for j = 1:numel(cfg.dims)
    d = cfg.dims(j);
    M = 3^d;                            % Maximum of f on the unit cube
    rng(cfg.seed+d,'twister');          % Same X as in sample_mean.m
    heights = RandStream('mt19937ar','Seed',cfg.seed+1000+d);
    for trial = 1:cfg.trials
        X = rand(cfg.N,d);
        Y = M * rand(heights,cfg.N,1);  % Independent random heights
        hits = sum(Y <= cfg.f(X));
        estimates(trial,j) = M * hits / cfg.N;
    end
end
% Hit probability = 1/M, so Var(M * hit indicator) = M - 1.
theory = sqrt((3.^cfg.dims - 1)/cfg.N);
results = report_mc(cfg,estimates,theory,'hit_or_miss','Hit-or-miss');
end
