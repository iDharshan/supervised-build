# Example plan — supervised-build demo

Use this as a template. Each phase must have scope, checkboxes, and a `Verify:` command the supervisor can enforce.

## Phase 1 — Scaffold

- [ ] Create `src/greet.ts` exporting `greet(name: string): string` that returns `Hello, ${name}!`.
- [ ] Create `src/greet.test.ts` with one test for `greet("world")`.

**Verify:** `npm test -- --testPathPattern=greet` (or your project's equivalent)

## Phase 2 — Edge case

- [ ] Update `greet` to trim surrounding whitespace on `name`.
- [ ] Add a test for leading/trailing spaces.

**Verify:** `npm test -- --testPathPattern=greet`

## Phase 3 — Export surface

- [ ] Add `src/index.ts` re-exporting `greet`.
- [ ] Do not change greet behavior.

**Verify:** `npm test`