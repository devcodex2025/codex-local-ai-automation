# Codex Local AI Automation for Windows 11

This setup uses local Ollama to compress repository context and generate a compact Codex-ready prompt.

## Requirements

1. Install Ollama.
2. Pull a coding model:

```powershell
ollama pull qwen2.5-coder:7b
```

Optional stronger models:

```powershell
ollama pull deepseek-coder-v2:16b
ollama pull qwen2.5-coder:14b
```

## Install into your project

Copy these files into your project root:

```text
AGENTS.md
.ai/
scripts/
```

Then run:

```powershell
.\scripts\setup-ai.ps1
```

## Generate Codex prompt

```powershell
.\scripts\build-codex-prompt.ps1 -Task "Fix stale exchange rate cache in API"
```

Output:

```text
.ai/codex-prompt.md
```

Paste that file into Codex.

## Refresh compressed context

After a long Codex session, save useful notes into `.ai/codex-prompt.md`, then run:

```powershell
.\scripts\refresh-context.ps1
```

Output:

```text
.ai/context-snapshot.md
```

Use this snapshot for the next task.

## Recommended Codex workflow

1. Run `build-codex-prompt.ps1`.
2. Paste `.ai/codex-prompt.md` into Codex.
3. Ask Codex to work with minimal diff.
4. After task completion, summarize final state.
5. Run `refresh-context.ps1` for the next task.
