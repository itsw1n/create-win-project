# Contributing

Read [Architecture](architecture.md) for source ownership and [Dependency updates](dependencies.md) for profile promotion. This page is the workflow.

## Before you start

1. Fork the repository and create a feature branch from `dev`.
2. Install the exact repository dependencies:

   ```bash
   npm ci
   ```

   Node.js 22.14+ and npm 11.19+ are required (tested on Node 24). You do not need global Prettier, ESLint, or TypeScript; generated projects bring their own.
3. Run `npm test` once to confirm the baseline.

## Daily loop

Use the smallest useful check while working:

```bash
npx vitest run tests/path/to/affected.test.js
npm run validate:content
```

Before handoff, run:

```bash
npm test
npm run validate:content
npm run package:check
git diff --check
```

See [Development commands](commands.md) for Docker, Make, focused generated-project checks, and releases.

## Changing generated behavior

Repository tests alone are not enough. Generate a project in a temporary folder and use its own tools:

1. Install the exact profile dependencies without weakening install-script controls.
2. Run the generated formatter, linter, type checker, and tests.
3. Apply migrations and check for drift.
4. Build the application and validate Compose; build containers for full verification.
5. Exercise every affected layout, architecture size, and authentication model.

A warning may be reported separately, but a failed native command is a failed change. Do not rely only on file presence, string assertions, or fixture hashes.

If a contract fixture must change, regenerate it instead of editing hashes:

```bash
node tests/architecture/update-golden-output.mjs
```

Review the resulting diff.

### Generated-output rules

- Support every declared frontend, architecture, authentication, and application-shape pairing.
- Generate honest behavior for `public`, `undecided`, and configured authentication. Undecided security must fail closed.
- Keep backend-only projects at the repository root and paired backends in `backend/`.
- Keep React paired frontends in `frontend/`. Next.js stays at the repository root.
- Make host installation optional and keep generated files when installation fails.
- Keep lockfiles, CI paths, Docker contexts, environment variables, and docs in agreement.
- Never make application startup apply production database migrations automatically.

## Adding a stack

A stack starts as planned content, then a declaration in `library/`, then executable code in `src/stacks/`. `library/` declares what the stack supports; `create-files.js` implements how files are generated.

### 1. Plan the content

Write down the answers to these questions before touching files:

- **Identity and compatibility** — id, kind (`frontend`, `backend`, or `data`), label, and which existing stacks it can pair with.
- **Shapes** — which of `fullstack`, `separate`, `api`, `mobile`, or `frontend` it supports. Shapes describe deployment layout; they are not frameworks.
- **Architecture and authentication** — all three architecture sizes for a frontend or backend, and the applicable authentication models (`public`, `undecided`, `supabase`, `session`, `oidc`, `sanctum-spa`, `laravel-session`, `laravel-oidc`).
- **Playbooks and concerns** — the five stack facets (`architecture.md`, `structure.md`, `runtime.md`, `security.md`, `testing.md`) and any optional concern.
- **Dependencies and environment** — package names, scripts, and semantic environment names. Never versions or ranges.

If the stack needs a runtime version, add it to `library/tested-versions.json`, not to the definition.

### 2. Declare the stack in `library/`

Add `library/stacks/<id>/definition.json`:

```json
{
  "id": "django",
  "kind": "backend",
  "label": "Django (Python)",
  "appliesTo": { "frontend": ["nextjs", "react", "no-frontend"] },
  "architectureProfiles": ["small", "medium", "large"],
  "playbooks": [
    "stack/django/architecture.md",
    "stack/django/structure.md",
    "stack/django/runtime.md",
    "stack/django/security.md",
    "stack/django/testing.md"
  ],
  "deps": ["django"],
  "env": ["DATABASE_URL"],
  "clientEnv": [],
  "concerns": [
    {
      "id": "validation",
      "required": false,
      "when": "runtime validation needed",
      "sections": ["Zod for Runtime Validation"]
    }
  ]
}
```

Dependency fields hold names only. `env` entries are semantic names; `clientEnv` entries receive the frontend prefix (`NEXT_PUBLIC_`, `VITE_`, or `EXPO_PUBLIC_`). Every concern section must match a Markdown heading.

Add the five facet files under `playbooks/stack/<id>/`, then validate:

```bash
node checks/check-library.js
```

### 3. Add the adapter

Create one folder:

```text
src/stacks/<frontends|backends>/<id>/
  index.js          defineStackAdapter(...)
  create-files.js   (answers, context) -> FileMap
  dependencies.js   optional names and scripts
  environment.js    optional semantic environment names
  auth/             Laravel-style authentication variants
  ui/               Laravel-style UI variants
```

`src/stacks/backends/laravel/` is the reference for a larger adapter. `src/stacks/frontends/nextjs/` is the smallest vertical slice.

`create-files.js` receives a read-only context and returns files. It must not write to disk or install global tools. Use [Architecture](architecture.md) for the available contribution hooks.

### 4. Register once

Add one import and one array entry in `src/stacks/available-stacks.js`:

```js
import { djangoAdapter } from './backends/django/index.js'

export const stackRegistry = createStackRegistry([...existing, djangoAdapter])
```

This is the only list of available adapters. Adding a file must not activate a stack silently.

### 5. Add tests and matrix cases

- Add focused tests under `tests/stacks/<id>/` for created files, environment prefixes, Large boundaries, and authentication metadata.
- Add `'<frontend>-<backend>'` to the cases and smoke selections in `checks/check-compatibility.js`.
- Add static Docker or CI templates under `templates/` when the adapter uses them.

### 6. Verify

```bash
npm test
node checks/check-library.js
node checks/check-compatibility.js --scope=stack --stack=<id>
npm run verify:generated -- --profile=<profile-id> --case=<frontend>-<backend> --architecture=medium --authentication=yes
```

Run `npm run matrix:smoke` before a feature PR into `dev`. The full matrix runs on `dev` to `main` promotion.

## Documentation

- Put each fact in one place. See [Content model](content-model.md).
- Update code, tests, generated guidance, and user-facing docs together.
- Keep `README.md` short. Put detailed explanation in `docs/` and executable examples in tests or fixtures.
- Update [Architecture](architecture.md) only when source ownership or the generation pipeline changes.

## Pull requests

- Target `dev` for features and fixes.
- Keep commits focused. Use a clear conventional message.
- Use merge commits so contribution history stays visible.
- Do not push, merge, publish, or release without the maintainer's authorization.

Required checks:

| Pull request | Required |
|---|---|
| feature → `dev` | `quality` and `compatibility-gate` (tests plus 10 smoke projects) |
| `dev` → `main` | `quality` and `compatibility-gate` (full matrix) |

Do not bypass a required check. Fix the failure or report the blocker.

## Dependency security

Treat third-party dependencies as untrusted code.

- Do not assume a package is safe because it is popular.
- Do not approve blocked install scripts or weaken package-manager controls without review.
- Prefer known dependencies and exact tested versions.
- Do not run arbitrary commands from package metadata or user input.
- Report security warnings instead of hiding them.

Questions? Read [Architecture](architecture.md) first, then ask in an issue.
