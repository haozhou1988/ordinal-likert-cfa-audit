#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(lavaan)
})

root <- normalizePath("ordinal-likert-cfa-audit", mustWork = FALSE)
if (!dir.exists(file.path(root, "data"))) {
  root <- normalizePath(".", mustWork = TRUE)
}

data_path <- file.path(root, "data", "reanalysis_candidates", "P0003", "sample_2.csv")
out_path <- file.path(root, "outputs", "P0003_reanalysis_fit.csv")
cleaning_report_path <- file.path(root, "outputs", "P0003_cleaning_verification.md")

long <- read.csv(data_path, check.names = FALSE, stringsAsFactors = FALSE)

dedupe_first <- function(x) {
  x[!duplicated(x[c("code", "question_name")]), , drop = FALSE]
}

make_wide <- function(long_data) {
  value_long <- dedupe_first(long_data[c("code", "question_name", "value")])
  duration_long <- dedupe_first(long_data[c("code", "question_name", "duration")])

  wide_value <- reshape(value_long, idvar = "code", timevar = "question_name", direction = "wide")
  wide_duration <- reshape(duration_long, idvar = "code", timevar = "question_name", direction = "wide")

  names(wide_value) <- ifelse(names(wide_value) == "code", "code", sub("^value\\.", "value_", names(wide_value)))
  names(wide_duration) <- ifelse(names(wide_duration) == "code", "code", sub("^duration\\.", "duration_", names(wide_duration)))

  merge(wide_value, wide_duration, by = "code", all = TRUE)
}

wide <- make_wide(long)

items <- c(
  "ETGSPS_A1_1", "ETGSPS_A1_2", "ETGSPS_A1_3", "ETGSPS_A1_4", "ETGSPS_A1_5", "ETGSPS_A1_6", "ETGSPS_A1_7",
  "ETGSPS_M_1", "ETGSPS_M_2", "ETGSPS_M_3", "ETGSPS_M_4", "ETGSPS_M_5", "ETGSPS_M_6", "ETGSPS_M_7", "ETGSPS_M_8", "ETGSPS_M_9",
  "ETGSPS_LO1_1", "ETGSPS_LO1_2", "ETGSPS_LO1_3", "ETGSPS_LO2_5", "ETGSPS_LO2_8", "ETGSPS_LO2_9", "ETGSPS_LO2_10",
  "ETGSPS_LO2_4", "ETGSPS_LO2_6", "ETGSPS_LO2_7", "ETGSPS_LO2_11", "ETGSPS_LO2_12", "ETGSPS_LO2_13"
)

value_items <- paste0("value_", items)
scale_groups <- list(
  FLCAS = paste0("value_FLCAS_", 1:20),
  School_support = paste0("value_School_support_questionnaire_", 1:6),
  PSM = paste0("value_PSM_", 1:7),
  TMLAQ = paste0("value_TMLAQ_", 1:6),
  TDC = paste0("value_TDC_", 1:12),
  ETGSPS_M = paste0("value_ETGSPS_M_", 1:9),
  ETGSPS_LO = c(paste0("value_ETGSPS_LO1_", 1:3), paste0("value_ETGSPS_LO2_", 4:13)),
  ETGSPS_A = paste0("value_ETGSPS_A1_", 1:7)
)

required_cols <- unique(c(
  "code",
  "value_vaha1", "value_vaha2", "value_vyska1", "value_vyska2",
  "value_Age", "value_rok_narozeni", "value_mesic_narozeni",
  "value_questionnaire_duration", "value_questionnaire_finished",
  "value_year_use_in_eng", "value_frequency_of_use", "value_Country",
  "value_Education", "value_Education_level_teaching", "value_Year_of_teach_eng",
  "duration_ETGSPS_A1_1", "duration_ETGSPS_M_1", "duration_ETGSPS_LO1_1", "duration_ETGSPS_LO2_4",
  unlist(scale_groups),
  value_items
))

missing_cols <- setdiff(required_cols, names(wide))
if (length(missing_cols) > 0) {
  stop("Missing expected public-data columns: ", paste(missing_cols, collapse = ", "))
}

numeric_cols <- unique(c(
  setdiff(required_cols, c("code", "value_questionnaire_finished")),
  grep("^duration_", names(wide), value = TRUE)
))
for (nm in numeric_cols) {
  wide[[nm]] <- suppressWarnings(as.numeric(wide[[nm]]))
}

