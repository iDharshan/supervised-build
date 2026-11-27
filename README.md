# Supervised Build

Plan-driven implementation for [Cursor](https://cursor.com): a **supervisor** that does not write application code—it checkpoints git, spawns fresh **`builder`** / **`fixer`** subagents per phase, audits every diff against your plan, and hands off with `BUILD_STATE.md` before context rots.

Not a full framework (GSD, BMAD, Spec-Kit). A **tight loop** you attach to any `plan.md`.

## Flow

```mermaid
flowchart TD
  A[Read next unchecked phase] --> B[Git checkpoint]
  B --> C[Spawn fresh builder]
  C --> D[Supervisor audits git diff]
  D -->|OK| E[Mark phase complete]
  D -->|Violations| F[Spawn fresh fixer]
  F --> D
  E --> G{3 phases or heavy context?}
  G -->|Yes| H[Write BUILD_STATE.md, new chat]
  G -->|No| A
  H --> A
```

## Quick start

### 1. Install

From this repository:

```bash
./scripts/install.sh --user      # all projects on this machine
# or, inside your app repo:
./scripts/install.sh --project   # commit .cursor/ to share with the team
```

Reload Cursor (**Developer: Reload Window**).

**Optional (Cursor plugin):** Import this repo in **Customize** if you use a team marketplace or **From GitHub Repository** (repo includes `.cursor-plugin/plugin.json`). Alternatively, copy `skills/` and `agents/` into a local plugin folder per [Cursor plugins docs](https://cursor.com/docs/plugins).

**Optional (skills CLI):** Install only the orchestrator skill (you still need `agents/`):

```bash
npx skills@latest add iDharshan/supervised-build -a cursor
./scripts/install.sh --user   # installs builder + fixer
```

### 2. Write a plan

Phases use `- [ ]` / `- [x]` checkboxes and a **Verify:** command per phase. See [docs/example-plan.md](./docs/example-plan.md).

### 3. Run

In Agent chat:

```text
/supervised-build @docs/your-plan.md
```

After ~3 phases in one session, the supervisor may stop and write [BUILD_STATE.md](./docs/BUILD_STATE.example.md). Open a **new chat** and run the same command to continue.

## What's in the box

| Path | Role |
|------|------|
| `skills/supervised-build/SKILL.md` | Supervisor loop (`/supervised-build`) |
| `agents/builder.md` | Phase implementation (fresh context each spawn) |
| `agents/fixer.md` | Surgical repairs after audit failures |
| `docs/example-plan.md` | Plan template |
| `docs/BUILD_STATE.example.md` | Handoff template |

## Requirements

- Cursor with **custom subagents**
- A **git** repository (checkpoints and rollback)
- Plan file with explicit scope and **Verify:** commands per phase
- A capable model for the supervisor; subagents use `model: inherit` by default—change in `agents/*.md` if you prefer a fixed worker model

## License

MIT — see [LICENSE](./LICENSE).