#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(haven)
  library(lavaan)
})

root <- normalizePath("ordinal-likert-cfa-audit", mustWork = FALSE)
if (!dir.exists(file.path(root, "data"))) {
  root <- normalizePath(".", mustWork = TRUE)
}

data_path <- file.path(
  root,
  "data",
  "reanalysis_candidates",
  "P0008",
  "osfstorage",
  "211215 - CEMOR data.sav"
)
out_path <- file.path(root, "outputs", "P0008_reanalysis_fit.csv")

d <- as.data.frame(read_sav(data_path))

model <- '
planning =~ B35 + B36 + B37 + B38
monitoring =~ B39 + B40 + B41 + B42
cognition_control =~ B44 + B45 + B48 + B51 + B52
emotion_motivation_control =~ B46 + B49 + B50 + B53 + B54
reflecting =~ B55 + B56 + B57 + B58
'

items <- c(
  "B35", "B36", "B37", "B38",
  "B39", "B40", "B41", "B42",
  "B44", "B45", "B48", "B51", "B52",
  "B46", "B49", "B50", "B53", "B54",
  "B55", "B56", "B57", "B58"
)

d_items <- d[, items]
for (nm in items) {
  d_items[[nm]] <- suppressWarnings(as.numeric(d_items[[nm]]))
  d_items[[nm]][d_items[[nm]] == 999] <- NA
}
d_items <- d_items[complete.cases(d_items), ]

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

fit_one <- function(estimator_label, fit_expr) {
  tryCatch(
    collect_fit(eval(fit_expr, parent.frame()), "cemor_5factor_22item", estimator_label),
    error = function(e) empty_fit("cemor_5factor_22item", estimator_label, conditionMessage(e))
  )
}

results <- rbind(
  fit_one("continuous_ml_listwise", quote(cfa(model, data = d_items, estimator = "ML"))),
  fit_one("continuous_mlr_listwise", quote(cfa(model, data = d_items, estimator = "MLR"))),
  fit_one(
    "ordered_wlsmv_listwise",
    quote(cfa(
      model,
      data = d_items,
      ordered = items,
      estimator = "WLSMV",
      parameterization = "theta"
    ))
  )
)

write.csv(results, out_path, row.names = FALSE)
print(results)
