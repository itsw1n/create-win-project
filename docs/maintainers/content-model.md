# Content model

The project separates always-loaded instructions, task-routed standards, product documentation, and executable examples. Each fact should have one owner.

| Content | Owner | Included when |
|---|---|---|
| Agent commands, workflow triggers, limits, definition of done | `templates/agents/*.md` → generated `AGENTS.md` | Runnable project with agent guidance |
| Product status, goals, generated baseline, decisions, unknowns | generated `CONTEXT.md` | Runnable project with agent guidance |
| Current phases, tasks, blockers | generated `PROGRESS.md` | Runnable project with full guidance |
| Concern and conditional-workflow routing | definitions → generated `RULES.md` | Runnable project with full guidance |
| Reusable engineering policy and rationale | `playbooks/**/*.md` | Runnable project with full guidance |
| Setup, API, architecture, deployment for the product | generated `docs/` | Runnable project, then maintained with code |
| Planning folders and placement rules | generated `ARCHITECTURE.md` | Planning folders only |
| Framework configuration and canonical patterns | `src/stacks/` contributions plus tests | The capability is selected |

## Authoring rules

1. Put a rule in the narrowest playbook that applies. Do not repeat it in `AGENTS.md`, `README.md`, and stack guides.
2. Write required language only for behavior the generator configures or tests. Mark other libraries and alternative designs as optional.
3. Point each concern at an exact Markdown heading. Change the definition and heading in the same commit.
4. Prefer a short rule, a reason, and one example. Remove competing tutorials.
5. Keep secrets, authentication, authorization, validation, accessibility, and failure behavior at explicit trust boundaries.
6. Product docs describe the generated application. Playbooks teach reusable practice; they must not invent endpoints or entities.
7. Code and executable tests win when prose conflicts. Fix the prose in the same change.
8. Stack guides always use the five facets: `architecture.md`, `structure.md`, `runtime.md`, `security.md`, and `testing.md`.
9. Universal guidance must not claim browser, mobile, Spring, or provider-specific behavior. Route it through `platform/`, `stack/`, or `capabilities/`.

Keep onboarding and plan-reconciliation steps in the product-planning playbook. `AGENTS.md` owns only the conditions that send an agent there. Do not add another planning file: confirmed product truth belongs in `CONTEXT.md`, and current execution state belongs in `PROGRESS.md`.

## Review checklist

- Does this content have exactly one authoritative home?
- Is it selected only for stacks where it applies?
- Does every `RULES.md` section resolve?
- Are packages used by examples actually generated, or clearly marked optional?
- Can a new developer run the documented commands from the stated folder?
- Do sign-in examples cover storage, refresh and expiry, CSRF/CORS, authorization, revocation, and failure paths for that session model?
- Would moving a long example into a tested fixture reduce drift?

When adding a stack, implement all three architecture sizes, all five facets, a working vertical slice for each size, the relevant sign-in models, and matrix entries before advertising support.

Next: [CI and releases](ci-strategy.md).
