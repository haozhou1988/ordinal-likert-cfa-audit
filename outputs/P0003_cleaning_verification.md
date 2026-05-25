# P0003 Cleaning Verification

Date: 2026-05-22

Source checked: `data/reanalysis_candidates/P0003/scale_validation_manuscript.Rmd`, sample 2 filtering block.

The reanalysis now reconstructs the public long-format CSV into wide respondent-level data and applies the source Rmd's sample 2 filters before estimating the four-factor 29-item CFA.

## Cleaning Flow

| Step | Before | After | Removed |
|---|---:|---:|---:|
| weight consistency: -2 to +2 kg or missing difference | 573 | 567 |   6 |
| height consistency: -2 to +2 cm or missing difference | 567 | 562 |   5 |
| age and birth-year consistency: -2 to +2 years or missing age/year | 562 | 561 |   1 |
| questionnaire duration: >=480 sec, zero, missing duration, or missing finish timestamp | 561 | 421 | 140 |
| gamification use in English: >0 years | 421 | 372 |  49 |
| gamification frequency: >0 | 372 | 369 |   3 |
| country: source-code value equals 1 | 369 | 368 |   1 |
| education: source-code value >2 | 368 | 368 |   0 |
| teaching level: source-code value >2 | 368 | 363 |   5 |
| years teaching English: >0 or missing | 363 | 363 |   0 |
| ETGSPS page duration: >=120 sec across four page markers | 363 | 345 |  18 |
| complete ETGSPS item responses | 345 | 345 |   0 |
| straight-line response screen: fewer than 3 zero-SD scales | 345 | 339 |   6 |
| manual outlier code exclusions from source Rmd | 339 | 333 |   6 |

## Final CFA Sample

- Final cleaned sample used for CFA: `N = 333`.
- CFA item set matches the public Rmd's final sample 2 four-factor model: 7 Applicability, 9 Motivation, 7 LO performance, and 6 LO competence items.
- Remaining caveat: the original private `.Rds` object is not included in the public package, so the reconstruction is based on the public long-format CSV plus the source Rmd rules.

## Model Diagnostics

| Estimator | Converged | Post-check | Minimum vcov eigenvalue | Eigenvalues < -1e-8 | Eigenvalues abs < 1e-8 | NA SEs |
|---|---|---|---:|---:|---:|---:|
| continuous_mlr | TRUE | TRUE | 1.240e-04 | 0 | 0 | 0 |
| ordered_wlsmv | TRUE | TRUE | -1.943e-16 | 0 | 2 | 0 |

The ordered-WLSMV fit emits a lavaan vcov warning, but the smallest eigenvalue is near numerical zero rather than materially negative under the `-1e-8` rule used here; convergence, post-check, and standard-error availability are retained as reporting diagnostics.
