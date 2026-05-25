#!/usr/bin/env python3
"""Merge manual review decisions into the Study 1b language-audit output."""

from __future__ import annotations

import csv
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / "outputs/study1b_validity_language_audit.csv"
OUT = ROOT / "outputs/study1b_manual_review_decisions.csv"
SUMMARY = ROOT / "outputs/study1b_manual_review_summary.md"


DECISIONS: dict[str, tuple[str, str]] = {
    "WOS0004": (
        "confirmed_qualified_or_moderate_target_study_claim",
        'The current study says it "preliminarily validated" the scale, so the claim is relevant but qualified.',
    ),
    "WOS0007": (
        "confirmed_strong_target_study_claim",
        "The article states that CFA supported the four-factor structure and reports good fit criteria, while estimator reporting was incomplete.",
    ),
    "WOS0008": (
        "confirmed_strong_target_study_claim",
        "The article states that responses demonstrate structural validity; the case is relevant even though the public-data flag remains incomplete.",
    ),
    "WOS0011": (
        "confirmed_strong_target_study_claim",
        "The article states that it developed and validated the Chinese ESCAS and reports good model fit.",
    ),
    "WOS0018": (
        "confirmed_qualified_or_moderate_target_study_claim",
        "The claim about short scales being reliable and valid is relevant but phrased as a possibility suggested by psychometric indices.",
    ),
    "WOS0051": (
        "confirmed_qualified_or_moderate_target_study_claim",
        'The article says results confirm validity, but it also says "despite these shortcomings" and calls the measure promising.',
    ),
    "WOS0064": (
        "confirmed_strong_target_study_claim",
        "The article states that findings support reliability, validity, and a three-factor ADHD model.",
    ),
    "WOS0065": (
        "false_positive_not_target_study_validity_claim",
        'The flagged structural-validity sentence refers to prior work "in press"; the current article mainly extends diagnostic accuracy, invariance, and predictive evidence.',
    ),
    "WOS0082": (
        "confirmed_strong_target_study_claim",
        "Although the automated sentence came from background, the discussion states that the current outcomes add evidence that the SAED-3 RS has acceptable psychometric properties.",
    ),
    "WOS0087": (
        "confirmed_strong_target_study_claim",
        "The article states that CFA and reliability findings supported structural validity of the ISP-SS.",
    ),
    "WOS0113": (
        "confirmed_strong_target_study_claim",
        "The article states that findings supported a psychometrically adequate two-factor measurement model.",
    ),
    "WOS0114": (
        "confirmed_strong_target_study_claim",
        "The article states that the results support the original six-factor structure.",
    ),
    "WOS0124": (
        "confirmed_strong_target_study_claim",
        "The article states that CFA confirmed the EFA structure and strongly supported construct validity.",
    ),
    "WOS0129": (
        "confirmed_strong_target_study_claim",
        "The article states that the study developed and validated the CACS.",
    ),
    "WOS0131": (
        "confirmed_strong_target_study_claim",
        "The article states that it validated two test-anxiety scales and reports satisfactory fit indices.",
    ),
    "WOS0132": (
        "confirmed_strong_target_study_claim",
        "The article states that results confirmed the two-factor structure of the AMAS.",
    ),
    "WOS0136": (
        "confirmed_qualified_or_moderate_target_study_claim",
        "The article discusses workable psychometric properties in a low-income-country adaptation context, which is relevant but qualified.",
    ),
    "WOS0163": (
        "confirmed_strong_target_study_claim",
        "The article states that analyses demonstrate the scale is valid and reliable.",
    ),
    "WOS0165": (
        "confirmed_strong_target_study_claim",
        "The discussion states that CFA confirmed the four-factor structure and that the scale is reliable and valid.",
    ),
    "WOS0166": (
        "confirmed_strong_target_study_claim",
        "The discussion states that CFA supported a robust five-factor structure and that structural validity was confirmed.",
    ),
    "WOS0177": (
        "mixed_or_counter_claim_not_validity_inflation",
        "The article supports four learning-mode dimensions but rejects Kolb's bipolar learning-style structure; the language is mixed rather than inflated certainty.",
    ),
    "WOS0210": (
        "confirmed_strong_target_study_claim",
        "The article states that EFA, CFA, and reliability estimates confirmed validity and reliability of the instrument.",
    ),
    "WOS0223": (
        "confirmed_strong_target_study_claim",
        "The abstract/result framing states that the scale measures CSL reading ability as intended and yields consistent outcomes.",
    ),
    "WOS0246": (
        "confirmed_strong_target_study_claim",
        "The article states that fit indices confirm the orthogonal three-factor structure.",
    ),
    "WOS0251": (
        "confirmed_qualified_or_moderate_target_study_claim",
        "The article states that results are preliminary and shed light on validity and reliability evidence for SSI-SM scores.",
    ),
    "WOS0255": (
        "confirmed_strong_target_study_claim",
        "The article states that the adapted CCCS can be considered a valid instrument and confirms the factor structure.",
    ),
    "WOS0274": (
        "confirmed_strong_target_study_claim",
        "The article states that the developed scale is a valid and reliable measurement tool.",
    ),
    "WOS0275": (
        "confirmed_strong_target_study_claim",
        "The article states that the scale was valid and reliable and reports good/acceptable model fit.",
    ),
    "WOS0290": (
        "confirmed_strong_target_study_claim",
        "The article states that CFA evidence supports construct validity and confirms the one-factor structure.",
    ),
    "WOS0296": (
        "confirmed_strong_target_study_claim",
        "The article states that the scale had a valid and reliable structure.",
    ),
    "WOS0319": (
        "confirmed_strong_target_study_claim",
        "The article states that the data were compatible with the model and confirmed the three-factor structure.",
    ),
}


