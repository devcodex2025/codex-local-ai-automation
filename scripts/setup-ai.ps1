$ErrorActionPreference = "Stop"

Write-Host "Creating .ai folder..."
New-Item -ItemType Directory -Force -Path ".ai" | Out-Null

if (!(Test-Path ".ai\ignore.txt")) {
@"
node_modules
.next
dist
build
.git
coverage
.vercel
.cache
.turbo
out
logs
*.log
*.png
*.jpg
*.jpeg
*.webp
*.gif
*.mp4
*.zip
package-lock.json
pnpm-lock.yaml
yarn.lock
bun.lockb
"@ | Set-Content ".ai\ignore.txt" -Encoding UTF8
}

if (!(Test-Path ".ai\prompt-template.md")) {
@"
You are a local context compressor for Codex.

Create a compact Codex-ready prompt from repository context.

Rules:
- Max 1500 tokens unless required.
- Include only relevant files.
- Do not include full code unless necessary.
- Remove noise.
- Keep output compact.

Output:
Task:
...

Relevant context:
...

Scope:
...

Constraints:
- minimal diff
- no unrelated refactor
- no dependency changes unless required

Expected output from Codex:
- changed files
- summary
- tests run
"@ | Set-Content ".ai\prompt-template.md" -Encoding UTF8
}

if (!(Test-Path "AGENTS.md")) {
@"
# AGENTS.md

Optimize for minimal token usage, minimal file changes, minimal execution time, and correctness.

Rules:
- Make minimal diffs.
- Do not refactor unrelated code.
- Do not scan unrelated folders unless required.
- Do not add dependencies unless necessary.
- Preserve existing architecture and style.
- Keep responses compact.

Output:
- changed files
- short summary
- tests run or manual verification
"@ | Set-Content "AGENTS.md" -Encoding UTF8
}

Write-Host "Done. AI automation files are ready."
