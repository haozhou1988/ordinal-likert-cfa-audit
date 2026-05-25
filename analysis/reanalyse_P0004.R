#!/usr/bin/env Rscript

suppressPackageStartupMessages({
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
  "P0004",
  "osfstorage",
  "scale_validation_data.csv"
)
out_path <- file.path(root, "outputs", "P0004_reanalysis_fit.csv")

d <- read.csv(data_path, check.names = FALSE)

items <- c(
  "context1", "context2", "context3", "context4",
  "indiv1", "indiv2", "indiv3", "indiv4",
  "prayer", "service", "refl1", "refl2",
  "exp1", "exp2", "ideol1", "ideol2"
)

d_items <- d[, items]
for (nm in items) {
  d_items[[nm]] <- suppressWarnings(as.numeric(d_items[[nm]]))
  d_items[[nm]][d_items[[nm]] == 999] <- NA
}

models <- list(
  context_1factor_4item = '
context =~ context1 + context2 + context3 + context4
',
  indiv_1factor_4item_resid = '
indiv =~ indiv1 + indiv2 + indiv3 + indiv4
indiv1 ~~ indiv3
',
  crs_1factor_8item_resid = '
crs =~ prayer + service + refl1 + refl2 + exp1 + exp2 + ideol1 + ideol2
refl1 ~~ refl2
exp1 ~~ exp2
ideol1 ~~ ideol2
',
  icr_3factor_16item_resid = '
indiv =~ indiv1 + indiv2 + indiv3 + indiv4
indiv1 ~~ indiv3
context =~ context1 + context2 + context3 + context4
crs =~ prayer + service + refl1 + refl2 + exp1 + exp2 + ideol1 + ideol2
refl1 ~~ refl2
exp1 ~~ exp2
ideol1 ~~ ideol2
'
)

model_items <- list(
  context_1factor_4item = c("context1", "context2", "context3", "context4"),
  indiv_1factor_4item_resid = c("indiv1", "indiv2", "indiv3", "indiv4"),
  crs_1factor_8item_resid = c(
    "prayer", "service", "refl1", "refl2", "exp1", "exp2", "ideol1", "ideol2"
  ),
  icr_3factor_16item_resid = items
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

results <- do.call(
  rbind,
  lapply(names(models), function(model_label) {
    model <- models[[model_label]]
    ordered_items <- model_items[[model_label]]
    rbind(
      fit_one(
        model_label,
        "continuous_ml_fiml",
        quote(cfa(model, data = d_items, estimator = "ML", missing = "fiml"))
      ),
      fit_one(
        model_label,
        "continuous_mlr_fiml",
        quote(cfa(model, data = d_items, estimator = "MLR", missing = "fiml"))
      ),
      fit_one(
        model_label,
        "ordered_wlsmv_pairwise",
        quote(cfa(
          model,
          data = d_items,
          ordered = ordered_items,
          estimator = "WLSMV",
          parameterization = "theta",
          missing = "pairwise"
        ))
      )
    )
  })
)

write.csv(results, out_path, row.names = FALSE)
print(results)
