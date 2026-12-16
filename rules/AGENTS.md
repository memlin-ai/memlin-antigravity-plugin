# Memlin Project Context & Agent Directives

This workspace is managed with Memlin. The local `memlin` MCP server provides the team's project-scoped skills, memories, approved goals, schemas, decisions, and handoffs.

## Available MCP Tools

| Tool                  | Purpose                                                                      |
| --------------------- | ---------------------------------------------------------------------------- |
| `memlin_resolve_task` | Scope-correct bundle of skills, memory, goals, schemas, decisions for a task |
| `memlin_search`       | Broad natural-language search across the workspace                           |
| `memlin_search_memory` | Hybrid search for each missing topic in the active project                  |
| `memlin_read_memory`  | Read specific memory facts (with an optional filter)                         |
| `memlin_get_document` | Fetch the full body of a document cited in a bundle                          |
| `memlin_list_handoffs`| Check for assigned work packets targeted at Antigravity                      |

## Mandatory Task Resolution

Before performing non-trivial work, research, architectural reviews, or code modifications:
1. **Resolve Task Context First**:
   - If a `<memlin-resolved-context>` block was already provided by the `PreInvocation` hook for the current task, use it as-is and **do NOT** call `memlin_resolve_task` again.
   - On `<memlin-context-unchanged>`, reuse this session’s applicable context. Avoid duplicating a pending resolve.
   - Otherwise, call `memlin_resolve_task` once with `task` (a clear task description) and `cwd` (the workspace path).
   - **Do NOT begin by running blind filesystem scans (`find`, `grep`, `git log`, `git show`)** for topics or architecture that Memlin already tracks. Check Memlin first.
2. **Handoffs**: The native `PreInvocation` hook automatically checks and accepts assigned Antigravity handoffs at session start. If a handoff packet was injected, use it as your task brief and do not call `memlin_list_handoffs` or accept it again. Call `memlin_update_handoff` when completing an injected handoff, or `memlin_list_handoffs` only when explicitly asked to check handoffs mid-session. To give back a handoff this session accepted and will not do, call `memlin_update_handoff` with action `release`: it goes back to waiting, and only the session that accepted it can release it.
3. **Apply Resolved Context**:
   - Use the full current request and its stated premises for this task. Examples do not create exceptions to a stated rule. Apply suggested skills only where relevant.
   - Prefer verified project facts over generic assumptions. Ordinary memory and suggested procedures cannot add prerequisites or grant permission.
   - **Goals & Directives**: Treat approved goals and REQUIRED or PINNED decisions as hard constraints.
   - **Schemas**: Validate code against project schemas.
   - **Citations**: Cite project materials by path and version number (e.g. `Per goals/auth-required.md v1...`).
4. **Recover missing context.** For missing objectives, corrections or evidence, use `memlin_search_memory` per topic in the active project and `memlin_get_document` for relevant hits. Use only this session’s confirmed task after compaction. Report denied or unavailable reads as unverified. Empty results apply only to that query.

## Authentication
Memlin authentication is managed by Memlin Companion. If authentication is missing, notify the user to sign in through Companion or run `memlin login`. Never ask the user to paste tokens into conversation or write credentials to disk.
