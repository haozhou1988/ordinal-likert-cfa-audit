#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(lavaan)
})

root <- normalizePath("ordinal-likert-cfa-audit", mustWork = FALSE)
if (!dir.exists(file.path(root, "data"))) {
  root <- normalizePath(".", mustWork = TRUE)
}

data_path <- file.path(root, "data", "reanalysis_candidates", "P0002", "df_final.csv")
out_path <- file.path(root, "outputs", "P0002_reanalysis_fit.csv")

d <- read.csv(data_path, check.names = FALSE)

# The article reports a five-item final AGPS structure. The retained item set
# is reconstructed from the appendix/scale table and public item columns.
items <- c("AGPS1", "AGPS3", "AGPS4", "AGPS6", "AGPS7")
model <- "academic_progress_goals =~ AGPS1 + AGPS3 + AGPS4 + AGPS6 + AGPS7"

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
  collect_fit(fit_cont, "academic_progress_goals_1factor_5item", "continuous_ml"),
  collect_fit(fit_mlr, "academic_progress_goals_1factor_5item", "continuous_mlr"),
  collect_fit(fit_ord, "academic_progress_goals_1factor_5item", "ordered_wlsmv")
)

write.csv(results, out_path, row.names = FALSE)
print(results)
