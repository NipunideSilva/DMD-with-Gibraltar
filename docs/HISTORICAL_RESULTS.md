# Historical results and limitations

The June–July 2021 updates report rank 58 from one hard-threshold analysis and rank 65 from one reconstruction-error criterion. Other variants report component ranks 58, 58, 57, 55 and subset SVD ranks 6, 6, 59. These are separate experiment records, not one optimum. No fresh run or digitized numerical error is supplied.

Versions 6/7 fit first 130 of 144 snapshots; last 14 are temporal continuation. Version 6 evaluates at 131:144; version 7 uses 0:143. Version 7 compares first/last/full windows and normalizes each error by the full matrix Frobenius norm. Its test-window-informed rank choice prevents an unbiased held-out forecast score; a test-subset SVD is a diagnostic reference, not a deployable predictor.

Preserve original rank curves, eigenvalue plots and map frames. Four selected original visuals have display clearance; the complete original deck/large animations remain local. Differences in component weights, absolute/signed reconstruction, singular-value versus squared-energy criteria, off-by-one/rank-minus-one conventions and missing helpers remain documented. No physical conservation, uncertainty calibration, long-horizon accuracy, speedup or newly reproduced result is claimed.
