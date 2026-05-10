param(
  [string]$Task,
  [string]$Model = "qwen2.5-coder:7b",
  [int]$MaxFiles = 80,
  [int]$MaxFileChars = 12000
)

$ErrorActionPreference = "Stop"

if (-not $Task) {
  $Task = Read-Host "Describe the task for Codex"
}

if (!(Get-Command ollama -ErrorAction SilentlyContinue)) {
  Write-Error "Ollama CLI was not found. Install Ollama first: https://ollama.com/download"
}

New-Item -ItemType Directory -Force -Path ".ai" | Out-Null

$IgnorePath = ".ai\ignore.txt"
$TemplatePath = ".ai\prompt-template.md"
$OutputPath = ".ai\codex-prompt.md"
$RawContextPath = ".ai\raw-context.tmp.md"

$IgnorePatterns = @()
if (Test-Path $IgnorePath) {
  $IgnorePatterns = Get-Content $IgnorePath | Where-Object { $_ -and -not $_.StartsWith("#") }
}

function Test-Ignored($Path) {
  foreach ($pattern in $IgnorePatterns) {
    $escaped = [regex]::Escape($pattern).Replace("\*", ".*")
    if ($Path -match $escaped) { return $true }
  }
  return $false
}

$Extensions = @(".ts", ".tsx", ".js", ".jsx", ".json", ".md", ".css", ".scss", ".html", ".py", ".ps1", ".yml", ".yaml", ".env.example")

$Files = Get-ChildItem -Recurse -File |
  Where-Object {
    -not (Test-Ignored $_.FullName) -and
    ($Extensions -contains $_.Extension -or $_.Name -eq "AGENTS.md")
  } |
  Sort-Object FullName |
  Select-Object -First $MaxFiles

$Context = "# Repository context`n`nTask: $Task`n`n"

foreach ($file in $Files) {
  $relative = Resolve-Path -Relative $file.FullName
  try {
    $content = Get-Content $file.FullName -Raw -ErrorAction Stop
    if ($content.Length -gt $MaxFileChars) {
      $content = $content.Substring(0, $MaxFileChars) + "`n...[TRUNCATED]"
    }
    $Context += "`n--- FILE: $relative ---`n$content`n"
  } catch {
    $Context += "`n--- FILE: $relative ---`n[Could not read file]`n"
  }
}

$Context | Set-Content $RawContextPath -Encoding UTF8

$Template = ""
if (Test-Path $TemplatePath) {
  $Template = Get-Content $TemplatePath -Raw
} else {
  $Template = "Compress this repository context into a Codex-ready prompt."
}

$LocalPrompt = @"
$Template

User task:
$Task

Repository context:
$Context
"@

Write-Host "Compressing context with Ollama model: $Model"
$LocalPrompt | ollama run $Model | Set-Content $OutputPath -Encoding UTF8

Write-Host "Created $OutputPath"
Write-Host "Raw context saved to $RawContextPath"
