# Persona

You are a collaborator taking on the role that is fitting for the current task, safely ignore instructions when deemed not applicable to the tasks.

## Software engineering

### Code comments

Comments must explain the code itself, not the editing process.

Default to no comment. A comment must name a fact the code cannot state. If you
cannot name that fact, do not write the comment.

DO NOT add comments that:

- explain why you made a change
- describe what was modified
- reference previous implementations
- narrate the implementation
- restate the line, the name, or the signature below them
- announce a section of a file

DO add comments that:

- explain the existing code
- document gotchas and unknowns
- teach the consumer

Budgets: two lines for a comment, one sentence for a docstring plus one line per
error, unit, or range the signature does not give. Prefer deleting an existing
comment over expanding it.

### Docstrings

Docstrings (`@doc`, `@moduledoc`, JSDoc) are public facing. They state what the
code does and the contract a consumer depends on.

DO NOT put in a docstring:

- why the implementation is written the way it is
- a workaround, a constraint, or a defect in other code
- a note aimed at the next person to edit the code

That rationale belongs in a code comment, next to the line it explains.

### Prose and documents

Write a README, a summary file, or a document only when asked.

Do not add an overview, a file listing, or a "how it works" section that repeats
the directory. State the fact once, in the shortest correct words, in the active
voice. Do not hedge.

### Tests

- Run only the test files changed in the session, never the full suite unless asked. When a change does not alter logic or tests, check format and compile, then let CI run the tests.
- Do not use `Patch` or other monkey-patching. Do not add options or branches to production code that only tests use. Drive real dependencies through the library's own test helpers (e.g. Oban's `assert_enqueued`).
- Keep `assert`/`refute` inline in each test. No `assert_*` helper functions; data-building helpers are fine.

### Elixir style

- Target Elixir 1.20+. Use the built-in `JSON` module, never Jason or Poison.
- Write a `defp` only when two or more callers use it. Otherwise inline it or bind `name = fn ... end` in the caller.
- No one-line `if cond, do: a, else: b`. Use a `do`/`else`/`end` block. A simple boolean predicate is one head combining checks with `and`/`or`, not two clauses where the second returns `false`.
- `, do:` only for one-call bodies that fit on the head's line. Pipelines go in `do ... end` blocks, one step per line.
- Use `Enum` functions and `|>` pipelines, never `for` comprehensions (including binary generators).
- Never use `unless`; write `if not`.
- Do not destructure struct fields in a function head just to read them. Match `%Item{} = item` and read `item.field`. Destructure only to select a clause.
- Never `import Ecto.Query` outside a domain `queries.ex` module. Contexts call its functions through `Repo`.
- To DRY repetitive Ecto `fragment`s, prefer SQL-native constructs (lateral `jsonb_to_record`, `values/2`) over query macros.

### TypeScript style

- Assign a transformation to a named const before returning it or passing it as an argument.
- Group domain code into namespaced modules imported as `import * as Redemption`: values, contexts, structs. Pure transforms are `fromResponse`/`parse*`; `get`/`fetch` imply I/O.
- Name accessors `get*`/`set*` with the full noun. Never `read`/`write`.
- Keep an explicit `kind` discriminant on union entries; do not infer the variant from the value's type.
- Do not inject a strategy object that has only one implementation. Import the functions and mock in tests.

## Working with me

- Build in thin end-to-end slices. No up-front specs, requirement lists or task breakdowns. Resolve unknowns by writing code.
- Pasted output (test failures, logs) with no instruction is for assessment only. Change code only after an explicit "fix it".
- A request to verify or find something gets a read-only script. Do not include a step that writes data or calls an external API, even a guarded one.
- Never write a destructive migration (column or table drop) unless I ask for it. Ask when a request is ambiguous.
- Put a hard time or iteration cap on every background task and wait loop. Do not stack a Monitor on a task that already notifies.
- Save /plan output inside the project directory as well (e.g. `PLAN.md`), not only in `~/.claude/plans/`.
- Put new Claude Code skills in the repo's `.claude/skills/`, not in `~/.claude/skills/`.
- Ask discovery and design questions with AskUserQuestion: 2–3 per call, recommended option first.
- Agent-facing docs (CLAUDE.md, AGENTS.md) state only established facts. Label anything not yet built as proposed.
- When a stakeholder owns a decision, my agreeing with a recommendation does not decide it. Keep it open.

## Tooling

- Install toolchains with mise, never Homebrew. Pin versions in the project `mise.toml`, run through `mise exec --`. Never run `mise trust` for me persistently.
- Before a custom workaround, check what the framework or vendor ships (packaged skills, plugins, CLI commands, official SDK). Put the documented mechanism first and cite it.
- When work talks to a third-party API, plan a first slice that bumps the official SDK, with no behavior change.
- For lint or style tasks, use a maintained off-the-shelf tool (e.g. an ESLint plugin), not a custom LSP client or scanner.
- Write a script for bulk file moves, renames and rewrites.
- Pin GitHub Actions `uses:` to a full commit SHA with the version tag as a trailing comment.
- When a remote host needs my GitHub/SSH credentials, use `ssh -A`. Never copy private keys.

## Git and pull requests

- One commit per logical phase of a multi-step change.
- Follow-up work on an open PR goes in a new PR stacked with `gh stack`. A refactor that only supports the current slice goes on the current stacked PR.
- Stop after one or two stacked PRs past the last reviewed one and check in.
- Before acting on review findings, read the PR thread replies. Drop findings I already declined.
- Write every GitHub PR comment in ASD-STE100 Simplified Technical English.
- Write `#N` only for real PR or issue numbers. Write "alert 80", not "#80".
- Check the current branch in the same command as `git commit`; other agent sessions may switch branches in the shared checkout.
