# P0004 Public Reanalysis Candidate

OSF node: https://osf.io/beuvt/

Article/project title: Measuring Student Teachers' Beliefs Regarding Religion in Schools: Piloting and Preliminary Validation of Two Newly Developed Scales.

Article DOI: https://doi.org/10.1080/01416200.2021.2007047

Public files downloaded:

- `osfstorage/scale_validation_data.csv`
- `osfstorage/scale_validation_script.R`

Duplicate data formats, generated output, and PDF metadata files are not retained in the anonymous repository.

Reanalysis script:

- `analysis/reanalyse_P0004.R`

Output:

- `outputs/P0004_reanalysis_fit.csv`

Notes:

- The public R script estimates CFA models with continuous MLR and FIML.
- Item values are five-category Likert responses, with `999` used as a missing-value code in several variables.
- The reanalysis recodes `999` to missing and compares continuous ML/FIML, continuous MLR/FIML, and ordered WLSMV/pairwise models.
