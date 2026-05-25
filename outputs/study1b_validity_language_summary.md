# Study 1b Validity-Language Audit Summary

This rule-based screen audits whether published CFA/SEM fit-certification processs are paired with cautious or strong validity language. It is a triage layer for human review, not a final NLP classifier.

Core Study 1 denominator screened: **107** records.

## Certification-Chain Visibility

| Visibility level | Count | Percent |
|---|---:|---:|
| `high` | 6 | 5.6% |
| `partial` | 100 | 93.5% |
| `low` | 1 | 0.9% |

## Visibility Flags

| Flag | Count | Percent |
|---|---:|---:|
| `public_data_not_available` | 89 | 83.2% |
| `continuous_treatment_not_justified_for_likert` | 54 | 50.5% |
| `ordinal_cutoff_rationale_missing` | 36 | 33.6% |
| `estimator_not_reported` | 34 | 31.8% |
| `response_category_mixed_or_unclear` | 26 | 24.3% |
| `alignment_unclear` | 2 | 1.9% |

## Validity-Claim Language

| Claim strength | Count | Percent |
|---|---:|---:|
| `strong` | 58 | 54.2% |
| `moderate` | 22 | 20.6% |
| `general_validity_language` | 18 | 16.8% |
| `none_detected` | 6 | 5.6% |
| `strong_but_cautioned` | 3 | 2.8% |

## Validity-Claim Scope

| Claim scope | Count | Percent |
|---|---:|---:|
| `internal_structure_or_construct` | 43 | 40.2% |
| `global_scale_validity` | 27 | 25.2% |
| `general_validity_language` | 19 | 17.8% |
| `other_validity_evidence` | 12 | 11.2% |
| `none_detected` | 6 | 5.6% |

## Fit-Verdict Language

| Fit language | Count | Percent |
|---|---:|---:|
| `strong_positive_fit_language` | 48 | 44.9% |
| `positive_fit_language` | 35 | 32.7% |
| `mixed_or_cautious_fit_language` | 17 | 15.9% |
| `fit_indices_reported_without_judgment_language` | 7 | 6.5% |

## Claim Calibration Flags

| Flag | Count | Percent |
|---|---:|---:|
| `no_flagged_mismatch` | 55 | 51.4% |
| `partial_visibility_strong_claim_positive_fit` | 31 | 29.0% |
| `positive_fit_or_validity_language_with_incomplete_process` | 21 | 19.6% |

## Structure-Relevant Claim Calibration

| Quantity | Count | Percent of 107 |
|---|---:|---:|
| Strong/moderate internal-structure or global scale-validity language | 57 | 53.3% |
| Strong/moderate relevant claim with partial/low certification-process visibility | 56 | 52.3% |
| Strong relevant claim + positive fit language + partial/low certification-process visibility | 31 | 29.0% |

## Manual Review of the 31 Strict Flags

See `outputs/study1b_flagged_cases_manual_review.md` for case-level decisions.

| Manual category | Count | Percent of 107 |
|---|---:|---:|
| Confirmed strong target-study claim | 24 | 22.4% |
| Confirmed qualified or moderate target-study claim | 5 | 4.7% |
| Mixed or counter-claim, not validity inflation | 1 | 0.9% |
| False positive / not target-study validity claim | 1 | 0.9% |

## Validity Claims by Certification Visibility

| Visibility | `strong` | `general_validity_language` | `none_detected` | `moderate` | `strong_but_cautioned` |
|---|---:|---:|---:|---:|---:|
| `high` | 2 | 2 | 1 | 1 | 0 |
| `partial` | 56 | 15 | 5 | 21 | 3 |
| `low` | 0 | 1 | 0 | 0 | 0 |

## Candidate Calibration-Mismatch Examples

These examples are short excerpts for manual verification before manuscript use.

| ID | Calibration flag | Visibility flags | Claim strength | Claim sentence |
|---|---|---|---|---|
| WOS0004 | `partial_visibility_strong_claim_positive_fit` | estimator_not_reported;continuous_treatment_not_justified_for_likert | `strong` | Using the development theory of leadership as the framework, the present study developed and preliminarily validated the YLPS. |
| WOS0007 | `partial_visibility_strong_claim_positive_fit` | estimator_not_reported;public_data_not_available | `strong` | The CFA supported the scale ’s four-factor structure, and the Rasch analysis supported the scale ’s dimensionality, rating scale effectiveness, and item fit statistics. |
| WOS0008 | `partial_visibility_strong_claim_positive_fit` | response_category_mixed_or_unclear;public_data_not_available | `strong` | Taken together, findings from the present study largely supported our hypotheses and sug- gest that responses to the HBSC self-report bullying items demonstrate structural validity for measuring student bullying perpetration and victimization behaviors. |
| WOS0011 | `partial_visibility_strong_claim_positive_fit` | response_category_mixed_or_unclear;continuous_treatment_not_justified_for_likert;public_data_not_available | `strong` | First, we developed and validated ESCAS (Chinese) for use with the population of Chinese elementary students. |
| WOS0018 | `partial_visibility_strong_claim_positive_fit` | continuous_treatment_not_justified_for_likert;public_data_not_available | `strong` | In addition, the psychometric indic es of the short version of this scale suggest the possibility of develo ping short scales of three or four items that are equally reliable and valid. |
| WOS0051 | `partial_visibility_strong_claim_positive_fit` | ordinal_cutoff_rationale_missing;public_data_not_available | `strong_but_cautioned` | Despite these shortcomings, the results of this study confirm the validity of the 10-item scale as a promising measure of ethical leadership using an item response theory-based approach, in addition to a classical test theory method (i.e., CFA). |
| WOS0064 | `partial_visibility_strong_claim_positive_fit` | ordinal_cutoff_rationale_missing;public_data_not_available | `strong` | Conclusions and implications: Our findings support the reliability and validity of the ADHD RS-IV- P and a three-factor model of ADHD. |
| WOS0065 | `partial_visibility_strong_claim_positive_fit` | ordinal_cutoff_rationale_missing;public_data_not_available | `strong` | (in press) demonstrated the initial reliability and structural validity of the SAEBRS-SRS scales, thus sup- porting further research regarding the measure. |

## Manuscript-Ready Interpretation

Study 1b reframes the audit from reporting transparency to claim calibration. The relevant question is whether articles make the certification process visible enough for the strength of their internal-structure validity language. Records flagged here should be manually checked before exact counts are treated as final, but the screen identifies whether strong or moderate validity language commonly appears when response format, estimator, continuous-treatment justification, ordinal cutoff rationale, or data availability are incomplete.
