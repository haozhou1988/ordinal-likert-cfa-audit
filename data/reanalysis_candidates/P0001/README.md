# P0001 Reanalysis Candidate

## Article

Social, individual, or both? Measuring students' concept of disability.

Frontiers in Education, 2022.

DOI: `10.3389/feduc.2021.701987`

## Public Data Source

OSF project: `https://osf.io/dm4cs/`

Data component: `https://osf.io/ge42b/`

Analysis component: `https://osf.io/nh8gx/`

Downloaded local files:

- `d.csv`

Duplicate data formats and source files containing machine-specific paths or contact information are not retained in the anonymous repository.

## Why This Case Matters

This is a strong public-data case for the five-category boundary stratum:

- education/teacher-education sample;
- scale development and CFA validation;
- item-level data are openly downloadable;
- original R/lavaan syntax is available;
- final CFA model uses 15 five-category items.

## First Reanalysis

Local script: `analysis/reanalyse_P0001.R`

Output: `outputs/P0001_reanalysis_fit.csv`

Summary:

- Continuous ML meets `.90/.08` and `.95/.06` rules.
- Robust continuous MLR also meets `.90/.08` and `.95/.06` rules.
- Ordered WLSMV also meets `.90/.08` and `.95/.06` rules.

Interpretation:

P0001 is useful as a counterexample to C0004. It shows that five-category Likert data do not necessarily produce a changed model-fit conclusion under ordered-indicator reanalysis. This supports the project's conditional framing rather than a blanket claim that all five-point Likert CFA results are unstable.
