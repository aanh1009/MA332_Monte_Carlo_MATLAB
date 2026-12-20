function cfg = settings_mc()
% Change the trial count here for all experiments.
cfg.trials = 1000;
cfg.seed = 332;
cfg.dims = [1 2 4 8];
cfg.highDims = [8 9 10 12 14 16 20 24 32 40];
cfg.N = 3^8;   % Same number of function evaluations per approximation
cfg.f = @(X) prod((1 + 5*X.^4)/2, 2);
cfg.exact = 1;
cfg.out = fullfile(fileparts(mfilename('fullpath')),'results');
if ~isfolder(cfg.out)
    mkdir(cfg.out);
end
end
