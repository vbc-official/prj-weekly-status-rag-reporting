#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="450"
SKILL_SLUG="prj-weekly-status-rag-reporting"
REPO_URL="https://github.com/vbc-official/prj-weekly-status-rag-reporting.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Project / Program Milestones" "Baseline target dates vs. current forecast dates for key milestones."
  printf '  - %s: %s\n' "Weekly Progress & Metrics" "Completed items, upcoming next-week priorities, and key KPIs."
  printf '  - %s: %s\n' "Active Risks & Blockers" "Top issues impacting schedule, budget, or scope."
  printf '  - %s: %s\n' "Leadership Asks" "Specific decisions, escalations, or unblocking actions needed from sponsors."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] One-screen Weekly RAG Status Report (BLUF Headline, RAG Scorecard, Milestones, Wins/Next, Risks/Path-to-Green, Asks)."
  printf '%s\n' "2. [ ] Objective RAG Thresholds legend attached to the template."
  printf '%s\n' "3. [ ] Path-to-Green recovery plan for any Amber/Red dimension."
  printf '%s\n' "4. [ ] Consistent weekly publishing schedule."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
