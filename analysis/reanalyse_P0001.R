#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(lavaan)
})

root <- normalizePath("ordinal-likert-cfa-audit", mustWork = FALSE)
if (!dir.exists(file.path(root, "data"))) {
  root <- normalizePath(".", mustWork = TRUE)
}

data_path <- file.path(root, "data", "reanalysis_candidates", "P0001", "d.csv")
out_path <- file.path(root, "outputs", "P0001_reanalysis_fit.csv")

d <- read.csv(data_path, check.names = FALSE, fileEncoding = "UTF-8-BOM")

model <- '
individuell =~ B_BB6 + B_BB16 + B_BB20
sozial =~ B_BB2 + B_BB8 + B_BB10 + B_BB13 + B_BB17
system =~ B_BB9 + B_BB19 + B_BB21 + B_BB23
kulturell =~ B_BB12 + B_BB15 + B_BB25 + B_BB27
'

items <- c(
  "B_BB6", "B_BB16", "B_BB20",
  "B_BB2", "B_BB8", "B_BB10", "B_BB13", "B_BB17",
  "B_BB9", "B_BB19", "B_BB21", "B_BB23",
  "B_BB12", "B_BB15", "B_BB25", "B_BB27"
)

d_items <- d[, items]
for (nm in items) {
  d_items[[nm]] <- suppressWarnings(as.numeric(d_items[[nm]]))
}

fit_cont <- cfa(model, data = d_items)
fit_mlr <- cfa(model, data = d_items, estimator = "MLR")
fit_ord <- cfa(
  model,
  data = d_items,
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
  collect_fit(fit_cont, "concept_of_disability_4factor_15item", "continuous_ml"),
  collect_fit(fit_mlr, "concept_of_disability_4factor_15item", "continuous_mlr"),
  collect_fit(fit_ord, "concept_of_disability_4factor_15item", "ordered_wlsmv")
)

write.csv(results, out_path, row.names = FALSE)
print(results)
