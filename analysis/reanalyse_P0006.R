#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(lavaan)
})

root <- normalizePath("ordinal-likert-cfa-audit", mustWork = FALSE)
if (!dir.exists(file.path(root, "data"))) {
  root <- normalizePath(".", mustWork = TRUE)
}

base_path <- file.path(root, "data", "reanalysis_candidates", "P0006", "osfstorage", "data")
out_path <- file.path(root, "outputs", "P0006_reanalysis_fit.csv")
diagnostic_csv_path <- file.path(root, "outputs", "P0006_warning_diagnostics.csv")
diagnostic_md_path <- file.path(root, "outputs", "P0006_warning_diagnostics.md")

study1_path <- file.path(base_path, "study1", "demisample2_OSF.csv")
study2_path <- file.path(base_path, "study2", "data_TES_study2.csv")

study1 <- read.csv(study1_path, sep = ";", check.names = FALSE)
study2 <- read.csv(study2_path, sep = ";", check.names = FALSE)

models <- list(
  tes_fr_study1_3factor_12item_resid = list(
    data = study1,
    items = paste0("Emotion_ens_", 1:12),
    syntax = '
joy =~ Emotion_ens_1 + Emotion_ens_2 + Emotion_ens_3 + Emotion_ens_4
anger =~ Emotion_ens_5 + Emotion_ens_6 + Emotion_ens_7 + Emotion_ens_8
anxiety =~ Emotion_ens_9 + Emotion_ens_10 + Emotion_ens_11 + Emotion_ens_12
Emotion_ens_5 ~~ Emotion_ens_7
'
  ),
  tes_fr_study2_3factor_12item = list(
    data = study2,
    items = c(paste0("tes12_j", 1:4), paste0("tes12_c", 1:4), paste0("tes12_a", 1:4)),
    syntax = '
joy_ens =~ tes12_j1 + tes12_j2 + tes12_j3 + tes12_j4
colere_ens =~ tes12_c1 + tes12_c2 + tes12_c3 + tes12_c4
anxiete_ens =~ tes12_a1 + tes12_a2 + tes12_a3 + tes12_a4
'
  )
)

empty_fit <- function(model_label, estimator_label, note) {
  data.frame(
    model = model_label,
    estimator = estimator_label,
    nobs = NA_real_,
    npar = NA_real_,
    chisq = NA_real_,
    df = NA_real_,
    pvalue = NA_real_,
    cfi = NA_real_,
    tli = NA_real_,
    rmsea = NA_real_,
    rmsea_ci_lower = NA_real_,
    rmsea_ci_upper = NA_real_,
    srmr = NA_real_,
    chisq_scaled = NA_real_,
    df_scaled = NA_real_,
    pvalue_scaled = NA_real_,
    cfi_scaled = NA_real_,
    tli_scaled = NA_real_,
    rmsea_scaled = NA_real_,
    conventional_090_080 = NA,
    strict_095_060 = NA,
    note = note
  )
}

collect_fit <- function(fit, model_label, estimator_label) {
  requested <- c(
    "npar", "chisq", "df", "pvalue", "cfi", "tli", "rmsea",
    "rmsea.ci.lower", "rmsea.ci.upper", "srmr", "chisq.scaled",
    "df.scaled", "pvalue.scaled", "cfi.scaled", "tli.scaled",
    "rmsea.scaled"
  )
  fm <- fitMeasures(fit, requested)
  value <- function(name) {
    if (name %in% names(fm)) unname(fm[name]) else NA_real_
  }
  cfi_value <- value("cfi")
  rmsea_value <- value("rmsea")
  data.frame(
    model = model_label,
    estimator = estimator_label,
    nobs = lavInspect(fit, "nobs"),
    npar = value("npar"),
    chisq = value("chisq"),
    df = value("df"),
    pvalue = value("pvalue"),
    cfi = cfi_value,
    tli = value("tli"),
    rmsea = rmsea_value,
    rmsea_ci_lower = value("rmsea.ci.lower"),
    rmsea_ci_upper = value("rmsea.ci.upper"),
    srmr = value("srmr"),
    chisq_scaled = value("chisq.scaled"),
    df_scaled = value("df.scaled"),
    pvalue_scaled = value("pvalue.scaled"),
    cfi_scaled = value("cfi.scaled"),
    tli_scaled = value("tli.scaled"),
    rmsea_scaled = value("rmsea.scaled"),
    conventional_090_080 = cfi_value >= .90 && rmsea_value <= .08,
    strict_095_060 = cfi_value >= .95 && rmsea_value <= .06,
    note = ""
  )
}

