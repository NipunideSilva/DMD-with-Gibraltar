# Dependency and future execution notes

MATLAB is required for the historical scripts/live scripts and graphics. The exact2021 release/toolbox set and a tested modern environment are not recorded. Code uses svd, eig, lsqminnorm, normalize, pcolor/quiver and figure/GIF functions. No MATLAB execution or toolbox installation was performed during preparation.

External prerequisites: authorized Surface_Data.mat; the team’s dmd.m helper (not bundled); and Gavish–Donoho optimal_SVHT_coef.m (GPLv3-or-later upstream supplement, not bundled). Optional svd_lapack has a built-in SVD fallback. Versions4/5 also reference absent dmd2/strseq; do not promise those sections execute.

After permissions and a future execution are separately approved: use a new working copy/output directory; supply the authorized MAT input; explicitly add the approved DMD and threshold-helper directories to MATLAB’s path; review the original folder variable before running; start with version7 and preserve all new results separately. Versions4–6 are historical variants, not required steps to build one canonical model. Scripts are not safe to run unchanged from this organized path without resolving legacy input/output paths. Record MATLAB/ver/toolboxes, input hashes, timestep, weights, time origin, normalization and selected rank. Never overwrite original figures to make results agree.
