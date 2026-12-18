# Writing Crisp Weekly RAG Status Reports for Leadership (Viết báo cáo trạng thái tuần RAG súc tích cho ban lãnh đạo)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-weekly-status-rag-reporting` | **License:** MIT

- **EN:** Produces concise, executive-ready weekly status reports using objective Red/Amber/Green (RAG) criteria, variance-to-plan tracking, top risks, and explicit leadership asks.
- **VI:** **Viết báo cáo trạng thái tuần RAG súc tích cho ban lãnh đạo** - Tạo báo cáo trạng thái hàng tuần chuẩn điều hành sử dụng tiêu chí Đỏ/Vàng/Xanh khách quan, theo dõi độ lệch kế hoạch, rủi ro hàng đầu và đề xuất hỗ trợ cụ thể từ lãnh đạo.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Writing Crisp Weekly RAG Status Reports for Leadership** (**Viết báo cáo trạng thái tuần RAG súc tích cho ban lãnh đạo**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Delivering weekly program or department updates to executives, sponsors, or steering committees.
- Replacing rambling 3-page status emails with a scannable 60-second executive brief.
- Preventing 'watermelon projects' (green on the outside, red on the inside) through objective RAG thresholds.

**Sample Prompts (EN / VI):**
- *"Use `prj-weekly-status-rag-reporting` to execute Writing Crisp Weekly RAG Status Reports for Leadership for my current project."*
- *"Áp dụng skill `prj-weekly-status-rag-reporting` (Viết báo cáo trạng thái tuần RAG súc tích cho ban lãnh đạo) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Writing Crisp Weekly RAG Status Reports for Leadership."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Lead with the headline (BLUF: Bottom Line Up Front): overall RAG status, why, and what decision or help is needed.
- Use objective criteria for Red, Amber, and Green - never let status be a subjective mood indicator.
- Every Amber or Red status must pair with a concrete Path-to-Green action plan and owner.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Project / Program Milestones** | Baseline target dates vs. current forecast dates for key milestones. |
| **Weekly Progress & Metrics** | Completed items, upcoming next-week priorities, and key KPIs. |
| **Active Risks & Blockers** | Top issues impacting schedule, budget, or scope. |
| **Leadership Asks** | Specific decisions, escalations, or unblocking actions needed from sponsors. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Project / Program Milestones": "<Baseline target dates vs. current forecast dates>",
  "Weekly Progress & Metrics": "<Completed items, upcoming next-week priorities, >",
  "Active Risks & Blockers": "<Top issues impacting schedule, budget, or scope.>",
  "Leadership Asks": "<Specific decisions, escalations, or unblocking a>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Determine Objective Overall and Track RAG Status
  - Score Schedule, Scope, and Budget/Resources against agreed thresholds: Green (on track, <5% variance), Amber (recoverable variance 5-15% or unmitigated High risk, Path-to-Green active), Red (>15% variance, missed critical milestone, or sponsor escalation required).
  - Set overall RAG equal to the worst dimension unless a documented mitigation keeps the critical path intact.

### Step 2: Write the 2-Sentence Executive Headline (BLUF)
  - Summarize overall health, the single biggest driver of status, and any status change from last week (e.g., 'Green -> Amber due to vendor API delay').
  - Highlight any immediate leadership decision required right at the top.

### Step 3: Summarize Wins, Next-Week Focus, and Milestone Table
  - List 3-5 concrete outcomes completed this week (outcomes, not busywork) and top 3 priorities for next week.
  - Include a compact 4-column Milestone Table: Milestone | Baseline Date | Forecast Date | Status.

### Step 4: Detail Blockers, Path-to-Green, and Escalation Asks
  - For every Amber/Red item, state Root Cause, Recovery Action, Owner, and Target Recovery Date.
  - Frame Leadership Asks as specific, actionable requests ('Approve $15k contractor bridge by Wednesday 5pm').

### Step 5: Enforce Length Discipline and Consistent Cadence
  - Trim prose to fit on one screen (250-400 words max) with scannable bullets.
  - Publish on the exact same day/time each week so executives know when to expect it.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Objective RAG Thresholds: Green = On plan (<5% slip); Amber = 5-15% slip / active recovery; Red = >15% slip / critical gate missed / escalation needed.
- Anti-Watermelon Rule: a project cannot be reported Green if any critical-path milestone is >5 business days behind or a High risk has no active mitigation.
- 60-Second Scan Rule: an executive must be able to read the headline, milestone table, and asks in under 60 seconds.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Reporting 'Green' for 8 weeks straight and suddenly flipping to 'Red' the day before launch (watermelon reporting).
- [!] Listing 20 minor tasks completed ('attended 4 meetings') instead of milestone outcomes.
- [!] Writing vague asks like 'Need leadership support on prioritization' without naming a concrete decision.

### Verification Checklist
- [ ] One-screen Weekly RAG Status Report (BLUF Headline, RAG Scorecard, Milestones, Wins/Next, Risks/Path-to-Green, Asks).
- [ ] Objective RAG Thresholds legend attached to the template.
- [ ] Path-to-Green recovery plan for any Amber/Red dimension.
- [ ] Consistent weekly publishing schedule.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-weekly-status-rag-reporting.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-weekly-status-rag-reporting` (Windows) or `~/.gemini/config/plugins/prj-weekly-status-rag-reporting` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-weekly-status-rag-reporting/` into `.agents/skills/prj-weekly-status-rag-reporting` or `.claude/skills/prj-weekly-status-rag-reporting`.

### Repository Layout / Cấu trúc tệp
```text
prj-weekly-status-rag-reporting/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-weekly-status-rag-reporting/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
