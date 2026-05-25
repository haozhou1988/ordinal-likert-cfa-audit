#!/usr/bin/env python3
"""Summarize public-data reanalysis fit-patterns across cases.

The reanalysis scripts were built case by case because each public repository
has different files and model syntax. This script normalizes the output tables
into one model-level evidence table and one manuscript-facing summary.
"""

from __future__ import annotations

import csv
import math
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
OUTPUTS = ROOT / "outputs"


CASE_META = {
    "C0004": {
        "title": "EFL teacher beliefs, PCK, and material use",
        "field": "teacher_education",
        "category_band": "five",
        "source": "Mendeley Data",
        "status": "rerun_completed",
        "caution": "three separate submodel datasets from one article",
    },
    "P0001": {
        "title": "Students' concept of disability",
        "field": "teacher_education",
        "category_band": "five",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "",
    },
    "P0002": {
        "title": "Academic Progress Goals Scale",
        "field": "higher_education",
        "category_band": "le4",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "article text says 5-point; appendix/data show 3 AGPS categories",
    },
    "P0003": {
        "title": "English teachers' gamification satisfaction/perception",
        "field": "teacher_education",
        "category_band": "five",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "public CSV reconstruction; ordered-WLSMV vcov near-zero warning",
    },
    "P0004": {
        "title": "Student teachers' beliefs regarding religion in schools",
        "field": "teacher_education",
        "category_band": "five",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "WLSMV scaled/unscaled RMSEA differs in some submodels",
    },
    "P0005": {
        "title": "Children's perceptions of teacher feedback",
        "field": "school_education",
        "category_band": "le4",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "CFA split sample from public validation dataset",
    },
    "P0006": {
        "title": "French Teacher Emotion Scale",
        "field": "teacher_education",
        "category_band": "mixed_5_and_le4",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "Study 2 ordered-WLSMV vcov near-zero warning diagnosed",
    },
    "P0008": {
        "title": "CEMOR self-regulated learning questionnaire",
        "field": "school_education",
        "category_band": "five",
        "source": "OSF",
        "status": "rerun_completed",
        "caution": "SPSS item groupings verified; Mplus syntax/output not public",
    },
    "P0010": {
        "title": "Executive functions scale for university students",
        "field": "educational_psychology_higher_education",
        "category_band": "five",
        "source": "Mendeley Data / Frontiers in Psychology",
        "status": "rerun_completed",
        "caution": "psychology journal but education-relevant university-student construct; EF19 in public data not used in the published 31-item CFA",
    },
}

ORDERED_FIT_BASIS = {
    "C0004": "scaled_exported_as_primary",
}


CONTINUOUS_PRIORITY = (
    "continuous_mlr_fiml",
    "continuous_mlr_listwise",
    "continuous_mlr",
    "continuous_ml_fiml",
    "continuous_ml_listwise",
    "continuous_ml",
)


def parse_bool(value: str) -> bool | None:
    if value is None:
        return None
    value = str(value).strip().lower()
    if value in {"true", "t", "1"}:
        return True
    if value in {"false", "f", "0"}:
        return False
    return None


def parse_float(value: str) -> float | None:
    if value is None:
        return None
    value = str(value).strip()
    if not value or value.upper() == "NA":
        return None
    try:
        val = float(value)
    except ValueError:
        return None
    if math.isnan(val):
        return None
    return val


def pass_cfi_rmsea(cfi: float | None, rmsea: float | None, cfi_cut: float, rmsea_cut: float) -> bool | None:
    if cfi is None or rmsea is None:
        return None
    return cfi >= cfi_cut and rmsea <= rmsea_cut


def load_case_outputs() -> dict[str, list[dict[str, str]]]:
    cases: dict[str, list[dict[str, str]]] = {}
    for path in sorted(OUTPUTS.glob("*_reanalysis_fit.csv")):
        case_id = path.name.split("_", 1)[0]
        if case_id not in CASE_META:
            continue
        with path.open(newline="", encoding="utf-8") as handle:
            reader = csv.DictReader(handle)
            rows = list(reader)
        normalized = []
        for row in rows:
            if "case_id" in row:
                row = {
                    "model": row["case_id"],
                    "estimator": row["treatment"],
                    "nobs": row["n"],
                    **row,
                }
            normalized.append(row)
        cases[case_id] = normalized
    return cases


def choose_reference(rows: list[dict[str, str]], model: str, case_id: str) -> dict[str, str] | None:
    model_rows = [r for r in rows if r.get("model") == model]
    if case_id == "C0004":
        priorities = ("continuous_ml",)
    else:
        priorities = CONTINUOUS_PRIORITY
    for label in priorities:
        for row in model_rows:
            if row.get("estimator") == label:
                return row
    return None


def choose_ordered(rows: list[dict[str, str]], model: str) -> dict[str, str] | None:
    model_rows = [r for r in rows if r.get("model") == model]
    for row in model_rows:
        if "ordered_wlsmv" in row.get("estimator", ""):
            return row
    return None


