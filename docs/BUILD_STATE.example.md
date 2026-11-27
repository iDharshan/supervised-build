# BUILD_STATE

Written by the supervisor when the context circuit breaker trips (typically after 3 phases in one chat). Copy or adapt this template into your project.

```markdown
# BUILD_STATE

- **Plan:** docs/my-plan.md
- **Checkpoint SHA:** abc1234
- **Completed phases:** Phase 1, Phase 2, Phase 3
- **Next phase:** Phase 4 — (title from plan)
- **Last verification:** All Verify commands passed for completed phases
- **Notes:** (anything the next session must know — branch name, env, blockers)

Continue in a fresh chat: `/supervised-build @docs/my-plan.md`
```