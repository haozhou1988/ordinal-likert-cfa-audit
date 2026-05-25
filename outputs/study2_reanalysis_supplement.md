# Supplement B. Study 2 Public-Data Reanalysis Procedures and Model-Level Coding

## Purpose

Study 2 was designed as a consequence demonstration. Its purpose was to test whether the certification uncertainty documented in Study 1 could matter in real public item-level data when the same substantive measurement structure was evaluated under plausible continuous and ordered-indicator specifications. Estimating field-wide prevalence would require a separate sampling design.

This supplement documents the public-data inclusion rule, case inventory, model-reconstruction logic, fit-judgment rules, and model-level coding used for Study 2.

## Case Inclusion Rule

A public-data case was eligible for Study 2 when all of the following conditions were met:

1. The study was education-related or education-relevant psychological measurement.
2. The study used Likert-type item responses and reported CFA or closely related SEM measurement-model fit.
3. Public item-level data were available from an open repository or publisher-linked data source.
4. The public files contained enough information to reconstruct at least one reported measurement structure.
5. The reconstructed model could be estimated under both a continuous-indicator specification and an ordered-indicator WLSMV specification.

When an article or public package contained more than one eligible measurement model, each reconstructable measurement model was treated as a separate model-level check. This produced 16 model-level CFA checks from nine public-data cases.

## Case Inventory

| Case | Study context | Response-category band | Public source | Model checks | Main reanalysis pattern | Reconstruction note |
|---|---|---:|---|---:|---|---|
| C0004 | EFL teacher beliefs, PCK, and material use | 5 | Mendeley Data | 3 | Conventional-cutoff sensitive | One article contributed three separate submodel datasets. |
| P0001 | Students' concept of disability | 5 | OSF | 1 | Stable conventional pass | Public syntax and data allowed a direct four-factor reconstruction. |
| P0002 | Academic Progress Goals Scale | <=4 | OSF | 1 | Stable conventional pass | Article text described a five-point scale, but the appendix and public data showed three AGPS categories. |
| P0003 | English teachers' gamification satisfaction/perception | 5 | OSF | 1 | Conventional-cutoff sensitive | Public CSV reconstruction followed the source cleaning logic; ordered WLSMV produced a near-zero covariance warning. |
| P0004 | Student teachers' beliefs regarding religion in schools | 5 | OSF | 4 | Strict-cutoff sensitive | Several submodels were stable under conventional cutoffs but sensitive under stricter cutoffs and scaled/unscaled WLSMV summaries. |
| P0005 | Children's perceptions of teacher feedback | <=4 | OSF | 2 | Strict-cutoff sensitive | CFA models were reconstructed from the public validation data split. |
| P0006 | French Teacher Emotion Scale | mixed 5 and <=4 | OSF | 2 | Conventional- and strict-cutoff sensitive | Ordered-WLSMV warnings were diagnosed; the source article's first sample changed under the conventional rule and its second sample changed under the stricter rule. |
| P0008 | CEMOR self-regulated learning questionnaire | 5 | OSF | 1 | Conventional-cutoff sensitive | SPSS item groupings were verified; Mplus syntax/output were unavailable. |
| P0010 | Executive functions scale for university students | 5 | Mendeley Data / Frontiers in Psychology | 1 | Strict-cutoff sensitive | The case was retained as education-relevant because the construct was studied in university students; EF19 in the public data fell outside the published 31-item CFA. |

## Reanalysis Procedure

For each eligible model, the substantive factor structure was held constant across specifications whenever the public files allowed. Item sets, factor assignments, correlated residuals, and sample restrictions were reconstructed from the article, appendices, public syntax, public output, or repository documentation.

Each model was then estimated in two broad ways. First, Likert indicators were analyzed as continuous indicators using ML or MLR, depending on the closest reconstructable approximation to the original article and available syntax. Second, the same item set and factor structure were re-estimated as ordered categorical indicators using WLSMV in `lavaan`. When WLSMV returned both scaled and unscaled fit statistics, both versions were retained for coding because applied reports often leave the statistic version unclear.

This design isolates the fit-certification question. The comparison treats continuous and ordered-indicator specifications as plausible analysis paths and asks whether the same measurement structure receives the same acceptable-fit judgment when analysis and reporting choices change.

## Fit-Judgment Rules

Study 2 used two primary CFI/RMSEA rules and two secondary all-four-index sensitivity rules.

| Rule | Indices required to pass | Purpose |
|---|---|---|
| Primary conventional rule | CFI >= .90 and RMSEA <= .08 | Mirrors the most common fixed-cutoff logic visible in Study 1 and in applied CFA/SEM reporting practice. |
| Primary stricter rule | CFI >= .95 and RMSEA <= .06 | Represents the more stringent Hu-Bentler style heuristic and functions as a sensitivity condition. |
| Secondary conventional all-four rule | CFI >= .90, TLI >= .90, RMSEA <= .08, and SRMR <= .08 | Tests whether a two-index CFI/RMSEA conclusion remains stable when TLI and SRMR are also required. |
| Secondary stricter all-four rule | CFI >= .95, TLI >= .95, RMSEA <= .06, and SRMR <= .08 | Tests whether stricter multi-index interpretation changes the acceptable-fit judgment. |

The cutoff values were used as transparent heuristics for evaluating fit-judgment stability across cases. Their role was to probe stability across plausible reporting rules, with model adequacy left to the full fit pattern and reconstruction notes.

## Decision-Sensitive Coding

Each model-level check was coded for four kinds of sensitivity:

