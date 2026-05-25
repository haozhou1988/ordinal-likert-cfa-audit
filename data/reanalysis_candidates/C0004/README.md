# C0004 Reanalysis Package

This folder contains the public Mendeley Data package for `C0004`.

Source DOI: `10.17632/4m6g24y8vm.1`

Downloaded on: 2026-05-22

Key files:

- `extracted/source_files/PCK.DAT`, `PB.DAT`, `CFA-MU.DAT`: item-level data files.

The original archive, source syntax/output files with machine-specific paths, and non-CFA auxiliary files are not retained in the anonymous repository.

Important coding note:

The article text reports Mplus 8. The public Mplus outputs were checked during coding and reported `Estimator ML`; those source output files are not retained because they contain machine-specific paths.

Reanalysis:

Run from the project root:

```bash
Rscript analysis/reanalyse_C0004.R
```

The script writes `outputs/C0004_reanalysis_fit.csv`.