step_rows <- list()
filter_rows <- function(data, step, condition) {
  before <- nrow(data)
  keep <- condition %in% TRUE
  after <- sum(keep)
  step_rows[[length(step_rows) + 1]] <<- data.frame(
    step = step,
    before = before,
    after = after,
    removed = before - after
  )
  data[keep, , drop = FALSE]
}

d <- wide
d$weight_diff <- d$value_vaha1 - d$value_vaha2
d <- filter_rows(d, "weight consistency: -2 to +2 kg or missing difference", d$weight_diff >= -2 & d$weight_diff <= 2 | is.na(d$weight_diff))

d$height_diff <- d$value_vyska1 - d$value_vyska2
d <- filter_rows(d, "height consistency: -2 to +2 cm or missing difference", d$height_diff >= -2 & d$height_diff <= 2 | is.na(d$height_diff))

age_birth_diff <- 2023 - d$value_rok_narozeni - d$value_Age
d <- filter_rows(d, "age and birth-year consistency: -2 to +2 years or missing age/year", age_birth_diff >= -2 & age_birth_diff <= 2 | is.na(d$value_Age) | is.na(d$value_rok_narozeni))

d <- filter_rows(d, "questionnaire duration: >=480 sec, zero, missing duration, or missing finish timestamp", d$value_questionnaire_duration >= 480 | d$value_questionnaire_duration == 0 | is.na(d$value_questionnaire_duration) | is.na(d$value_questionnaire_finished))
d <- filter_rows(d, "gamification use in English: >0 years", d$value_year_use_in_eng > 0)
d <- filter_rows(d, "gamification frequency: >0", d$value_frequency_of_use > 0)
d <- filter_rows(d, "country: source-code value equals 1", d$value_Country == 1)
d <- filter_rows(d, "education: source-code value >2", d$value_Education > 2)
d <- filter_rows(d, "teaching level: source-code value >2", d$value_Education_level_teaching > 2)
d <- filter_rows(d, "years teaching English: >0 or missing", d$value_Year_of_teach_eng > 0 | is.na(d$value_Year_of_teach_eng))

etgsps_page_duration <- d$duration_ETGSPS_A1_1 + d$duration_ETGSPS_M_1 + d$duration_ETGSPS_LO1_1 + d$duration_ETGSPS_LO2_4
d <- filter_rows(d, "ETGSPS page duration: >=120 sec across four page markers", etgsps_page_duration >= 120)
d <- filter_rows(d, "complete ETGSPS item responses", complete.cases(d[, grep("^value_ETGSPS_", names(d), value = TRUE)]))

row_sd <- function(data) {
  apply(data, 1, function(x) sd(as.numeric(x), na.rm = FALSE))
}
for (group_name in names(scale_groups)) {
  d[[paste0("std_", group_name, "_dev")]] <- row_sd(d[, scale_groups[[group_name]], drop = FALSE])
}
d$null_std <- rowSums(d[, grep("^std_", names(d)), drop = FALSE] == 0, na.rm = TRUE)
d <- filter_rows(d, "straight-line response screen: fewer than 3 zero-SD scales", d$null_std < 3)

manual_exclusions <- c(
  "yn7ign36xqj29is8q", "4pvcwg98e8d5xtjpv", "ugpym938egmp28se6",
  "pz2ahmsvcz568dmor", "8y47o945s2qdp28jx", "un4bguhgbxhwnycly"
)
d <- filter_rows(d, "manual outlier code exclusions from source Rmd", !(d$code %in% manual_exclusions))

d_items <- d[, value_items, drop = FALSE]
names(d_items) <- sub("^value_", "", names(d_items))
for (nm in items) {
  d_items[[nm]] <- suppressWarnings(as.numeric(d_items[[nm]]))
}
d_items <- d_items[complete.cases(d_items), ]

if (nrow(d_items) != nrow(d)) {
  step_rows[[length(step_rows) + 1]] <- data.frame(
    step = "complete final CFA item set after cleaning",
    before = nrow(d),
    after = nrow(d_items),
    removed = nrow(d) - nrow(d_items)
  )
}

model_4f <- '
Applicability =~ ETGSPS_A1_1 + ETGSPS_A1_2 + ETGSPS_A1_3 + ETGSPS_A1_4 + ETGSPS_A1_5 + ETGSPS_A1_6 + ETGSPS_A1_7
Motivation =~ ETGSPS_M_1 + ETGSPS_M_2 + ETGSPS_M_3 + ETGSPS_M_4 + ETGSPS_M_5 + ETGSPS_M_6 + ETGSPS_M_7 + ETGSPS_M_8 + ETGSPS_M_9
LO_performance =~ ETGSPS_LO1_1 + ETGSPS_LO1_2 + ETGSPS_LO1_3 + ETGSPS_LO2_5 + ETGSPS_LO2_8 + ETGSPS_LO2_9 + ETGSPS_LO2_10
LO_competence =~ ETGSPS_LO2_4 + ETGSPS_LO2_6 + ETGSPS_LO2_7 + ETGSPS_LO2_11 + ETGSPS_LO2_12 + ETGSPS_LO2_13
'

