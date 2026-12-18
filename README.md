# Dynamic Mode Decomposition of Strait of Gibraltar Surface Currents

**Collaborative research, Summer 2021.** Nipuni de Silva investigated low-dimensional modal representations, reconstruction and autonomous temporal continuation of simulated surface currents under **Marko Budišić's guidance**. **Sathsara Dias** led the broader ocean-dynamics project and supplied the simulation dataset.

## Research objective and methodology

The historical data comprise 144 hourly snapshots of eastward and northward surface-current velocity on a 190 × 96 grid. The experiments stack speed and velocity components into 54,720-dimensional states, apply singular value decomposition (SVD), and fit exact Dynamic Mode Decomposition (DMD). Eigenvalues, modes and modal amplitudes describe the fitted linear evolution. Earlier script versions use different component weights and time conventions.

![Historical simulated surface currents](results/figures/surface-currents.png)

Original surface-current visualization: speed and direction near the Strait of Gibraltar. This is a historical simulated-data output; no new simulation is represented.

## Contributions

Nipuni independently led snapshot construction, SVD/DMD implementation, spectral and mode analysis, reconstruction and continuation experiments, numerical evaluation, scientific visualization and research updates, with team feedback. Research design and mathematical formulation were shared. Data acquisition, original preprocessing, the broader project and ownership of shared solver code are not attributed to Nipuni. See [attribution](docs/ATTRIBUTION.md).

## Historical findings

The first 130 snapshots were used for fitting and the remaining 14 for autonomous temporal continuation, without a later observed-state reset. The continuation window also informed rank selection, so it is not an independent out-of-sample validation. Historical ranks 58 and 65 come from different configurations, not a single reproduced optimum. [Versioned findings](docs/HISTORICAL_RESULTS.md) retain normalization, time-index and missing-helper limitations.

## Repository guide

- [Four historical MATLAB scripts](src/historical/README.md), versions 4–7.
- [Mathematical methods](docs/METHODS.md) and [historical results](docs/HISTORICAL_RESULTS.md).
- [Data availability and schema](data/README.md).
- [MATLAB setup and usage](environments/MATLAB.md).
- [Artifact inventory](docs/ARTIFACTS.md) and [figure provenance](docs/figure-provenance.json).
- [Attribution](docs/ATTRIBUTION.md) and [material-specific rights](docs/REDISTRIBUTION.md).

## Data availability and usage

The original `Surface_Data.mat` dataset and shared `dmd.m` solver are not distributed because their redistribution rights remain unresolved. The third-party Gavish–Donoho threshold helper and complete research-update deck are also excluded. Consequently, this repository does not provide a self-contained execution or independently reproduced result.

MATLAB is required. The exact historical version and toolbox set are unknown. Inspect the scripts first; they contain legacy paths, write output and reference missing experimental helpers. The [execution notes](environments/MATLAB.md) list the required inputs and a separate-output workflow for a future reproduction. No physical-conservation, uncertainty, long-horizon accuracy or speedup guarantee is established.

## References and related case study

The thresholding method is due to Gavish and Donoho, [The Optimal Hard Threshold for Singular Values](https://arxiv.org/abs/1305.5870). It is an established method; its statistical assumptions have not been independently validated for this simulation.

[Website case study](https://nipunidesilva.github.io/projects/tidal-dynamics-forecasting/) presents the original figures, contributions and limitations. No project-wide license is added; the rights documentation distinguishes included work from excluded collaborator and third-party materials.
