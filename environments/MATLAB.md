# MATLAB setup and usage

MATLAB is required; the precise 2021 version and toolbox set were not archived. The scripts call `svd`, `eig`, `lsqminnorm`, `normalize`, `pcolor`, `quiver` and figure/GIF functions. No tested environment lockfile or one-command reproduction is available.

Required external inputs are `Surface_Data.mat`, the shared `dmd.m`, and Gavish–Donoho's `optimal_SVHT_coef.m`. None is bundled. The threshold helper has GPLv3-or-later terms; obtain it from its source and comply with those terms rather than inferring a repository-wide license. Optional `svd_lapack` has a built-in SVD fallback. Versions 4/5 also refer to absent `dmd2` and `strseq` helpers.

For inspection, open `src/historical/Applying_DMD_Version7.m` in MATLAB without running it. For a future reproduction, first obtain the required inputs and resolve helper versions, replace legacy paths in a separate working copy, use a new output directory, and record MATLAB/toolbox versions, time indexing, component weights, normalization and rank criteria. Scripts contain repeated fits and write figures; do not run them as an environment check or overwrite historical outputs.

Execution, independent forecasting and a canonical run remain unverified. See [historical results](../docs/HISTORICAL_RESULTS.md).
