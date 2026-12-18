# Historical experiment scripts

Versions 4–7 are unchanged byte copies of Nipuni’s original computational experiments. They retain original paths, figures, comments and limitations; no algorithm was corrected. Run All is not a validated entry point.

| Version | Purpose                                                        | Known execution/scientific limits                                                              |
| ------- | -------------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| 4       | Component/rank thresholds and exploratory substituted-mode SVD | Absolute Windows path, missing dmd2, rank-minus-one and threshold aspect-ratio conventions.    |
| 5       | Rank sweeps, eigenvalues and reconstruction                    | Absolute path, missing strseq, absolute reconstruction, unsquared singular-value selection.    |
| 6       | First 90% fit / final 10% continuation                         | Time 131:144 differs from zero-based amplitude convention; evaluated window also selects rank. |
| 7       | Reconstruction/continuation versus SVD references              | Uses t=0:143; errors use full-matrix denominator; test-subset SVD is diagnostic.               |

The shared solver and external threshold helper are not included. See [MATLAB setup](../../environments/MATLAB.md).
