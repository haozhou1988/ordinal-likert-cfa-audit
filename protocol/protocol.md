# Study Protocol

## Working Title

From fit values to validity claims: certification uncertainty in education-related Likert CFA measurement models.

## Purpose

The project examines how education-related Likert CFA/SEM scale-validation studies convert numerical fit indices into acceptable-fit judgments and internal-structure validity claims. The aim is not to rank estimators or to replace one fixed cutoff with another. The aim is to make visible whether the reporting process gives readers enough information to understand how item response format, estimator choice, fit-statistic version, cutoff logic, and multi-index interpretation supported the final judgment.

## Research Questions

1. In published education-related Likert CFA/SEM scale-validation studies, how visible and internally aligned is the process connecting response-format treatment, estimator choice, fit-statistic version, cutoff logic, and multi-index interpretation to acceptable-fit judgments?
2. When ordinal-aware or mixed estimators are used, how are fit cutoff rules and validity-claim language reported, and are strong internal-structure or global validity claims calibrated to the visibility of the certification process?
3. In public item-level datasets, does the same CFA measurement structure receive different fit judgments under plausible continuous versus ordered-indicator specifications, scaled versus unscaled WLSMV fit statistics, or conventional versus stricter cutoff heuristics?
4. When public-data fit indices are mixed or close to conventional thresholds, how often do models occupy a decision-sensitive zone requiring conditional or ambiguous internal-structure validity language?

## Study 1 Corpus

Study 1 uses a Web of Science Core Collection export restricted to:

- Social Sciences Citation Index records;
- English-language journal articles;
- publication years 2016 through 2025;
- education, educational psychology, school psychology, higher education, teacher education, or closely related learning contexts.

The Topic query combined four concept blocks: CFA/SEM measurement modeling, Likert or ordered response formats, scale validation or psychometric evaluation, and education-related populations or settings. The export contained 332 records. Screening retained records that appeared to report CFA/SEM-based validation or psychometric evaluation of a Likert-type scale in an education-related context.

## Eligibility

Include:

- published journal articles;
- Likert-type, rating-scale, or otherwise ordered questionnaire indicators;
- scale development, scale adaptation, scale validation, questionnaire validation, instrument validation, or psychometric-property studies;
- CFA, SEM measurement model, measurement invariance, bifactor CFA, second-order CFA, or closely related confirmatory measurement modeling;
- reportable global model-fit information.

Exclude:

- pure EFA studies with no confirmatory model;
- IRT-only or Rasch-only studies with no CFA/SEM measurement model;
- binary-only item instruments;
- editorials, commentaries, protocols, dissertations, conference abstracts, book chapters, and non-journal outputs;
- clinical, medical, organizational, or non-education studies unless the sample or construct is directly educational.

## Study 1 Coding

The coding unit is the article-level CFA/SEM fit-certification record. The final coded fields cover:

- bibliographic and eligibility information;
- response-category count and response-category band;
- distributional or continuous-treatment justification when visible;
- software, estimator, and estimator-reporting clarity;
- ordered-categorical treatment and polychoric-correlation reporting;
- fit indices, cutoff values, cutoff source, and ordinal-specific cutoff reasoning;
- final reporting-pattern classification;
- public data, syntax, and materials availability;
- claim-language calibration for the exploratory Study 1b screen.

The final public ledger is `screening/study1_final_coding_ledger.csv`.

## Reporting-Pattern Classification

| Reporting pattern | Definition |
|---|---|
| Approximate-continuous estimation with fixed cutoffs | Likert indicators were analyzed through continuous or default CFA workflows, or ordered-categorical treatment was not reported, and fit was interpreted using fixed conventional cutoffs. |
| Ordinal-aware estimation with fixed cutoffs | An ordinal-aware or least-square estimator such as WLSMV, DWLS, ULS, or WLS was used, but fit was interpreted using fixed conventional cutoffs. |
| Mixed estimation with fixed cutoffs | Continuous and ordinal-aware estimator paths both appeared in the article-level fit-certification evidence, but fit was interpreted using fixed conventional cutoffs. |
| Ordinal-specific fit-interpretation discussion | Fit interpretation explicitly discussed ordinal-estimator-specific cutoff issues. |
| Insufficient reporting clarity | The report provided insufficient information to classify the response format, estimator, and cutoff interpretation. |

## Verification and Quality Control

Coding used a primary-coding plus targeted-verification design.

1. Each usable full text received a primary coding record.
2. A Tier 1 verification pass reviewed 45 high-leverage records, including all records likely to involve ordinal-aware estimation or unclear response-format, estimator, or cutoff alignment.
3. Separate adjudication resolved four ambiguous classification cases and 12 response-category or estimator detail corrections.
4. A Tier 2 quality-control pass reviewed 25 high-risk records initially placed in the approximate-continuous estimation with fixed cutoffs pattern.
5. Manuscript-facing Study 1 results use the Tier 2 quality-control updated ledger.

## Study 2 Public-Data Reanalysis

Study 2 uses nine public item-level datasets that provided enough item and model information to reconstruct at least one CFA measurement structure. Several cases contained multiple eligible models, yielding 16 model-level CFA checks.

For each model, the substantive measurement structure was held constant whenever the public files allowed. The model was fitted as a continuous-indicator model using ML or MLR and as an ordered-indicator model using WLSMV. Fit judgments were compared under:

- conventional CFI/RMSEA criteria: CFI >= .90 and RMSEA <= .08;
- stricter CFI/RMSEA criteria: CFI >= .95 and RMSEA <= .06;
- secondary all-four-index rules adding TLI and SRMR;
- scaled and unscaled WLSMV fit statistics when both were available.

The `.01` near-threshold band used in Study 2 is a transparent sensitivity coding device, not a proposed universal fit standard.

## Data and Materials Boundaries

The anonymous repository keeps final coded ledgers, public-data reanalysis files, scripts, outputs, and manuscript supplements. It does not redistribute publisher PDFs, extracted full-text files, browser logs, reference-manager logs, or internal project history.
