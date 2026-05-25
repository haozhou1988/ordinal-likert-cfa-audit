# Study 1b Validity-Language Coding Protocol

Date: 2026-05-25

## Purpose

Study 1b examines whether the language used to describe validity evidence is calibrated to the visibility of the fit-certification process. The target is not author intent. The target is the published relation between:

1. response-format, estimator, and cutoff visibility;
2. fit-judgment language; and
3. validity-claim language.

## Corpus

The screen was applied to the 107 core Study 1 records with usable full text and reportable covariance-based CFA/SEM model-fit information.

## Automated Screen

The automated screen used transparent regular-expression rules documented below. The public repository retains the resulting audit table in `outputs/study1b_validity_language_audit.csv`; source full texts are not redistributed.

### Certification-Process Visibility

Records were assigned visibility flags based on the Study 1 coding ledger:

| Flag | Meaning |
|---|---|
| `response_category_mixed_or_unclear` | The response-category count or stratum could not be clearly reconstructed. |
| `estimator_not_reported` | The final working coding did not identify a reported estimator. |
| `alignment_unclear` | The response-format, estimator, and cutoff alignment could not be classified. |
| `continuous_treatment_not_justified_for_likert` | A `continuous_fixed` record used five-category, four-or-fewer-category, or unclear Likert indicators without a clear continuous-treatment justification. |
| `ordinal_cutoff_rationale_missing` | An ordinal-aware or mixed-estimator record did not give a clear ordinal- or estimator-specific cutoff rationale. |
| `public_data_not_available` | The article did not report public item-level data availability. |

The visibility level was coded as:

| Level | Rule |
|---|---|
| `high` | No core reporting-process flags, excluding data availability. |
| `partial` | One or two core reporting-process flags. |
| `low` | Three or more core reporting-process flags. |

Public data availability was retained as a separate probeability flag but was not counted in the core visibility score.

### Fit-Verdict Language

The screen identified sentences containing fit-related terms such as `fit`, `CFI`, `TLI`, `RMSEA`, or `SRMR`. Sentences were classified as:

| Category | Rule |
|---|---|
| `strong_positive_fit_language` | Fit language included terms such as good, excellent, satisfactory, or met criteria. |
| `positive_fit_language` | Fit language included acceptable, adequate, reasonable, or similar wording. |
| `mixed_or_cautious_fit_language` | Fit language included mixed, marginal, borderline, poor, inadequate, or did not meet. |
| `fit_indices_reported_without_judgment_language` | Fit indices were reported without a detected evaluative judgment. |

### Validity-Claim Language

The screen searched for candidate target-study sentences that referred to the current study, findings, scale, instrument, measure, questionnaire, model, factor structure, structural validity, construct validity, or psychometric evidence. Background sentences, research aims, and prior-study claims were filtered where possible.

Claim strength was coded as:

| Category | Rule |
|---|---|
| `strong` | The sentence used language such as validated, demonstrated validity, confirmed factor structure, valid and reliable, psychometrically sound, or supported validity/use. |
| `strong_but_cautioned` | Strong claim language appeared with cautionary terms such as preliminary, promising, or despite limitations. |
| `moderate` | The sentence described evidence for validity, structural validity, internal structure, or measurement-model support without stronger certification verbs. |
| `general_validity_language` | Validity language appeared but did not meet strong or moderate criteria. |
| `none_detected` | No target-study validity claim was detected. |

Claim scope was coded as:

| Category | Rule |
|---|---|
| `internal_structure_or_construct` | The claim concerned structural validity, internal structure, factor structure, construct validity, CFA, or measurement models. |
| `global_scale_validity` | The claim stated that the scale/instrument was valid, reliable and valid, psychometrically sound, or validated without limiting the claim to one evidence source. |
| `other_validity_evidence` | The claim concerned concurrent, convergent, discriminant, criterion, predictive, or content validity. |
| `general_validity_language` | The claim used general validity language without a clear scope. |
| `none_detected` | No target-study claim was detected. |

## Strict Calibration Flag

The strict flag used in manuscript reporting required all three conditions:

1. strong relevant validity claim;
2. positive or strong positive fit-judgment language; and
3. partial or low certification-process visibility.

This screen flagged 31 records.

## Manual Review

Manual review was conducted for the 31 strict flags and recorded in `outputs/study1b_manual_review_decisions.csv`.

Manual categories were:

| Manual category | Rule |
|---|---|
| `confirmed_strong_target_study_claim` | The sentence or nearby article text made an unqualified current-study internal-structure or global scale-validity claim. |
| `confirmed_qualified_or_moderate_target_study_claim` | The claim was relevant but softened by terms such as preliminary, promising, possible, workable, or explicit limitations. |
| `mixed_or_counter_claim_not_validity_inflation` | The article used fit evidence to support one structural interpretation while rejecting another, so it did not represent inflated certainty. |
| `false_positive_not_target_study_validity_claim` | The flagged sentence referred to prior work, a research aim, a background rationale, or a non-target validity source. |

## Manuscript Interpretation

Study 1b should be described as exploratory and conservative. The automated screen identifies candidate calibration issues; the manual review provides the manuscript-facing counts. The strongest defensible count is:

- 31 strict automated flags;
- 24 manual-confirmed unqualified strong target-study claims;
- 5 additional relevant but qualified or moderate target-study claims;
- 1 mixed/counter-claim;
- 1 false positive.

The manuscript should not describe this as a validated NLP classifier or as evidence of author intent. It should describe it as evidence that a meaningful subset of published reports used strong validity language even when the fit-certification process was only partly visible.
