# Dynamic Mode Decomposition of Strait of Gibraltar Surface Currents

Historical collaborative research, **Summer 2021**, under **Dr. Marko Budišić’s guidance**. This candidate documents Nipuni de Silva’s independently conducted DMD computational experiments and original results. It is not a newly reproduced benchmark.

## Research objective and data

Study low-dimensional modal descriptions, reconstruction and autonomous temporal continuation of simulated surface currents near the Strait of Gibraltar. A colleague who led the broader ocean-dynamics investigation supplied the dataset. Nipuni did not own that broader project, acquire the data or perform its original preprocessing.

The supplied historical schema is U_S and V_S of size 190×96×144, geographic grids lat/lon of size190×96, hourly spacing and six days of snapshots. U_S/V_S are eastward/northward velocities; speed is sqrt(U_S²+V_S²). The actual dataset is **excluded** pending redistribution permission. This is surface-current modeling; sea-surface height, tidal forcing, simulator equations and calendar dates are not established by these artifacts.

## Contributions

Nipuni led snapshot construction; SVD/DMD computational implementation; eigenvalue/mode analysis; reconstruction and continuation experiments; numerical evaluation; scientific visualization; and report/presentation preparation. She worked independently on these experiments with team suggestions and feedback. Research design and mathematical formulation were shared. Do not infer authorship of the shared dmd.m helper or dataset generation from this responsibility statement.

## Candidate organization

- [src/historical](src/historical/README.md): four byte-preserved experiment scripts, versions4–7.
- [docs/METHODS.md](docs/METHODS.md): snapshot, SVD and exact-DMD formulation.
- [docs/HISTORICAL_RESULTS.md](docs/HISTORICAL_RESULTS.md): versioned original results and limitations.
- [data/README.md](data/README.md): missing/withheld input schema and provenance.
- [environments/MATLAB.md](environments/MATLAB.md): dependencies, paths and future execution order.
- [docs/ATTRIBUTION.md](docs/ATTRIBUTION.md), [docs/REDISTRIBUTION.md](docs/REDISTRIBUTION.md): contributions and release gates.
- [docs/RELEASE_CANDIDATE.md](docs/RELEASE_CANDIDATE.md): exact proposed public inventory.

All639 original files remain at their original paths, ignored rather than moved or deleted. Four selected original figures are cleared for public display by Nipuni and included under results/figures/. The shared dmd.m helper is explicitly NOT cleared and remains excluded, along with the dataset and full personal slide deck. The deck was an informal research update, not an official report/publication.

## Methods and historical findings

A stacked speed/velocity state gives54,720features and144snapshots. Exact DMD uses an economical SVD, a reduced linear map, its eigenvalues/modes, minimum-norm amplitudes and exponential modal evolution. Rank selection compares a singular-value threshold with reconstruction/continuation errors. Early versions use different component weights and time conventions.

Later experiments fit the first130snapshots and autonomously advance into the remaining14 without a later measured-state reset. The displayed continuation window also influences rank selection, so this is **not independent out-of-sample forecast validation**. Historical ranks58 and65 belong to different configurations; do not combine them or claim a reproduced optimum. See version-specific notes before interpreting any curve.

## Inspection and execution

Inspect historical scripts without running them. They retain Windows/relative paths and can write figures or perform repeated SVD/DMD fits. The input dataset, shared dmd.m and some experimental helper paths are unavailable in this public candidate. [Execution notes](environments/MATLAB.md) document the prerequisites; no portable one-command reproduction is claimed. No package installation, simulation, model fitting or corrected result occurred during preparation.

## Status and rights

Authorized historical release. Dataset provenance/redistribution and shared-helper permission remain unresolved; figure-display clearance is confirmed. No blanket license is asserted. Gavish–Donoho’s threshold helper is third-party GPLv3-or-later code and is not bundled. [Rights ledger](docs/REDISTRIBUTION.md) distinguishes own experiments from external material. The corresponding portfolio case study documents these same historical limitations.

**Acknowledgment:** Sathsara Dias led the broader ocean-dynamics project and supplied the dataset. See [research attribution](docs/ATTRIBUTION.md). The dataset and shared solver are excluded; availability and execution limitations are documented in [data/README.md](data/README.md) and [environments/MATLAB.md](environments/MATLAB.md).
