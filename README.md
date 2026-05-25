# Fit-Certification Uncertainty in Education Likert CFA

This anonymous repository contains the analysis files for a manuscript on fit-certification uncertainty in education-related Likert CFA/SEM scale-validation studies.

The repository has two linked components:

- Study 1: a Web of Science SSCI methodological audit of published reporting practices.
- Study 2: public item-level reanalyses comparing continuous ML/MLR and ordered WLSMV specifications.

Full-text PDFs and extracted article text are not redistributed. The public package keeps the final coded ledgers, public-data reanalysis files, analysis scripts, manuscript draft, and supplements.

## Repository Structure

| Path | Contents |
|---|---|
| `outputs/full_manuscript_epm_targeted_draft.md` | Current manuscript draft in Markdown. |
| `outputs/study1_coding_supplement.md` | Study 1 codebook and verification procedure. |
| `outputs/study2_reanalysis_supplement.md` | Study 2 case and model reconstruction notes. |
| `screening/study1_final_coding_ledger.csv` | Final article-level Study 1 coding ledger. |
| `screening/wos_ssci_title_abstract_final.csv` | Title/abstract screening ledger for the Web of Science export. |
| `screening/wos_tier1_verification_audit.csv` | Targeted verification decisions for high-leverage Study 1 records. |
| `screening/wos_tier1_detail_corrections.csv` | Detail corrections after Tier 1 verification. |
| `screening/wos_tier2_qc_review_audit.csv` | Tier 2 quality-control review decisions. |
| `analysis/` | R scripts for the nine Study 2 public-data cases. |
| `data/reanalysis_candidates/` | Public item-level data retained for Study 2 reanalysis. |
| `outputs/*_reanalysis_fit.csv` | Case-level reanalysis fit outputs. |
| `outputs/reanalysis_model_pattern_table.csv` | Combined model-level Study 2 classification table. |
| `outputs/reanalysis_pattern_summary.md` | Manuscript-facing Study 2 pattern summary generated from case outputs. |
| `scripts/summarize_reanalysis_patterns.py` | Script that rebuilds the combined Study 2 summary from case outputs. |
| `search/search_strategy.md` | Web of Science search frame and query. |
| `protocol/protocol.md` | Current study protocol. |

## Study 1 Snapshot

The Study 1 sampling frame is a Web of Science Core Collection export restricted to Social Sciences Citation Index records, English-language journal articles, publication years 2016 through 2025, and education-related Likert CFA/SEM scale-validation content. The export contained 332 records. After screening, full-text retrieval, eligibility review, adjudication, and quality control, the primary/core CFA-fit denominator was 107 records.

The final ledger is `screening/study1_final_coding_ledger.csv`. The main manuscript-facing counts are:

- 104/107 records used fixed or traditional fit-threshold logic.
- 36/37 ordinal-aware or mixed-estimator records still used fixed traditional cutoff logic.
- 18/107 records reported public item-level data availability.

## Study 2 Reproduction

Run the case scripts from the repository root:

```bash
Rscript analysis/reanalyse_C0004.R
Rscript analysis/reanalyse_P0001.R
Rscript analysis/reanalyse_P0002.R
Rscript analysis/reanalyse_P0003.R
Rscript analysis/reanalyse_P0004.R
Rscript analysis/reanalyse_P0005.R
Rscript analysis/reanalyse_P0006.R
Rscript analysis/reanalyse_P0008.R
Rscript analysis/reanalyse_P0010.R
python3 scripts/summarize_reanalysis_patterns.py
```

The R scripts require the packages used in the scripts, including `lavaan`; some cases also require `haven` or `readxl`.

## Anonymization Notes

This package excludes local full-text folders, browser or reference-manager logs, generated Word files, internal agent traces, and machine-specific paths. Public article identifiers, DOIs, public data files, and reproducible coded ledgers are retained because they are necessary for audit transparency.
