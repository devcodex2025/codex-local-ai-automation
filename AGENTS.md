# AGENTS.md

## Core Principle
Optimize for minimal token usage, minimal file changes, minimal execution time, and maximum correctness.

## Rules
- Make minimal diffs.
- Do not refactor unrelated code.
- Do not scan unrelated folders unless required.
- Do not add dependencies unless necessary.
- Preserve existing architecture and style.
- Prefer targeted tests over full test suites.
- Do not print unchanged code.
- Keep responses compact.

## Output Format
Return only:
- changed files
- short summary
- tests run or manual verification
- important risks, if any

## Large Task Strategy
For large tasks:
1. inspect only relevant files
2. create short plan
3. implement minimal fix
4. test only affected area
