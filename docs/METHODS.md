# Mathematical methods

For snapshot x_k, define speed S=sqrt(U_S²+V_S²). Later experiments vectorize [S;V_S;U_S] into x_k in R^54720; earlier experiments weight velocity components by1/sqrt(2).

X_-=[x_0,...,x_(m-2)], X_+=[x_1,...,x_(m-1)]. The shared helper can normalize columns before fitting. With X_-≈U_rΣ_rV_r*, exact DMD forms A_tilde=U_r*X_+V_rΣ_r^(-1), solves A_tilde W=WΛ, and constructs Φ=X_+V_rΣ_r^(-1)W. Continuous exponents are ω_j=log(λ_j)/Δt. Amplitudes use lsqminnorm at the first snapshot by default; x_hat(t)=Φ diag(b)exp(ωt).

These formulas summarize the inspected shared solver, not a new algorithm or proof. Preserve its normalization/amplitude conventions when comparing historical experiments. Eigenvalues inside/on/outside the unit circle describe decay/oscillation/growth for that fitted discrete model; rank-indexed modes are not automatically matched physical branches.

Threshold selection references Gavish and Donoho, The Optimal Hard Threshold for Singular Values is4/sqrt(3): https://arxiv.org/abs/1305.5870. Its noise assumptions are not independently verified for this ocean simulation. Temporal continuation is autonomous after fitting/initial amplitude selection, but rank selection uses the same continuation window; no independent forecast-validation claim.
