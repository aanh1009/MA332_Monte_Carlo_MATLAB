function results = high_dimensions()
% Run independently with results = high_dimensions();
cfg = settings_mc();
N = cfg.N;
R = cfg.trials;
d = cfg.highDims(:);
K = numel(d);
sm = zeros(R,K);
hits = zeros(R,K);
M = 3.^d;
for j = 1:K
    fprintf('Simulating d = %d (%d of %d)\n',d(j),j,K);
    % Match the earlier experiments at d=8. Use separate streams for heights.
    coordinates = RandStream('mt19937ar','Seed',cfg.seed+d(j));
    heights = RandStream('mt19937ar','Seed',cfg.seed+1000+d(j));
    for t = 1:R
        X = rand(coordinates,N,d(j));
        values = cfg.f(X);
        sm(t,j) = mean(values);
        Y = M(j)*rand(heights,N,1);
        hits(t,j) = sum(Y <= values);
    end
end
hm = hits .* (M.'/N);
rmse = @(A) sqrt(mean((A-cfg.exact).^2,1)).';
results = table(d, mean(sm,1).', rmse(sm), sqrt(((13/9).^d-1)/N), ...
    mean(hm,1).', rmse(hm), sqrt((M-1)/N), ...
    100*mean(hits==0,1).', sum(hits,1).', ...
    'VariableNames',{'Dimension','SM_Mean','SM_RMSE','SM_Theory',...
    'HM_Mean','HM_RMSE','HM_Theory','ZeroHitPct','TotalHits'});
fprintf('\nSample mean (SM) and hit-or-miss (HM), N = %d, trials = %d\n',N,R);
disp(results);
if any(results.TotalHits==0)
    fprintf('Zero total hits gives empirical RMSE 1. Rare events can make theoretical RMSE much larger.\n');
end
prefix = fullfile(cfg.out,'high_dimensions');
writetable(results,[prefix '_summary.csv']);
diagnostics = table(d,N./M,100*exp(N*log1p(-1./M)), ...
    100*mean(abs(sm-1)<=0.1,1).',100*mean(abs(hm-1)<=0.1,1).',...
    'VariableNames',{'Dimension','ExpectedHitsPerTrial','TheoryZeroHitPct',...
    'SM_Within10Pct','HM_Within10Pct'});
writetable(diagnostics,[prefix '_diagnostics.csv']);
raw = table(repelem(d,R),repmat((1:R)',K,1),sm(:),hm(:),hits(:),...
    'VariableNames',{'Dimension','Trial','SampleMean','HitOrMiss','Hits'});
writetable(raw,[prefix '_trials.csv']);
write_tex(results,cfg,[prefix '_table.tex']);

fig = figure('Color','w','Name','Monte Carlo comparison','Position',[90 90 1050 460]);
for k = 1:2
    subplot(1,2,k);
    if k==1
        obs = results.SM_RMSE; predicted = results.SM_Theory; name = 'Sample mean';
    else
        obs = results.HM_RMSE; predicted = results.HM_Theory; name = 'Hit-or-miss';
    end
    semilogy(d,obs,'o-','LineWidth',1.8); hold on
    semilogy(d,predicted,'--','LineWidth',1.8);
    title(name); grid on; xlabel('Dimension'); ylabel('RMSE (log scale)');
    legend('Empirical','Theoretical','Location','northwest');
end
print(fig,[prefix '_rmse.png'],'-dpng','-r200');
fprintf('Files saved in %s\n',cfg.out);
end

function write_tex(A,cfg,path)
fid = fopen(path,'w');
assert(fid>=0,'Unable to open the LaTeX output.');
cleanup = onCleanup(@() fclose(fid));
line = @(s) fprintf(fid,'%s\n',s);
line('\begin{table}[htbp]');
line('\centering');
line(sprintf('\\caption{Monte Carlo estimates with $N=%d$ evaluations per trial and %d trials per dimension. Zero-hit rates refer to hit-or-miss trials.}',cfg.N,cfg.trials));
line('\label{tab:mc-high-dim}');
line('\resizebox{\linewidth}{!}{%');
line('\begin{tabular}{r rrr rrr r}');
line('\toprule');
line('& \multicolumn{3}{c}{Sample mean} & \multicolumn{3}{c}{Hit-or-miss} & \\');
line('\cmidrule(lr){2-4}\cmidrule(lr){5-7}');
line('$d$ & Mean & RMSE & Theory RMSE & Mean & RMSE & Theory RMSE & Zero hits (\%) \\');
line('\midrule');
for i = 1:height(A)
    row = sprintf('%d & %.4f & %.4g & %.4g & %.4f & %.4g & %.9g & %.1f',A{i,1:8});
    line([row ' \\']);
end
line('\bottomrule');
line('\end{tabular}}');
line('\end{table}');
end
