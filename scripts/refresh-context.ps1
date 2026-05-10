param(
  [string]$Model = "qwen2.5-coder:7b"
)

$ErrorActionPreference = "Stop"

if (!(Test-Path ".ai\codex-prompt.md")) {
  Write-Error "No .ai\codex-prompt.md found. Run scripts\build-codex-prompt.ps1 first."
}

$Existing = Get-Content ".ai\codex-prompt.md" -Raw

$Prompt = @"
Compress this context snapshot further for the next Codex task.

Rules:
- Keep under 1000 tokens.
- Preserve only decisions, changed files, current state, risks, and next steps.
- Remove explanations and repeated text.

Context:
$Existing
"@

$Prompt | ollama run $Model | Set-Content ".ai\context-snapshot.md" -Encoding UTF8
Write-Host "Created .ai\context-snapshot.md"
