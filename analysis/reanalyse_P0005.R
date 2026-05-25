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
  "P0005",
  "osfstorage",
  "BD_TFS_CFA.sav"
)
out_path <- file.path(root, "outputs", "P0005_reanalysis_fit.csv")

d <- as.data.frame(read_sav(data_path))

models <- list(
  tfs_5factor_29item = '
elogio =~ TFS_3 + TFS_5 + TFS_7 + TFS_9
negativo_geral =~ TFS_6 + TFS_8 + TFS_10 + TFS_28
leitura =~ TFS_11 + TFS_14 + TFS_15 + TFS_17 + TFS_18 + TFS_21
matematica =~ TFS_23 + TFS_24 + TFS_26 + TFS_27 + TFS_29 + TFS_30 + TFS_32 + TFS_33
negativo_especifico =~ TFS_13 + TFS_19 + TFS_25 + TFS_31
',
  tfs_8factor_34item = '
elogio =~ TFS_1 + TFS_3 + TFS_5 + TFS_7 + TFS_9
negativo_geral =~ TFS_4 + TFS_6 + TFS_8 + TFS_10
esforco_leitura =~ TFS_12 + TFS_15 + TFS_18 + TFS_21
capacidade_leitura =~ TFS_11 + TFS_14 + TFS_17 + TFS_20
negativo_leitura =~ TFS_13 + TFS_16 + TFS_19 + TFS_22
esforco_mat =~ TFS_24 + TFS_27 + TFS_30 + TFS_33
capacidade_mat =~ TFS_23 + TFS_26 + TFS_29 + TFS_32
negativo_mat =~ TFS_25 + TFS_28 + TFS_31 + TFS_34
'
)

model_items <- list(
  tfs_5factor_29item = c(
    "TFS_3", "TFS_5", "TFS_7", "TFS_9",
    "TFS_6", "TFS_8", "TFS_10", "TFS_28",
    "TFS_11", "TFS_14", "TFS_15", "TFS_17", "TFS_18", "TFS_21",
    "TFS_23", "TFS_24", "TFS_26", "TFS_27", "TFS_29", "TFS_30", "TFS_32", "TFS_33",
    "TFS_13", "TFS_19", "TFS_25", "TFS_31"
  ),
  tfs_8factor_34item = paste0("TFS_", c(1, 3, 5, 7, 9, 4, 6, 8, 10, 12, 15, 18, 21,
                                        11, 14, 17, 20, 13, 16, 19, 22, 24, 27, 30,
                                        33, 23, 26, 29, 32, 25, 28, 31, 34))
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
    items <- model_items[[model_label]]
    d_model <- d[, items]
    for (nm in items) {
      d_model[[nm]] <- suppressWarnings(as.numeric(d_model[[nm]]))
    }
    d_model <- d_model[complete.cases(d_model), ]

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
        quote(cfa(
          model,
          data = d_model,
          ordered = items,
          estimator = "WLSMV",
          parameterization = "theta"
        ))
      )
    )
  })
)

write.csv(results, out_path, row.names = FALSE)
print(results)
