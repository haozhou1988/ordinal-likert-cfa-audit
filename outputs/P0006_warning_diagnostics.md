# P0006 Ordered-WLSMV Warning Diagnostics

Date: 2026-05-22

The public source script estimates the focal Study 1 and Study 2 CFA models with continuous MLR. The reanalysis refits the same focal structures with ordered WLSMV to test estimator/cutoff sensitivity.

## Ordered-WLSMV Diagnostics

| Model | N | Converged | Post-check | Minimum vcov eigenvalue | Eigenvalues < -1e-8 | Eigenvalues abs < 1e-8 | NA SEs |
|---|---:|---|---|---:|---:|---:|---:|
| tes_fr_study1_3factor_12item_resid | 334 | TRUE | TRUE | 4.158e-04 | 0 | 0 | 0 |
| tes_fr_study2_3factor_12item | 249 | TRUE | TRUE | 9.266e-17 | 0 | 2 | 0 |

Study 2 reproduces the lavaan vcov warning because two eigenvalues are effectively zero, but no ordered-WLSMV model has a vcov eigenvalue below `-1e-8`; both ordered fits converged, passed `post.check`, and returned standard errors. The warning should be reported as a numerical/near-singularity caveat rather than treated as a failed model.
