#!/usr/bin/env python3
"""Python runner and input validator for prj-weekly-status-rag-reporting."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "450",
  "slug": "prj-weekly-status-rag-reporting",
  "title": "Writing Crisp Weekly RAG Status Reports for Leadership",
  "description": "Produces concise, executive-ready weekly status reports using objective Red/Amber/Green (RAG) criteria, variance-to-plan tracking, top risks, and explicit leadership asks.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Project / Program Milestones",
      "detail": "Baseline target dates vs. current forecast dates for key milestones."
    },
    {
      "field": "Weekly Progress & Metrics",
      "detail": "Completed items, upcoming next-week priorities, and key KPIs."
    },
    {
      "field": "Active Risks & Blockers",
      "detail": "Top issues impacting schedule, budget, or scope."
    },
    {
      "field": "Leadership Asks",
      "detail": "Specific decisions, escalations, or unblocking actions needed from sponsors."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Determine Objective Overall and Track RAG Status",
      "actions": [
        "Score Schedule, Scope, and Budget/Resources against agreed thresholds: Green (on track, <5% variance), Amber (recoverable variance 5-15% or unmitigated High risk, Path-to-Green active), Red (>15% variance, missed critical milestone, or sponsor escalation required).",
        "Set overall RAG equal to the worst dimension unless a documented mitigation keeps the critical path intact."
      ]
    },
    {
      "stepTitle": "Write the 2-Sentence Executive Headline (BLUF)",
      "actions": [
        "Summarize overall health, the single biggest driver of status, and any status change from last week (e.g., 'Green -> Amber due to vendor API delay').",
        "Highlight any immediate leadership decision required right at the top."
      ]
    },
    {
      "stepTitle": "Summarize Wins, Next-Week Focus, and Milestone Table",
      "actions": [
        "List 3-5 concrete outcomes completed this week (outcomes, not busywork) and top 3 priorities for next week.",
        "Include a compact 4-column Milestone Table: Milestone | Baseline Date | Forecast Date | Status."
      ]
    },
    {
      "stepTitle": "Detail Blockers, Path-to-Green, and Escalation Asks",
      "actions": [
        "For every Amber/Red item, state Root Cause, Recovery Action, Owner, and Target Recovery Date.",
        "Frame Leadership Asks as specific, actionable requests ('Approve $15k contractor bridge by Wednesday 5pm')."
      ]
    },
    {
      "stepTitle": "Enforce Length Discipline and Consistent Cadence",
      "actions": [
        "Trim prose to fit on one screen (250-400 words max) with scannable bullets.",
        "Publish on the exact same day/time each week so executives know when to expect it."
      ]
    }
  ],
  "rules": [
    "Objective RAG Thresholds: Green = On plan (<5% slip); Amber = 5-15% slip / active recovery; Red = >15% slip / critical gate missed / escalation needed.",
    "Anti-Watermelon Rule: a project cannot be reported Green if any critical-path milestone is >5 business days behind or a High risk has no active mitigation.",
    "60-Second Scan Rule: an executive must be able to read the headline, milestone table, and asks in under 60 seconds."
  ],
  "pitfalls": [
    "Reporting 'Green' for 8 weeks straight and suddenly flipping to 'Red' the day before launch (watermelon reporting).",
    "Listing 20 minor tasks completed ('attended 4 meetings') instead of milestone outcomes.",
    "Writing vague asks like 'Need leadership support on prioritization' without naming a concrete decision."
  ],
  "checklist": [
    "One-screen Weekly RAG Status Report (BLUF Headline, RAG Scorecard, Milestones, Wins/Next, Risks/Path-to-Green, Asks).",
    "Objective RAG Thresholds legend attached to the template.",
    "Path-to-Green recovery plan for any Amber/Red dimension.",
    "Consistent weekly publishing schedule."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
