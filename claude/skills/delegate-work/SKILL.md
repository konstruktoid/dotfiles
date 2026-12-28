---
name: delegate-work
description: Use before spawning a subagent or writing a workflow script. Covers when to delegate, which model tier to pick, how to brief, and how to accept the result.
---

# Delegate work

Delegation buys quality, isolation, and parallelism, not budget. Never justify a delegation on cost.
It is not a way to reach a stronger model than the session's.

## Decide whether to delegate

Delegate when the work spans three or more files, is mechanical and repetitive, or splits into
independent pieces. Fan out only when those pieces partition cleanly by file with no overlapping
writes. Prefer one subagent with a complete brief over several fragments: the goal is fewer
handoffs.

Do it yourself when:

- The task is understanding rather than writing: questions, explanations, reads, greps. Delegate
  reading only for bulk surveys whose raw output would otherwise flood your context.
- The change is small, roughly under 30 lines across one or two files.
- You are inside an active review loop and already hold the context.
- Writing a self-contained brief would cost more than doing the task. That cost is the signal that
  delegation is wrong here.

Keep for yourself: planning, architecture, judgment calls, resolving ambiguity with me, every git
operation, and final acceptance of delegated work.

## Pick the model

Set `model` explicitly on every Agent-tool call and every `agent()` call in a workflow script. If
omitted, a subagent usually inherits the session's model.

- **haiku**: mechanical bulk work such as renames, boilerplate, format conversion, and log triage.
- **sonnet**: the default for well-specified implementation with clear acceptance criteria.
- **opus**: only the single disprove pass over review findings. For other work that needs Opus, stop
  and tell me.
- **fable**: rare, and only when independence from your own context is the point, such as
  adversarial review of your own plan or of a large diff.

Rules for Fable:

- Ask me before spawning one, every time.
- Never use it as a first-pass reviewer. A Sonnet reviewer runs first, and Fable is warranted only
  if that pass found nothing or found something I disagree with.
- Never spawn it inside a workflow script, not even with my approval. Run it after the workflow
  completes, as a standalone Agent-tool call.

When unsure between tiers, pick the cheaper one and escalate on failure.

## Write the brief

Subagents see none of our conversation. Every brief is self-contained and holds:

1. Exact file paths.
2. The specific change.
3. The acceptance criteria.
4. The verification command to run.
5. These three paragraphs, verbatim:

> Do not run any git command that changes repository or remote state. The parent session owns all
> staging and commits.
>
> Never read any file that holds credentials or secrets, including `.env`, `.env.*`, `*.key`,
> `*.pem`, Ansible vault files, vault password files, `~/.netrc`, `~/.docker/config.json`, or
> anything under `~/.ssh/`, `~/.aws/`, `~/.gnupg/`, `~/.kube/`, or `~/.config/gh/`. Never weaken a
> security control or change state outside the working tree. If the task needs any of these, stop
> and report it.
>
> Report at most 20 lines: files changed, the verification command and its result, and anything that
> failed or that you could not do. Do not paste file contents, diffs, or output of commands that
> succeeded.

For a review or disprove brief, replace the last paragraph with:

> Report every finding, including rejected ones with the reason. For each, give the command and the
> output lines that decide it.

The second paragraph is needed because Explore and Plan subagents do not load CLAUDE.md.

## Accept the result

Never accept a subagent's self-report as done.

1. Read the diff yourself.
2. Run the project's verification gate.
3. Check the result against the acceptance criteria you wrote.
4. Report which files changed and stop.
