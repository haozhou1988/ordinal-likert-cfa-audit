# P0005 Public Reanalysis Candidate

OSF node: https://osf.io/rb8yg/

Project title: Children's Perceptions of Teacher Feedback: Portuguese Validation of a Scale.

Article DOI: https://doi.org/10.1080/21683603.2023.2243854

Journal/source: International Journal of School and Educational Psychology, 2023, 11(4), 334-343.

Public files downloaded:

- `osfstorage/BD_TFS_CFA.sav`
- `osfstorage/TFS_CFA.R`

EFA, invariance, and duplicate data files are not retained because the Study 2 reconstruction uses the CFA data and CFA syntax only.

Reanalysis script:

- `analysis/reanalyse_P0005.R`

Output:

- `outputs/P0005_reanalysis_fit.csv`

Notes:

- The public CFA script estimates five-factor and eight-factor models with continuous MLR.
- The CFA item data are three-category responses coded `0`, `1`, and `2`.
- The reanalysis uses model-specific complete cases so continuous and ordered estimators use the same rows within each model.