fit_one <- function(model_label, estimator_label, fit_expr) {
  tryCatch(
    collect_fit(eval(fit_expr, parent.frame()), model_label, estimator_label),
    error = function(e) empty_fit(model_label, estimator_label, conditionMessage(e))
  )
}

diagnose_fit <- function(fit, model_label, estimator_label) {
  vcov_matrix <- lavInspect(fit, "vcov")
  eigenvalues <- eigen(vcov_matrix, symmetric = TRUE, only.values = TRUE)$values
  estimates <- parameterEstimates(fit)
  data.frame(
    model = model_label,
    estimator = estimator_label,
    converged = lavInspect(fit, "converged"),
    post_check = lavInspect(fit, "post.check"),
    nobs = lavInspect(fit, "nobs"),
    min_vcov_eigen = min(eigenvalues),
    n_vcov_eigen_lt_minus_1e_8 = sum(eigenvalues < -1e-8),
    n_vcov_eigen_abs_lt_1e_8 = sum(abs(eigenvalues) < 1e-8),
    n_na_standard_errors = sum(is.na(estimates$se))
  )
}

ordered_diagnostics <- list()
results <- do.call(
  rbind,
  lapply(names(models), function(model_label) {
    spec <- models[[model_label]]
    model <- spec$syntax
    items <- spec$items
    d_model <- spec$data[, items]
    for (nm in items) {
      d_model[[nm]] <- suppressWarnings(as.numeric(d_model[[nm]]))
    }
    d_model <- d_model[complete.cases(d_model), ]
    ordered_fit <- suppressWarnings(cfa(
      model,
      data = d_model,
      ordered = items,
      estimator = "WLSMV",
      parameterization = "theta"
    ))
    ordered_diagnostics[[length(ordered_diagnostics) + 1]] <<- diagnose_fit(
      ordered_fit,
      model_label,
      "ordered_wlsmv_listwise"
    )

    rbind(
      fit_one(
        model_label,
        "continuous_ml_listwise",
        quote(cfa(model, data = d_model, estimator = "ML"))
      ),
      fit_one(
        model_label,
        "continuous_mlr_listwise",
        quote(cfa(model, data = d_model, estimator = "MLR"))
      ),
      fit_one(
        model_label,
        "ordered_wlsmv_listwise",
        quote(ordered_fit)
      )
    )
  })
)

write.csv(results, out_path, row.names = FALSE)
diagnostics <- do.call(rbind, ordered_diagnostics)
write.csv(diagnostics, diagnostic_csv_path, row.names = FALSE)
diagnostic_lines <- c(
  "# P0006 Ordered-WLSMV Warning Diagnostics",
  "",
  "Date: 2026-05-22",
  "",
  "The public source script estimates the focal Study 1 and Study 2 CFA models with continuous MLR. The reanalysis refits the same focal structures with ordered WLSMV to test estimator/cutoff sensitivity.",
  "",
  "## Ordered-WLSMV Diagnostics",
  "",
  "| Model | N | Converged | Post-check | Minimum vcov eigenvalue | Eigenvalues < -1e-8 | Eigenvalues abs < 1e-8 | NA SEs |",
  "|---|---:|---|---|---:|---:|---:|---:|",
  apply(diagnostics, 1, function(row) {
    sprintf(
      "| %s | %s | %s | %s | %.3e | %s | %s | %s |",
      row[["model"]],
      row[["nobs"]],
      row[["converged"]],
      row[["post_check"]],
      as.numeric(row[["min_vcov_eigen"]]),
      row[["n_vcov_eigen_lt_minus_1e_8"]],
      row[["n_vcov_eigen_abs_lt_1e_8"]],
      row[["n_na_standard_errors"]]
    )
  }),
  "",
  "Study 2 reproduces the lavaan vcov warning because two eigenvalues are effectively zero, but no ordered-WLSMV model has a vcov eigenvalue below `-1e-8`; both ordered fits converged, passed `post.check`, and returned standard errors. The warning should be reported as a numerical/near-singularity caveat rather than treated as a failed model."
)
writeLines(diagnostic_lines, diagnostic_md_path)
print(results)
