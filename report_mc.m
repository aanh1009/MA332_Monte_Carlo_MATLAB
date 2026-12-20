function summary = report_mc(cfg,estimates,theory,stem,label)
d = cfg.dims;
T = zeros(size(d)); S = T; nodes = T;
for j = 1:numel(d)
    [T(j),S(j),nodes(j)] = grid_rules(cfg,d(j));
end
% For a deterministic estimate, RMSE equals absolute error.
errT = abs(T-cfg.exact);
errS = abs(S-cfg.exact);
errMC = sqrt(mean((estimates-cfg.exact).^2,1));
summary = table(d',nodes',T',S',mean(estimates,1)',errT',errS',errMC',theory', ...
    'VariableNames',{'Dimension','NodesPerAxis','TrapEstimate','SimpsonEstimate',...
    'MCMean','TrapAbsError','SimpsonAbsError','MC_RMSE','Theory_RMSE'});
if strcmp(stem,'hit_or_miss')
    summary.ExpectedHits = cfg.N ./ (3.^d');
    summary.ZeroHitPct = 100*mean(estimates==0,1)';
    summary.TheoryZeroHitPct = 100*(1-3.^(-d')).^cfg.N;
end
fprintf('\n%s | %d evaluations per estimate | %d trials\n',label,cfg.N,cfg.trials);
errors = [errT; errS; errMC];
base = errors(:,1:end-1);
base(base<=eps) = NaN;
growth = [nan(3,1), errors(:,2:end)./base];
summary.TrapGrowth = growth(1,:).';
summary.SimpsonGrowth = growth(2,:).';
summary.MCGrowth = growth(3,:).';
disp(summary);
prefix = fullfile(cfg.out,stem);
writetable(summary,[prefix '_summary.csv']);
names = arrayfun(@(k) sprintf('d%d',k),d,'UniformOutput',false);
writetable(array2table(estimates,'VariableNames',names),[prefix '_trials.csv']);

fig = figure('Color','w','Name',label,'Position',[100 100 980 540]);
% The 1D Simpson error is near roundoff. Floor only the plotted values.
semilogy(d,max(errT,eps),'-o','LineWidth',2,'Color',[.12 .26 .45]);
hold on
semilogy(d,max(errS,eps),'-s','LineWidth',2,'Color',[.85 .32 .09]);
semilogy(d,max(errMC,eps),'-d','LineWidth',2,'Color',[0 .47 .37]);
semilogy(d,theory,'kx','MarkerSize',10,'LineWidth',1.6);
grid on
xticks(d);
xlabel('Dimension');
ylabel('RMSE (log scale)');
title({sprintf('%s vs. full-grid quadrature',label), ...
    sprintf('%d evaluations per estimate, %d trials. Plot floor = machine epsilon.',cfg.N,cfg.trials)});
legend('Trapezoidal','Simpson',label,'Exact Monte Carlo RMSE','Location','southeast');
print(fig,[prefix '_comparison.png'],'-dpng','-r200');
end
