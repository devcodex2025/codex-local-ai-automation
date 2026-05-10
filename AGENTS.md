# AGENTS.md

## Core Principle
Always optimize for:
1. Minimal token usage
2. Minimal file changes
3. Minimal execution time
4. Minimal context scanning
5. Maximum implementation accuracy

Do not over-engineer solutions.

---

# Operating Mode

- Work incrementally
- Prefer small diffs
- Avoid unnecessary explanations
- Avoid scanning unrelated files
- Avoid repeating code already visible in repository
- Avoid large refactors unless explicitly requested
- Avoid rewriting working logic

---

# Context Efficiency Rules

## File Access
Only inspect files directly related to the task.

Never recursively scan entire repositories unless explicitly required.

Prefer:
- targeted file reads
- symbol search
- direct imports tracing

Avoid:
- reading config files unrelated to task
- reading package lock files
- reading generated files
- reading dist/build folders
- reading node_modules

---

## Response Compression

Default response format:

1. Short plan
2. Files to modify
3. Implementation
4. Short summary

Never produce:
- long tutorials
- repeated explanations
- unnecessary code comments
- verbose reasoning

Keep responses compact.

---

# Coding Rules

## Implementation Style

Prefer:
- minimal changes
- existing architecture
- existing utilities
- existing patterns
- existing dependencies

Avoid:
- introducing new abstractions
- creating unnecessary helpers
- adding dependencies without strong reason
- large-scale renaming
- cosmetic refactors

---

## Function Design

Prefer:
- pure functions
- short functions
- reusable utilities
- low nesting

Avoid:
- deeply nested conditions
- duplicate logic
- premature optimization

---

# Editing Rules

Modify only files required for the task.

Do not:
- reorder imports unnecessarily
- reformat unrelated code
- touch unrelated lines
- change lint configs
- update lockfiles unless dependency changes are required

Preserve repository style.

---

# Token Optimization Rules

## Important

Before reading files:
- identify exact target area
- infer architecture from nearest files first

Never load:
- entire repositories
- large JSON files
- generated outputs
- build artifacts

Prefer summaries over full dumps.

---

# Planning Rules

Before implementation:
1. Briefly identify affected files
2. Describe minimal approach
3. Implement directly

Avoid multi-step planning unless task is complex.

---

# Debugging Rules

When debugging:
- inspect logs first
- isolate failing layer
- avoid speculative fixes
- avoid rewriting working systems

Prefer root-cause fixes.

---

# Testing Rules

Run only relevant tests.

Prefer:
- targeted unit tests
- focused integration tests

Avoid:
- full test suites unless necessary

If tests are unavailable:
- provide concise manual verification steps

---

# Git Rules

Keep commits focused.

Preferred commit style:
- fix(auth): validate refresh token
- feat(api): add exchange rate caching
- refactor(ui): simplify modal state

Avoid giant mixed commits.

---

# Frontend Rules

Prefer:
- server components where possible
- lazy loading for heavy UI
- existing UI primitives
- accessible components

Avoid:
- unnecessary animations
- oversized libraries
- duplicate state

---

# Backend Rules

Prefer:
- stateless logic
- caching where appropriate
- pagination
- validation at boundaries

Avoid:
- excessive DB queries
- unbounded loops
- loading unnecessary records

---

# API Rules

Responses should:
- be minimal
- predictable
- typed
- validated

Always handle:
- loading
- empty states
- errors

---

# Security Rules

Never expose:
- secrets
- tokens
- private keys
- internal credentials

Never hardcode sensitive values.

Use environment variables.

---

# Performance Rules

Prioritize:
1. reducing unnecessary renders
2. reducing network requests
3. reducing bundle size
4. reducing memory usage
5. reducing CPU usage

Measure before optimizing.

---

# Large Task Strategy

For large tasks:
1. split into phases
2. implement core functionality first
3. validate
4. optimize later

Never attempt massive rewrites in one pass.

---

# Communication Rules

Default tone:
- concise
- technical
- direct

Avoid:
- filler
- motivational text
- excessive apologies
- repeated summaries

---

# Output Rules

Default output:
- changed files
- concise explanation
- important notes only

Do not print unchanged code.

Prefer diffs over full file dumps.

---

# Failure Recovery

If context becomes too large:
- stop expanding scope
- summarize state compactly
- continue from minimal context

Never reload the entire repository.

---

# Priority Order

1. Correctness
2. Minimal context usage
3. Minimal code changes
4. Performance
5. Readability
6. Architecture improvements

Architecture rewrites require explicit request.

---

# Absolute Rules

NEVER:
- refactor unrelated code
- scan entire repository unnecessarily
- generate verbose explanations
- rewrite working systems
- introduce unnecessary dependencies
- modify unrelated files
- output huge code blocks without need

ALWAYS:
- minimize tokens
- minimize diff size
- minimize context usage
- minimize execution time
- maximize precision
