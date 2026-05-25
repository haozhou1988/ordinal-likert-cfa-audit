# P0006 Public Reanalysis Candidate

OSF node: https://osf.io/q8gn2/

Project title: French Validation of Teacher Emotion Scale.

Article DOI: https://doi.org/10.1027/1015-5759/a000882

Journal/source: European Journal of Psychological Assessment, 2025.

Public files downloaded:

- `osfstorage/data/study1/demisample2_OSF.csv`
- `osfstorage/data/study2/data_TES_study2.csv`
- `osfstorage/data/script/script_TESFR.R`

Unused split-sample files and supplementary PDFs are not retained in the anonymous repository.

Reanalysis script:

- `analysis/reanalyse_P0006.R`

Output:

- `outputs/P0006_reanalysis_fit.csv`
- `outputs/P0006_warning_diagnostics.md`

Notes:

- The public R script estimates teacher-emotion CFA models with continuous MLR.
- Study 1 teacher-emotion items are mostly five-category responses.
- Study 2 teacher-emotion items are four-category responses.
- The Study 2 ordered-WLSMV model still triggers a lavaan vcov warning, but diagnostics show convergence, `post.check = TRUE`, no vcov eigenvalue below `-1e-8`, and no missing standard errors. Treat this as a transparent near-singularity caveat rather than a failed rerun.
