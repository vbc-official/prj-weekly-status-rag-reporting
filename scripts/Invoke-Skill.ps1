<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-weekly-status-rag-reporting.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-weekly-status-rag-reporting'
)

$ErrorActionPreference = 'Stop'
$SkillId = '450'
$SkillSlug = 'prj-weekly-status-rag-reporting'
$RepoUrl = 'https://github.com/vbc-official/prj-weekly-status-rag-reporting.git'

$RequiredInputs = @(
    @{ Field = 'Project / Program Milestones'; Detail = 'Baseline target dates vs. current forecast dates for key milestones.' },
    @{ Field = 'Weekly Progress & Metrics'; Detail = 'Completed items, upcoming next-week priorities, and key KPIs.' },
    @{ Field = 'Active Risks & Blockers'; Detail = 'Top issues impacting schedule, budget, or scope.' },
    @{ Field = 'Leadership Asks'; Detail = 'Specific decisions, escalations, or unblocking actions needed from sponsors.' }
)
$Checklist = @(
    'One-screen Weekly RAG Status Report (BLUF Headline, RAG Scorecard, Milestones, Wins/Next, Risks/Path-to-Green, Asks).',
    'Objective RAG Thresholds legend attached to the template.',
    'Path-to-Green recovery plan for any Amber/Red dimension.',
    'Consistent weekly publishing schedule.'
)

$WorkflowSteps = @(
    @{ Step = 'Determine Objective Overall and Track RAG Status'; Actions = @('Score Schedule, Scope, and Budget/Resources against agreed thresholds: Green (on track, <5% variance), Amber (recoverable variance 5-15% or unmitigated High risk, Path-to-Green active), Red (>15% variance, missed critical milestone, or sponsor escalation required).', 'Set overall RAG equal to the worst dimension unless a documented mitigation keeps the critical path intact.') },
    @{ Step = 'Write the 2-Sentence Executive Headline (BLUF)'; Actions = @('Summarize overall health, the single biggest driver of status, and any status change from last week (e.g., ''Green -> Amber due to vendor API delay'').', 'Highlight any immediate leadership decision required right at the top.') },
    @{ Step = 'Summarize Wins, Next-Week Focus, and Milestone Table'; Actions = @('List 3-5 concrete outcomes completed this week (outcomes, not busywork) and top 3 priorities for next week.', 'Include a compact 4-column Milestone Table: Milestone | Baseline Date | Forecast Date | Status.') },
    @{ Step = 'Detail Blockers, Path-to-Green, and Escalation Asks'; Actions = @('For every Amber/Red item, state Root Cause, Recovery Action, Owner, and Target Recovery Date.', 'Frame Leadership Asks as specific, actionable requests (''Approve $15k contractor bridge by Wednesday 5pm'').') },
    @{ Step = 'Enforce Length Discipline and Consistent Cadence'; Actions = @('Trim prose to fit on one screen (250-400 words max) with scannable bullets.', 'Publish on the exact same day/time each week so executives know when to expect it.') }
)
$Rules = @(
    'Objective RAG Thresholds: Green = On plan (<5% slip); Amber = 5-15% slip / active recovery; Red = >15% slip / critical gate missed / escalation needed.',
    'Anti-Watermelon Rule: a project cannot be reported Green if any critical-path milestone is >5 business days behind or a High risk has no active mitigation.',
    '60-Second Scan Rule: an executive must be able to read the headline, milestone table, and asks in under 60 seconds.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Writing Crisp Weekly RAG Status Reports for Leadership'
            Category = 'Operations, Projects & Leadership'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