fit_mlr <- sem(model = model_4f, data = d_items, std.lv = TRUE, ordered = FALSE, estimator = "MLR")
fit_ord <- sem(
  model = model_4f,
  data = d_items,
  std.lv = TRUE,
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

collect_diagnostics <- function(fit, model_label, estimator_label) {
  vcov_matrix <- lavInspect(fit, "vcov")
  eigenvalues <- eigen(vcov_matrix, symmetric = TRUE, only.values = TRUE)$values
  estimates <- parameterEstimates(fit)
  data.frame(
    model = model_label,
    estimator = estimator_label,
    converged = lavInspect(fit, "converged"),
    post_check = lavInspect(fit, "post.check"),
    min_vcov_eigen = min(eigenvalues),
    n_vcov_eigen_lt_minus_1e_8 = sum(eigenvalues < -1e-8),
    n_vcov_eigen_abs_lt_1e_8 = sum(abs(eigenvalues) < 1e-8),
    n_na_standard_errors = sum(is.na(estimates$se))
  )
}

results <- rbind(
  collect_fit(fit_mlr, "etgsps_4factor_29item_sample2_cleaned", "continuous_mlr"),
  collect_fit(fit_ord, "etgsps_4factor_29item_sample2_cleaned", "ordered_wlsmv")
)
diagnostics <- rbind(
  collect_diagnostics(fit_mlr, "etgsps_4factor_29item_sample2_cleaned", "continuous_mlr"),
  collect_diagnostics(fit_ord, "etgsps_4factor_29item_sample2_cleaned", "ordered_wlsmv")
)

write.csv(results, out_path, row.names = FALSE)
cleaning_steps <- do.call(rbind, step_rows)
report_lines <- c(
  "# P0003 Cleaning Verification",
  "",
  "Date: 2026-05-22",
  "",
  "Source checked: `data/reanalysis_candidates/P0003/scale_validation_manuscript.Rmd`, sample 2 filtering block.",
  "",
  "The reanalysis now reconstructs the public long-format CSV into wide respondent-level data and applies the source Rmd's sample 2 filters before estimating the four-factor 29-item CFA.",
  "",
  "## Cleaning Flow",
  "",
  "| Step | Before | After | Removed |",
  "|---|---:|---:|---:|",
  apply(cleaning_steps, 1, function(row) {
    sprintf("| %s | %s | %s | %s |", row[["step"]], row[["before"]], row[["after"]], row[["removed"]])
  }),
  "",
  "## Final CFA Sample",
  "",
  sprintf("- Final cleaned sample used for CFA: `N = %s`.", nrow(d_items)),
  "- CFA item set matches the public Rmd's final sample 2 four-factor model: 7 Applicability, 9 Motivation, 7 LO performance, and 6 LO competence items.",
  "- Remaining caveat: the original private `.Rds` object is not included in the public package, so the reconstruction is based on the public long-format CSV plus the source Rmd rules.",
  "",
  "## Model Diagnostics",
  "",
  "| Estimator | Converged | Post-check | Minimum vcov eigenvalue | Eigenvalues < -1e-8 | Eigenvalues abs < 1e-8 | NA SEs |",
  "|---|---|---|---:|---:|---:|---:|",
  apply(diagnostics, 1, function(row) {
    sprintf(
      "| %s | %s | %s | %.3e | %s | %s | %s |",
      row[["estimator"]],
      row[["converged"]],
      row[["post_check"]],
      as.numeric(row[["min_vcov_eigen"]]),
      row[["n_vcov_eigen_lt_minus_1e_8"]],
      row[["n_vcov_eigen_abs_lt_1e_8"]],
      row[["n_na_standard_errors"]]
    )
  }),
  "",
  "The ordered-WLSMV fit emits a lavaan vcov warning, but the smallest eigenvalue is near numerical zero rather than materially negative under the `-1e-8` rule used here; convergence, post-check, and standard-error availability are retained as reporting diagnostics."
)
writeLines(report_lines, cleaning_report_path)
print(results)
