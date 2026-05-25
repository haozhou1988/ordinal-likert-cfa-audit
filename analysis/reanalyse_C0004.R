# Reanalysis case C0004: EFL teachers' PB, PCK, and material use
#
# The public Mendeley dataset includes Mplus .DAT/.inp/.out files. This script
# reruns the three CFA models in lavaan under two treatments:
# 1. continuous ML, matching the Mplus output estimator
# 2. ordered-indicator WLSMV, matching the ordinal Likert sensitivity question

library(lavaan)

root <- normalizePath(file.path(getwd()), mustWork = TRUE)
case_root <- file.path(root, "data", "reanalysis_candidates", "C0004", "extracted")
output_dir <- file.path(root, "outputs")
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

find_case_file <- function(filename) {
  hits <- list.files(case_root, pattern = paste0("^", filename, "$"),
                    recursive = TRUE, full.names = TRUE)
  if (length(hits) != 1) {
    stop("Expected exactly one file named ", filename, "; found ", length(hits))
  }
  hits[[1]]
}

read_dat <- function(filename, col_names) {
  data <- read.table(find_case_file(filename), header = FALSE, col.names = col_names)
  data[] <- lapply(data, as.numeric)
  data
}

fit_pair <- function(case_id, data, model) {
  fit_ml <- cfa(model, data = data, estimator = "ML")
  ordered_data <- data
  ordered_data[] <- lapply(ordered_data, ordered)
  fit_wlsmv <- cfa(model, data = ordered_data, ordered = names(ordered_data), estimator = "WLSMV",
                   parameterization = "theta")

  collect <- function(fit, treatment) {
    scaled <- treatment == "ordered_wlsmv"
    keys <- if (scaled) {
      c("chisq.scaled", "df.scaled", "pvalue.scaled",
        "cfi.scaled", "tli.scaled", "rmsea.scaled", "srmr")
    } else {
      c("chisq", "df", "pvalue", "cfi", "tli", "rmsea", "srmr")
    }
    vals <- fitMeasures(fit, keys)
    names(vals) <- c("chisq", "df", "pvalue", "cfi", "tli", "rmsea", "srmr")
    data.frame(
      case_id = case_id,
      treatment = treatment,
      n = lavInspect(fit, "nobs"),
      chisq = unname(vals["chisq"]),
      df = unname(vals["df"]),
      pvalue = unname(vals["pvalue"]),
      cfi = unname(vals["cfi"]),
      tli = unname(vals["tli"]),
      rmsea = unname(vals["rmsea"]),
      srmr = unname(vals["srmr"]),
      conventional_090 = unname(vals["cfi"]) >= .90 &&
        unname(vals["tli"]) >= .90 &&
        unname(vals["rmsea"]) <= .08 &&
        unname(vals["srmr"]) <= .08,
      strict_095_006 = unname(vals["cfi"]) >= .95 &&
        unname(vals["tli"]) >= .95 &&
        unname(vals["rmsea"]) <= .06 &&
        unname(vals["srmr"]) <= .08
    )
  }

  rbind(
    collect(fit_ml, "continuous_ml"),
    collect(fit_wlsmv, "ordered_wlsmv")
  )
}

pck <- read_dat("PCK.DAT", c("CK1", "CK2", "CK3", "PK4", "PK5", "PK6", "PK7", "PK8", "PK9", "PK10"))
pb <- read_dat("PB.DAT", c("LCP1", "LCP2", "LCP3", "LCP4", "TCP5", "TCP6", "TCP7", "TCP8"))
mu <- read_dat("CFA-MU.DAT", c("CD1", "CD2", "CD3", "CM4", "CM5", "CM6", "CM7"))

models <- list(
  PCK = "
    CK =~ CK1 + CK2 + CK3
    PK =~ PK4 + PK5 + PK6 + PK7 + PK8 + PK9 + PK10
  ",
  PB = "
    LCPD =~ LCP1 + LCP2 + LCP3 + LCP4
    TCPD =~ TCP5 + TCP6 + TCP7 + TCP8
    LCP2 ~~ LCP1
  ",
  MU = "
    DEVEL =~ CD1 + CD2 + CD3 + CM4
    MAKE =~ CM5 + CM6 + CM7
  "
)

results <- rbind(
  fit_pair("C0004_PCK", pck, models$PCK),
  fit_pair("C0004_PB", pb, models$PB),
  fit_pair("C0004_MU", mu, models$MU)
)

out_path <- file.path(output_dir, "C0004_reanalysis_fit.csv")
write.csv(results, out_path, row.names = FALSE)
print(results)
message("Wrote ", out_path)
