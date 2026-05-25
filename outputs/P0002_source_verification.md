# P0002 Source Verification

Date: 2026-05-22

## Article Metadata

Verified article:

- José Ventura-León, Cristopher Lino-Cruz, Shirley Tocto-Muñoz, Goldie Gamboa-Melgar, and Jonathan Ruiz-Castro.
- "Cultural adaptation and psychometric validation of the academic progress goals scale for Peruvian university students."
- `Frontiers in Education`, volume 10, article 1661179, published 22 October 2025.
- DOI: `10.3389/feduc.2025.1661179`.

The article data availability statement links the public OSF project `https://osf.io/p9f37/`, matching the local P0002 data folder.

## Retained Item Set

The article reports that the item-refinement procedure first excluded `AGPS5` and then `AGPS2`, leaving five retained AGPS items:

- `AGPS1`
- `AGPS3`
- `AGPS4`
- `AGPS6`
- `AGPS7`

This retained item set matches `analysis/reanalyse_P0002.R`.

## Response Format Check

The article method text describes the AGPS as a 5-point Likert scale, but the article appendix presents the AGPS response options as:

- `1 = Fair progress`
- `2 = Good progress`
- `3 = Excellent progress`

The public OSF file `df_final.xlsx` and the local converted `df_final.csv` also contain only observed values `1`, `2`, and `3` for `AGPS1` through `AGPS7`. Therefore the reanalysis keeps P0002 in the `<=4` response-category stratum while noting the article's internal response-format inconsistency.

## Current Reanalysis Status

The one-factor five-item model was rerun with continuous ML, continuous MLR, and ordered WLSMV. All three treatments meet both the conventional `.90/.08` and strict `.95/.06` CFI/RMSEA rules, so P0002 remains a stable lower-category contrast case rather than a conclusion-change case.
