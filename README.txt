MA332 | Monte Carlo Integration and the Curse of Dimensionality
Tuan Anh Ngo and Daniel Le

Extract the ZIP, set MATLAB's Current Folder to the extracted folder,
and enter run_comparisons in the Command Window. Keep all seven .m
files together. No data files are required.

run_comparisons.m runs the following experiments in sequence.
1. sample_mean.m compares sample-mean Monte Carlo with the grid rules.
2. hit_or_miss.m compares hit-or-miss Monte Carlo with the grid rules.
3. high_dimensions.m compares the two Monte Carlo methods through d = 40.

grid_rules.m implements full-grid trapezoidal and Simpson quadrature.
report_mc.m computes error and growth statistics for experiments 1 and 2.
settings_mc.m specifies the integrand, dimensions, budget and random seed.

Each approximation uses 6,561 function evaluations. Each Monte Carlo
method uses 1,000 independent trials per dimension. Both methods share
the same input points in corresponding trials. The exact integral is 1.

MATLAB creates a results folder beside the scripts. It contains CSV
summaries and individual estimates, PNG plots and a LaTeX table for
experiment 3. Running the scripts again replaces the corresponding outputs.