def classify_pattern(conv_cont, conv_ord, strict_cont, strict_ord, scaled_conv_ord):
    if conv_cont is not None and conv_ord is not None and conv_cont != conv_ord:
        if conv_cont is False and conv_ord is True:
            return "conventional_improves_under_ordered"
        return "conventional_worsens_under_ordered"
    if strict_cont is not None and strict_ord is not None and strict_cont != strict_ord:
        return "strict_cutoff_changes_only"
    if scaled_conv_ord is not None and conv_ord is not None and scaled_conv_ord != conv_ord:
        return "scaled_unscaled_sensitive_only"
    if conv_cont is True and conv_ord is True:
        return "stable_conventional_pass"
    if conv_cont is False and conv_ord is False:
        return "stable_conventional_fail"
    return "insufficient_fit_information"


def summarize() -> tuple[list[dict[str, object]], list[dict[str, object]]]:
    cases = load_case_outputs()
    model_rows: list[dict[str, object]] = []

    for case_id, rows in sorted(cases.items()):
        models = sorted({r.get("model", "") for r in rows if r.get("model")})
        for model in models:
            cont = choose_reference(rows, model, case_id)
            ordered = choose_ordered(rows, model)
            if cont is None or ordered is None:
                continue

            cont_cfi = parse_float(cont.get("cfi"))
            cont_rmsea = parse_float(cont.get("rmsea"))
            ord_cfi = parse_float(ordered.get("cfi"))
            ord_rmsea = parse_float(ordered.get("rmsea"))
            ord_cfi_scaled = parse_float(ordered.get("cfi_scaled"))
            ord_rmsea_scaled = parse_float(ordered.get("rmsea_scaled"))

            conv_cont = pass_cfi_rmsea(cont_cfi, cont_rmsea, .90, .08)
            conv_ord = pass_cfi_rmsea(ord_cfi, ord_rmsea, .90, .08)
            strict_cont = pass_cfi_rmsea(cont_cfi, cont_rmsea, .95, .06)
            strict_ord = pass_cfi_rmsea(ord_cfi, ord_rmsea, .95, .06)
            scaled_conv_ord = pass_cfi_rmsea(ord_cfi_scaled, ord_rmsea_scaled, .90, .08)
            scaled_strict_ord = pass_cfi_rmsea(ord_cfi_scaled, ord_rmsea_scaled, .95, .06)

            pattern = classify_pattern(conv_cont, conv_ord, strict_cont, strict_ord, scaled_conv_ord)
            meta = CASE_META[case_id]
            model_rows.append(
                {
                    "case_id": case_id,
                    "model": model,
                    "title": meta["title"],
                    "field": meta["field"],
                    "category_band": meta["category_band"],
                    "status": meta["status"],
                    "continuous_estimator": cont.get("estimator"),
                    "ordered_estimator": ordered.get("estimator"),
                    "ordered_fit_basis": ORDERED_FIT_BASIS.get(case_id, "unscaled_primary_with_scaled_retained"),
                    "nobs_continuous": parse_float(cont.get("nobs")),
                    "nobs_ordered": parse_float(ordered.get("nobs")),
                    "continuous_cfi": cont_cfi,
                    "continuous_rmsea": cont_rmsea,
                    "ordered_cfi": ord_cfi,
                    "ordered_rmsea": ord_rmsea,
                    "ordered_cfi_scaled": ord_cfi_scaled,
                    "ordered_rmsea_scaled": ord_rmsea_scaled,
                    "continuous_pass_090_080": conv_cont,
                    "ordered_pass_090_080": conv_ord,
                    "ordered_scaled_pass_090_080": scaled_conv_ord,
                    "continuous_pass_095_060": strict_cont,
                    "ordered_pass_095_060": strict_ord,
                    "ordered_scaled_pass_095_060": scaled_strict_ord,
                    "pattern": pattern,
                    "caution": meta["caution"],
                }
            )

    case_rows: list[dict[str, object]] = []
    for case_id in sorted(CASE_META):
        rows = [r for r in model_rows if r["case_id"] == case_id]
        if not rows:
            continue
        patterns = {str(r["pattern"]) for r in rows}
        if any(p.startswith("conventional_") for p in patterns):
            case_pattern = "conventional_cutoff_sensitive"
        elif "strict_cutoff_changes_only" in patterns:
            case_pattern = "strict_cutoff_sensitive"
        elif "scaled_unscaled_sensitive_only" in patterns:
            case_pattern = "scaled_unscaled_sensitive"
        elif patterns == {"stable_conventional_pass"}:
            case_pattern = "stable_pass"
        elif patterns == {"stable_conventional_fail"}:
            case_pattern = "stable_fail"
        else:
            case_pattern = "mixed_or_stable"

        meta = CASE_META[case_id]
        case_rows.append(
            {
                "case_id": case_id,
                "title": meta["title"],
                "field": meta["field"],
                "category_band": meta["category_band"],
                "source": meta["source"],
                "status": meta["status"],
                "n_models": len(rows),
                "n_conventional_changes": sum(
                    str(r["pattern"]).startswith("conventional_") for r in rows
                ),
                "n_strict_only_changes": sum(r["pattern"] == "strict_cutoff_changes_only" for r in rows),
                "n_scaled_unscaled_sensitive": sum(
                    (r["ordered_scaled_pass_090_080"] is not None)
                    and (r["ordered_pass_090_080"] != r["ordered_scaled_pass_090_080"])
                    for r in rows
                ),
                "case_pattern": case_pattern,
                "caution": meta["caution"],
            }
        )

    return model_rows, case_rows


