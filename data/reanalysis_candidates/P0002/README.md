# P0002 Reanalysis Candidate

## Article / Project

Cultural adaptation and psychometric validation of the academic progress goals scale for Peruvian university students.

Frontiers in Education, 2025, volume 10, article 1661179.

DOI: `10.3389/feduc.2025.1661179`

The article's data availability statement links the public OSF project and provides the anonymized dataset.

## Public Data Source

OSF project: `https://osf.io/p9f37/`

Downloaded local files:

- `df_final.csv`
- source verification note: `outputs/P0002_source_verification.md`

The spreadsheet source was converted to CSV for reproducible analysis and is not retained as a duplicate file.

## Why This Case Matters

This is a strong public-data lead for the lower-category stratum:

- higher-education sample;
- scale-validation project;
- item-level data are publicly downloadable;
- AGPS item responses use three categories in the downloaded dataset.

## First Reanalysis

Local script: `analysis/reanalyse_P0002.R`

Output: `outputs/P0002_reanalysis_fit.csv`

Summary:

- Verified final model: five AGPS items in a one-factor CFA.
- The article reports that `AGPS5` and `AGPS2` were eliminated, leaving `AGPS1`, `AGPS3`, `AGPS4`, `AGPS6`, and `AGPS7`.
- Continuous ML meets `.90/.08` and `.95/.06` rules.
- Robust continuous MLR meets `.90/.08` and `.95/.06` rules.
- Ordered WLSMV meets `.90/.08` and `.95/.06` rules.

Interpretive caution:

The retained item set and article metadata are verified. The remaining caveat is a response-format inconsistency: the article method text describes a 5-point Likert AGPS, but the appendix and public data show three AGPS response categories (`1`-`3`). The reanalysis therefore treats P0002 as a `<=4` category case based on the appendix and observed item data.
