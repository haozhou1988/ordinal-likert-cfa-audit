# P0008 Public Reanalysis Candidate

OSF node: https://osf.io/s5rnm/

Article: Self-regulated learning: Validating a task-specific questionnaire for children in elementary school.

Article DOI: https://doi.org/10.1016/j.stueduc.2024.101339

Journal/source: Studies in Educational Evaluation, 2024, 81, 101339.

Public files downloaded:

- `osfstorage/211215 - CEMOR data.sav`
- `osfstorage/211215 - CEMOR syntax.sps`

The raw export duplicate is not retained because the reanalysis uses the labeled analysis dataset and source syntax.

Reanalysis script:

- `analysis/reanalyse_P0008.R`

Output:

- `outputs/P0008_reanalysis_fit.csv`
- `outputs/P0008_source_syntax_check.md`

Notes:

- The CEMOR questionnaire measures five dimensions: Planning, Monitoring, Cognition Control, Emotion/Motivation Control, and Reflecting.
- The SPSS syntax states that the factor structure was computed in Mplus, and provides the item groupings used for reliability and scale-score computation. The source syntax check confirms these item groups match the lavaan reconstruction.
- The reanalysis uses the 22 five-category Likert CEMOR items with complete data for all 547 cases.
- Continuous ML/MLR fails the conventional `.90/.08` rule because CFI is below `.90`; ordered WLSMV passes `.90/.08` using unscaled fit measures.
- Remaining caveat: the Mplus syntax/output are not public, so this is a source-verified item-grouping reconstruction rather than a direct reproduction of the original Mplus analysis.
