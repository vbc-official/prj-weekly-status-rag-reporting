import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
