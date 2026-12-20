# MA332: Monte Carlo Integration and the Curse of Dimensionality

**Authors:** Tuan Anh Ngo and Daniel Le

MATLAB experiments comparing sample-mean Monte Carlo, hit-or-miss Monte Carlo,
and full-grid trapezoidal and Simpson quadrature as the dimension increases.

## Run the experiments

1. Clone or download this repository.
2. Set MATLAB's Current Folder to the repository folder. Keep all seven `.m` files together.
3. Run the following in the Command Window:

   ```matlab
   run_comparisons
   ```

No data files are required. To run an experiment individually, call
`sample_mean()`, `hit_or_miss()`, or `high_dimensions()`.

## Experiments

| File | Purpose |
| --- | --- |
| `run_comparisons.m` | Run all three experiments in sequence. |
| `sample_mean.m` | Compare sample-mean Monte Carlo with the grid rules. |
| `hit_or_miss.m` | Compare hit-or-miss Monte Carlo with the grid rules. |
| `high_dimensions.m` | Compare the two Monte Carlo methods through dimension 40. |
| `grid_rules.m` | Implement full-grid trapezoidal and Simpson quadrature. |
| `report_mc.m` | Compute error and growth statistics for the grid comparisons. |
| `settings_mc.m` | Configure the integrand, dimensions, evaluation budget, trials, and random seed. |

Each approximation uses 6,561 function evaluations by default. Each Monte Carlo
method uses 1,000 independent trials per dimension. Both methods share the same
input points in corresponding trials. The exact integral is 1.

## Output

MATLAB creates a `results/` folder beside the scripts containing CSV summaries
and individual estimates, PNG plots, and a LaTeX table for the high-dimensional
experiment. Running the scripts again replaces the corresponding outputs.
Generated results are excluded from Git.
