# P0003 Reanalysis Candidate

## Article

English teachers' gamification satisfaction and perception scale (ETGSPS): development and validation.

Education and Information Technologies, 2024.

DOI: `10.1007/s10639-024-13001-6`

## Public Data Source

OSF project: `https://osf.io/6b4hc/`

Downloaded local files:

- `sample_2.csv`
- `scale_validation_manuscript.Rmd`

Only the sample 2 rows and fields needed to reconstruct the CFA analysis are retained in the anonymous repository.

## Why This Case Matters

This is a strong public-data case because it provides:

- item-level raw response data in CSV files;
- a teacher-education/English-teaching scale validation context;
- original R/lavaan analysis code;
- an original robust continuous MLR CFA model.

## First Reanalysis

Local script: `analysis/reanalyse_P0003.R`

Output: `outputs/P0003_reanalysis_fit.csv`

Summary:

- Current reconstruction uses the sample 2 ETGSPS data, the four-factor 29-item CFA model from the public Rmd, and the source Rmd's sample 2 cleaning rules.
- The cleaned CFA sample is `N = 333`; see `outputs/P0003_cleaning_verification.md`.
- Continuous MLR does not meet the conventional `.90/.08` rule because CFI is below `.90`, although RMSEA is below `.08`.
- Ordered WLSMV meets the conventional `.90/.08` rule using both unscaled and scaled CFI/RMSEA.

Interpretive caution:

The original private `.Rds` object is not included in the public package, so the script reconstructs the cleaned data from the public long-format CSV plus the source Rmd rules. The ordered-WLSMV model also emits a lavaan vcov warning, but diagnostics indicate a near-zero eigenvalue issue rather than nonconvergence or missing standard errors.
