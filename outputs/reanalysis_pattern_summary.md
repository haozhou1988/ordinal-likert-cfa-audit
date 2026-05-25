# Public-Data Reanalysis Pattern Summary

Date: 2026-05-23

Decision rules used for this summary:

- Conventional rule: `CFI >= .90` and `RMSEA <= .08`.
- Strict rule: `CFI >= .95` and `RMSEA <= .06`.
- For WLSMV models, unscaled and scaled fit conclusions are both retained when available.
- Case-level labels summarize the model-level pattern; case-specific cautions identify remaining source, cleaning, or warning limitations.

## Pattern Counts

| Pattern | Model count |
|---|---:|
| `conventional_improves_under_ordered` | 3 |
| `conventional_worsens_under_ordered` | 2 |
| `stable_conventional_pass` | 5 |
| `strict_cutoff_changes_only` | 6 |

## Case-Level Summary

| Case | Category | Models | Pattern | Conventional changes | Strict-only changes | Scaled/unscaled sensitive | Caution |
|---|---:|---:|---|---:|---:|---:|---|
| C0004 | five | 3 | `conventional_cutoff_sensitive` | 2 | 0 | 0 | three separate submodel datasets from one article |
| P0001 | five | 1 | `stable_pass` | 0 | 0 | 0 |  |
| P0002 | le4 | 1 | `stable_pass` | 0 | 0 | 0 | article text says 5-point; appendix/data show 3 AGPS categories |
| P0003 | five | 1 | `conventional_cutoff_sensitive` | 1 | 0 | 0 | public CSV reconstruction; ordered-WLSMV vcov near-zero warning |
| P0004 | five | 4 | `strict_cutoff_sensitive` | 0 | 2 | 2 | WLSMV scaled/unscaled RMSEA differs in some submodels |
| P0005 | le4 | 2 | `strict_cutoff_sensitive` | 0 | 2 | 0 | CFA split sample from public validation dataset |
| P0006 | mixed_5_and_le4 | 2 | `conventional_cutoff_sensitive` | 1 | 1 | 1 | Study 2 ordered-WLSMV vcov near-zero warning diagnosed |
| P0008 | five | 1 | `conventional_cutoff_sensitive` | 1 | 0 | 1 | SPSS item groupings verified; Mplus syntax/output not public |
| P0010 | five | 1 | `strict_cutoff_sensitive` | 0 | 1 | 0 | psychology journal but education-relevant university-student construct; EF19 in public data not used in the published 31-item CFA |

## Model-Level Summary

| Case | Model | Ordered fit basis | Continuous .90/.08 | Ordered .90/.08 | Ordered scaled .90/.08 | Continuous .95/.06 | Ordered .95/.06 | Pattern |
|---|---|---|---|---|---|---|---|---|
| C0004 | C0004_MU | scaled_exported_as_primary | yes | no | NA | no | no | `conventional_worsens_under_ordered` |
| C0004 | C0004_PB | scaled_exported_as_primary | yes | no | NA | no | no | `conventional_worsens_under_ordered` |
| C0004 | C0004_PCK | scaled_exported_as_primary | yes | yes | NA | no | no | `stable_conventional_pass` |
| P0001 | concept_of_disability_4factor_15item | unscaled_primary_with_scaled_retained | yes | yes | yes | yes | yes | `stable_conventional_pass` |
| P0002 | academic_progress_goals_1factor_5item | unscaled_primary_with_scaled_retained | yes | yes | yes | yes | yes | `stable_conventional_pass` |
| P0003 | etgsps_4factor_29item_sample2_cleaned | unscaled_primary_with_scaled_retained | no | yes | yes | no | no | `conventional_improves_under_ordered` |
| P0004 | context_1factor_4item | unscaled_primary_with_scaled_retained | yes | yes | no | no | yes | `strict_cutoff_changes_only` |
| P0004 | crs_1factor_8item_resid | unscaled_primary_with_scaled_retained | yes | yes | no | no | yes | `strict_cutoff_changes_only` |
| P0004 | icr_3factor_16item_resid | unscaled_primary_with_scaled_retained | yes | yes | yes | yes | yes | `stable_conventional_pass` |
| P0004 | indiv_1factor_4item_resid | unscaled_primary_with_scaled_retained | yes | yes | yes | yes | yes | `stable_conventional_pass` |
| P0005 | tfs_5factor_29item | unscaled_primary_with_scaled_retained | yes | yes | yes | no | yes | `strict_cutoff_changes_only` |
| P0005 | tfs_8factor_34item | unscaled_primary_with_scaled_retained | yes | yes | yes | no | yes | `strict_cutoff_changes_only` |
| P0006 | tes_fr_study1_3factor_12item_resid | unscaled_primary_with_scaled_retained | no | yes | no | no | no | `conventional_improves_under_ordered` |
| P0006 | tes_fr_study2_3factor_12item | unscaled_primary_with_scaled_retained | yes | yes | yes | no | yes | `strict_cutoff_changes_only` |
| P0008 | cemor_5factor_22item | unscaled_primary_with_scaled_retained | no | yes | no | no | no | `conventional_improves_under_ordered` |
| P0010 | uef1_7factor_31item | unscaled_primary_with_scaled_retained | yes | yes | yes | no | yes | `strict_cutoff_changes_only` |

## Reading Notes

- `C0004` is one article but three separate submodel datasets; count it as three model-level sensitivity checks, not three independent studies.
- `P0002` is a stable lower-category contrast case; its retained five-item AGPS model is verified, but the method text says 5-point while the appendix and public data show three response categories.
- `P0003` now applies the public Rmd's sample 2 cleaning rules; the remaining limitation is that the source `.Rds` object is not public, so the cleaned file is reconstructed from the public long-format CSV.
- `P0005` shows why low-category indicators do not automatically produce conventional conclusion reversals; its main movement is at the stricter `.95/.06` rule.
- `P0006` Study 2 retains a lavaan vcov warning, but diagnostics indicate a near-zero eigenvalue issue rather than nonconvergence or missing standard errors.
- `P0008` is a useful conclusion-change case, but its WLSMV scaled RMSEA does not support the same pass conclusion. This should be discussed as fit-statistic interpretation sensitivity, not as a simple ordered-estimator win.
