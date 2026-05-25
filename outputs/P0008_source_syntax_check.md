# P0008 Source Syntax Check

Date: 2026-05-22

Source checked: `data/reanalysis_candidates/P0008/osfstorage/211215 - CEMOR syntax.sps`.

## Item Groupings Verified

The public SPSS syntax provides the five retained CEMOR item groups used for reliability and mean-scale computation:

| Dimension | Items |
|---|---|
| Planning | `B35 B36 B37 B38` |
| Monitoring | `B39 B40 B41 B42` |
| Cognition control | `B44 B45 B48 B51 B52` |
| Emotion and motivation control | `B46 B49 B50 B53 B54` |
| Reflecting | `B55 B56 B57 B58` |

These groupings match `analysis/reanalyse_P0008.R`.

## Response Format Check

The retained `B35`-`B58` model items in `211215 - CEMOR data.sav` use observed integer response values `1` through `5`. No retained model item had system-missing values or the coded missing value `999` in the current public file, so the reanalysis uses `N = 547`.

## Remaining Caveat

The same SPSS syntax states that the factor structure was computed in Mplus, but the OSF package does not include the corresponding Mplus input or output. Therefore P0008 can be reported as a source-verified item-grouping reconstruction, not as a direct reproduction of the original Mplus analysis.
