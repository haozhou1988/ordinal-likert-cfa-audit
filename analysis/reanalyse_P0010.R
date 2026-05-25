#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(lavaan)
  library(readxl)
})

root <- normalizePath("ordinal-likert-cfa-audit", mustWork = FALSE)
if (!dir.exists(file.path(root, "data"))) {
  root <- normalizePath(".", mustWork = TRUE)
}

data_path <- file.path(
  root,
  "data", "reanalysis_candidates", "P0010", "mendeley",
  "Data_EF_Ecuador_and_Chile.xlsx"
)
out_path <- file.path(root, "outputs", "P0010_reanalysis_fit.csv")

d <- as.data.frame(read_excel(data_path, sheet = 1))

# Model reconstructed from Table 4 of Ramos-Galarza et al. (2023).
# The public data include EF19, but the reported CFA loading table uses 31
# indicators and excludes EF19.
model <- '
UEF1 =~ EF18 + EF9 + EF8 + EF38 + EF2
UEF2 =~ EF27 + EF17 + EF10 + EF39 + EF15
UEF3 =~ EF22 + EF21 + EF20 + EF3 + EF11 + EF23
UEF4 =~ EF41 + EF33 + EF31 + EF24
UEF5 =~ EF26 + EF13 + EF5
UEF6 =~ EF42 + EF40 + EF34 + EF4
UEF7 =~ EF37 + EF7 + EF6 + EF1
'

items <- c(
  "EF18", "EF9", "EF8", "EF38", "EF2",
  "EF27", "EF17", "EF10", "EF39", "EF15",
  "EF22", "EF21", "EF20", "EF3", "EF11", "EF23",
  "EF41", "EF33", "EF31", "EF24",
  "EF26", "EF13", "EF5",
  "EF42", "EF40", "EF34", "EF4",
  "EF37", "EF7", "EF6", "EF1"
)

d_items <- d[, items]
for (nm in items) {
  d_items[[nm]] <- suppressWarnings(as.numeric(d_items[[nm]]))
}

fit_cont <- cfa(model, data = d_items, std.lv = FALSE)
fit_mlr <- cfa(model, data = d_items, std.lv = FALSE, estimator = "MLR")
fit_ord <- cfa(
  model,
  data = d_items,
  std.lv = FALSE,
  ordered = items,
  estimator = "WLSMV",
  parameterization = "theta"
)

collect_fit <- function(fit, model_label, estimator_label) {
  fm <- fitMeasures(
    fit,
    c("npar", "chisq", "df", "pvalue", "cfi", "tli", "rmsea", "rmsea.ci.lower",
      "rmsea.ci.upper", "srmr", "chisq.scaled", "df.scaled", "pvalue.scaled",
      "cfi.scaled", "tli.scaled", "rmsea.scaled")
  )
  data.frame(
    model = model_label,
    estimator = estimator_label,
    nobs = lavInspect(fit, "nobs"),
    converged = inspect(fit, "converged"),
    post_check = lavInspect(fit, "post.check"),
    npar = unname(fm["npar"]),
    chisq = unname(fm["chisq"]),
    df = unname(fm["df"]),
    pvalue = unname(fm["pvalue"]),
    cfi = unname(fm["cfi"]),
    tli = unname(fm["tli"]),
    rmsea = unname(fm["rmsea"]),
    rmsea_ci_lower = unname(fm["rmsea.ci.lower"]),
    rmsea_ci_upper = unname(fm["rmsea.ci.upper"]),
    srmr = unname(fm["srmr"]),
    chisq_scaled = unname(fm["chisq.scaled"]),
    df_scaled = unname(fm["df.scaled"]),
    pvalue_scaled = unname(fm["pvalue.scaled"]),
    cfi_scaled = unname(fm["cfi.scaled"]),
    tli_scaled = unname(fm["tli.scaled"]),
    rmsea_scaled = unname(fm["rmsea.scaled"]),
    conventional_090_080 = unname(fm["cfi"]) >= .90 && unname(fm["rmsea"]) <= .08,
    strict_095_060 = unname(fm["cfi"]) >= .95 && unname(fm["rmsea"]) <= .06
  )
}

results <- rbind(
  collect_fit(fit_cont, "uef1_7factor_31item", "continuous_ml"),
  collect_fit(fit_mlr, "uef1_7factor_31item", "continuous_mlr"),
  collect_fit(fit_ord, "uef1_7factor_31item", "ordered_wlsmv")
)

write.csv(results, out_path, row.names = FALSE)
print(results)