def read_csv(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def write_csv(path: Path, rows: list[dict[str, str]], fields: list[str]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)


def pct(n: int, d: int) -> str:
    return f"{(n / d * 100):.1f}%" if d else "NA"


def main() -> None:
    audit_rows = read_csv(AUDIT)
    strict_rows = [
        row
        for row in audit_rows
        if row["claim_calibration_flag"] == "partial_visibility_strong_claim_positive_fit"
    ]
    missing = sorted(set(DECISIONS) - {row["formal_id"] for row in strict_rows})
    extra = sorted({row["formal_id"] for row in strict_rows} - set(DECISIONS))
    if missing or extra:
        raise SystemExit(f"Manual decision mismatch. Missing={missing}; extra={extra}")

    out_rows: list[dict[str, str]] = []
    for row in strict_rows:
        category, reason = DECISIONS[row["formal_id"]]
        merged = dict(row)
        merged["manual_review_category"] = category
        merged["manual_review_reason"] = reason
        merged["manual_confirmed_strong_claim"] = "yes" if category == "confirmed_strong_target_study_claim" else "no"
        merged["manual_confirmed_relevant_claim"] = (
            "yes"
            if category
            in {
                "confirmed_strong_target_study_claim",
                "confirmed_qualified_or_moderate_target_study_claim",
            }
            else "no"
        )
        out_rows.append(merged)

    fields = list(out_rows[0].keys()) if out_rows else []
    write_csv(OUT, out_rows, fields)

    counts = Counter(row["manual_review_category"] for row in out_rows)
    total_denominator = len(audit_rows)
    lines = [
        "# Study 1b Manual Review Summary",
        "",
        f"Strict rule-based flags reviewed: **{len(out_rows)}**.",
        "",
        "| Manual category | Count | Percent of 107 |",
        "|---|---:|---:|",
    ]
    for key, value in counts.most_common():
        lines.append(f"| `{key}` | {value} | {pct(value, total_denominator)} |")
    lines.extend(
        [
            "",
            "## Conservative Manuscript Counts",
            "",
            f"- Manual-confirmed unqualified strong target-study claims: {counts['confirmed_strong_target_study_claim']}/107 = {pct(counts['confirmed_strong_target_study_claim'], total_denominator)}.",
            f"- Manual-confirmed relevant strong/qualified target-study claims: {counts['confirmed_strong_target_study_claim'] + counts['confirmed_qualified_or_moderate_target_study_claim']}/107 = {pct(counts['confirmed_strong_target_study_claim'] + counts['confirmed_qualified_or_moderate_target_study_claim'], total_denominator)}.",
            "- The strict automated count should be presented as a screening step, not as the final confirmed result.",
        ]
    )
    SUMMARY.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {OUT.relative_to(ROOT)}")
    print(f"Wrote {SUMMARY.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