| Coding domain | Definition |
|---|---|
| Estimator-treatment sensitivity under the conventional rule | The model passed the primary conventional CFI/RMSEA rule under one treatment of the Likert indicators and failed under the other. |
| Cutoff-strictness sensitivity | The model was stable under the primary conventional rule but changed under the primary stricter rule. |
| Scaled/unscaled WLSMV sensitivity under the conventional rule | The ordered-indicator WLSMV conclusion under the primary conventional CFI/RMSEA rule differed depending on whether scaled or unscaled WLSMV fit statistics were used. |
| Multi-index sensitivity | The fit judgment differed when CFI/RMSEA was replaced by the all-four CFI, TLI, RMSEA, and SRMR rule. |

Two additional flags were used to describe borderline cases. The conservative mixed or near-miss flag was assigned when at least one primary fit variant had mixed pass/fail signals or a failing index within .01 of the conventional cutoff. The broader borderline or mixed flag also counted thin passes where a passing index was within .01 of the cutoff. The .01 band makes the coding reproducible as a transparency rule, with fit standards left unchanged.

## Model-Level Summary

| Case and model | Conventional CFI/RMSEA pattern | Stricter CFI/RMSEA pattern | Conventional scaled/unscaled WLSMV sensitivity | Reconstruction caution |
|---|---|---|---|---|
| C0004_MU | Acceptable under continuous ML, not acceptable under ordered WLSMV | Not acceptable under either treatment | No scaled/unscaled comparison available | Three separate submodel datasets from one article. |
| C0004_PB | Acceptable under continuous ML, not acceptable under ordered WLSMV | Not acceptable under either treatment | No scaled/unscaled comparison available | Three separate submodel datasets from one article. |
| C0004_PCK | Stable conventional pass | Not acceptable under stricter rule | No scaled/unscaled comparison available | Three separate submodel datasets from one article. |
| P0001_concept_of_disability | Stable conventional pass | Stable stricter pass | No | Direct reconstruction from public data and syntax. |
| P0002_academic_progress_goals | Stable conventional pass | Stable stricter pass | No | Public appendix/data showed three observed response categories. |
| P0003_gamification | Not acceptable under continuous MLR, acceptable under ordered WLSMV | Not acceptable under stricter rule | No | Public CSV reconstruction; ordered-WLSMV covariance warning. |
| P0004_context | Stable conventional pass using unscaled WLSMV, but scaled WLSMV did not pass conventional RMSEA | Strict pass only under unscaled ordered WLSMV | Yes | Scaled and unscaled WLSMV RMSEA differed. |
| P0004_crs | Stable conventional pass using unscaled WLSMV, but scaled WLSMV did not pass conventional RMSEA | Strict pass only under unscaled ordered WLSMV | Yes | Scaled and unscaled WLSMV RMSEA differed. |
| P0004_icr | Stable conventional pass | Stable stricter pass | No | Scaled and unscaled WLSMV fit retained. |
| P0004_indiv | Stable conventional pass | Stable stricter pass | No | Scaled and unscaled WLSMV fit retained. |
| P0005_tfs_5factor | Stable conventional pass | Strict pass under ordered WLSMV but not continuous MLR | No | CFA split sample from public validation data. |
| P0005_tfs_8factor | Stable conventional pass | Strict pass under unscaled ordered WLSMV but not continuous MLR or scaled WLSMV | No | CFA split sample from public validation data. |
| P0006_tes_fr_study1 | Not acceptable under continuous MLR, acceptable under unscaled ordered WLSMV, not acceptable under scaled ordered WLSMV | Not acceptable under stricter rule | Yes | Ordered-WLSMV warning diagnosed. |
| P0006_tes_fr_study2 | Stable conventional pass | Strict pass under unscaled ordered WLSMV but not continuous MLR or scaled WLSMV | No | Ordered-WLSMV warning diagnosed. |
| P0008_cemor | Not acceptable under continuous MLR, acceptable under unscaled ordered WLSMV, not acceptable under scaled ordered WLSMV | Not acceptable under stricter rule | Yes | Mplus syntax/output unavailable. |
| P0010_executive_functions | Stable conventional pass | Strict pass under ordered WLSMV but not continuous MLR | No | Education-relevant psychology case with university-student data. |

## Aggregate Pattern Counts

| Pattern | Model-level checks |
|---|---:|
| Stable conventional pass across continuous and ordered treatments | 5 |
| Conventional rule improved under ordered-indicator treatment | 3 |
| Conventional rule worsened under ordered-indicator treatment | 2 |
| Stable under the conventional rule but changed under the stricter rule | 6 |
| Sensitive to scaled versus unscaled WLSMV fit statistics under the conventional rule | 4 |
| Different judgments under CFI/RMSEA versus all-four-index summaries | 5 |
| Conservative mixed or near-miss pattern | 8 |
| Broader borderline or mixed pattern | 11 |
| RMSEA confidence interval crossed .080 | 6 |

## Reproducibility Files

The project archive contains the case-level and model-level summaries used to generate the Study 2 results:

- `outputs/reanalysis_case_pattern_summary.csv`
- `outputs/reanalysis_model_pattern_table.csv`
- Case-level fit files, including `outputs/C0004_reanalysis_fit.csv`, `outputs/P0001_reanalysis_fit.csv`, `outputs/P0002_reanalysis_fit.csv`, `outputs/P0003_reanalysis_fit.csv`, `outputs/P0004_reanalysis_fit.csv`, `outputs/P0005_reanalysis_fit.csv`, `outputs/P0006_reanalysis_fit.csv`, `outputs/P0008_reanalysis_fit.csv`, and `outputs/P0010_reanalysis_fit.csv`

These files should be retained with the manuscript materials so that readers can trace the Study 2 narrative back to case-level and model-level decisions.