def write_csv(path: Path, rows: list[dict[str, object]]) -> None:
    if not rows:
        return
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0].keys()))
        writer.writeheader()
        for row in rows:
            writer.writerow(row)


def bool_symbol(value: object) -> str:
    if value is True:
        return "yes"
    if value is False:
        return "no"
    return "NA"


def write_markdown(path: Path, model_rows: list[dict[str, object]], case_rows: list[dict[str, object]]) -> None:
    pattern_counts: dict[str, int] = {}
    for row in model_rows:
        pattern_counts[str(row["pattern"])] = pattern_counts.get(str(row["pattern"]), 0) + 1

    lines = [
        "# Public-Data Reanalysis Pattern Summary",
        "",
        "Date: 2026-05-23",
        "",
        "Decision rules used for this summary:",
        "",
        "- Conventional rule: `CFI >= .90` and `RMSEA <= .08`.",
        "- Strict rule: `CFI >= .95` and `RMSEA <= .06`.",
        "- For WLSMV models, unscaled and scaled fit conclusions are both retained when available.",
        "- Case-level labels summarize the model-level pattern; case-specific cautions identify remaining source, cleaning, or warning limitations.",
        "",
        "## Pattern Counts",
        "",
        "| Pattern | Model count |",
        "|---|---:|",
    ]
    for pattern, count in sorted(pattern_counts.items()):
        lines.append(f"| `{pattern}` | {count} |")

    lines.extend(
        [
            "",
            "## Case-Level Summary",
            "",
            "| Case | Category | Models | Pattern | Conventional changes | Strict-only changes | Scaled/unscaled sensitive | Caution |",
            "|---|---:|---:|---|---:|---:|---:|---|",
        ]
    )
    for row in case_rows:
        lines.append(
            "| {case_id} | {category_band} | {n_models} | `{case_pattern}` | "
            "{n_conventional_changes} | {n_strict_only_changes} | {n_scaled_unscaled_sensitive} | {caution} |".format(
                **row
            )
        )

    lines.extend(
        [
            "",
            "## Model-Level Summary",
            "",
            "| Case | Model | Ordered fit basis | Continuous .90/.08 | Ordered .90/.08 | Ordered scaled .90/.08 | Continuous .95/.06 | Ordered .95/.06 | Pattern |",
            "|---|---|---|---|---|---|---|---|---|",
        ]
    )
    for row in model_rows:
        lines.append(
            "| {case_id} | {model} | {basis} | {c1} | {o1} | {os1} | {c2} | {o2} | `{pattern}` |".format(
                case_id=row["case_id"],
                model=row["model"],
                basis=row["ordered_fit_basis"],
                c1=bool_symbol(row["continuous_pass_090_080"]),
                o1=bool_symbol(row["ordered_pass_090_080"]),
                os1=bool_symbol(row["ordered_scaled_pass_090_080"]),
                c2=bool_symbol(row["continuous_pass_095_060"]),
                o2=bool_symbol(row["ordered_pass_095_060"]),
                pattern=row["pattern"],
            )
        )

    lines.extend(
        [
            "",
            "## Reading Notes",
            "",
            "- `C0004` is one article but three separate submodel datasets; count it as three model-level sensitivity checks, not three independent studies.",
            "- `P0002` is a stable lower-category contrast case; its retained five-item AGPS model is verified, but the method text says 5-point while the appendix and public data show three response categories.",
            "- `P0003` now applies the public Rmd's sample 2 cleaning rules; the remaining limitation is that the source `.Rds` object is not public, so the cleaned file is reconstructed from the public long-format CSV.",
            "- `P0005` shows why low-category indicators do not automatically produce conventional conclusion reversals; its main movement is at the stricter `.95/.06` rule.",
            "- `P0006` Study 2 retains a lavaan vcov warning, but diagnostics indicate a near-zero eigenvalue issue rather than nonconvergence or missing standard errors.",
            "- `P0008` is a useful conclusion-change case, but its WLSMV scaled RMSEA does not support the same pass conclusion. This should be discussed as fit-statistic interpretation sensitivity, not as a simple ordered-estimator win.",
        ]
    )
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> None:
    model_rows, case_rows = summarize()
    write_csv(OUTPUTS / "reanalysis_model_pattern_table.csv", model_rows)
    write_csv(OUTPUTS / "reanalysis_case_pattern_summary.csv", case_rows)
    write_markdown(OUTPUTS / "reanalysis_pattern_summary.md", model_rows, case_rows)
    print(f"Wrote {len(model_rows)} model rows and {len(case_rows)} case rows")


if __name__ == "__main__":
    main()
