# Mathematical methods

For each time step, speed is $S_k=\sqrt{U_k^2+V_k^2}$. Later experiments vectorize speed and both velocity components into $x_k\in\mathbb R^{54\,720}$; earlier versions weight velocity components by $1/\sqrt{2}$.

For adjacent snapshot matrices, exact DMD uses

$$
\begin{aligned}
X_-&\approx U_r\Sigma_rV_r^*,\\
\widetilde A&=U_r^*X_+V_r\Sigma_r^{-1},\\
\widetilde A W&=W\Lambda,\\
\Phi&=X_+V_r\Sigma_r^{-1}W.
\end{aligned}
$$

The shared solver can normalize columns before fitting. Continuous exponents are $\omega_j=\log(\lambda_j)/\Delta t$, and modal evolution is $\widehat x(t)=\sum_j b_j\phi_j e^{\omega_jt}$. The inspected solver uses `lsqminnorm` for amplitudes, ordinarily from the first snapshot. That solver is not bundled; these formulas document its historical conventions rather than a new algorithm.

Eigenvalues inside/on/outside the unit circle describe decay/oscillation/growth of the fitted discrete model; rank-indexed modes are not automatically matched physical branches. Component weighting, column normalization and amplitude conventions affect comparisons.

Threshold selection references Gavish and Donoho, [The Optimal Hard Threshold for Singular Values is 4/sqrt(3)](https://arxiv.org/abs/1305.5870). Its statistical assumptions are not independently verified for this ocean simulation. Temporal continuation is autonomous after fitting, but its evaluation window also informed rank selection; it is not an independent forecasting score.
