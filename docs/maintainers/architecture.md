# Architecture

The generator turns interview answers into either planning folders or a runnable project. A runnable project has two parts:

1. A small working application that uses the stack's real conventions.
2. Documentation for people and, when selected, coding agents.

Executable behavior, tests, and framework configuration are the source of truth. Playbooks explain and extend that behavior; they must not contradict it.

## Generation flow

```text
CLI interview
    ↓
validated answers
    ↓
catalog, project resolution, library loading, tested versions
    ↓
resolved stack description
    ├── runnable files from src/stacks/*/create-files.js
    ├── optional CI, Docker, and Makefile files from templates/
    ├── project documentation
    └── selected playbooks and RULES.md router
    ↓
generated-project contract tests
```

Planning folders only uses the same stack selection. It writes Medium folder anchors, `.gitkeep` files, `README.md`, `ARCHITECTURE.md`, and profile metadata without runtime code.

## Where code lives

There are three source boundaries. `src/` is the only implementation; there is no `lib/` directory.

- `src/cli` owns arguments, questions, navigation, display, warnings, summaries, and system checks. It may call the engine and read stack descriptions. It must not contain stack dependency tables or stack-name branches.
- `src/engine` owns orchestration, tested-version and library loading, safe writes, dependency installation, and template rendering. It must not import terminal code or specific stack folders.
- `src/stacks` owns stack rules, the explicit stack list, and stack-specific generated files. Stack modules must not import CLI or engine implementation modules.

`tests/architecture-boundaries.test.js` checks the dependency direction. `tests/architecture/no-lib-legacy.test.js` checks that no legacy `lib/` code returns.

Root `index.js` is only a stable executable entry point. Generated paths such as `playbooks/`, `RULES.md`, and application folders are user-facing and do not change when generator source files move.

## CLI and validation

- `index.js` starts the CLI.
- `src/cli/main.js` coordinates the command.
- `src/cli/arguments.js` parses and validates flags.
- `src/cli/questions.js` defines the interview.
- `src/cli/navigation.js` handles Back behavior.
- `src/cli/display.js` owns terminal output.
- `src/cli/system-check.js` checks runtime support and provides `doctor`.

`generateProject()` in `src/engine/create-project.js` validates answers again because it is also an exported programmatic API. A caller cannot skip destination, Java package, or testing checks by bypassing the CLI.

## Catalog and stack resolution

`src/engine/load-library.js` walks `library/**/definition.json` and builds a catalog. `src/engine/tested-versions.js` validates `library/tested-versions.json` and resolves package names to exact versions. `src/engine/resolve-project.js` merges the selected capabilities into one resolved stack description.

No versions live in definitions or scaffold code.

Every adapter uses `defineStackAdapter` from `src/stacks/rules.js`. An adapter has a stable identity, declares compatible adapters and supported application, authentication, and architecture models, and is added to the explicit registry in `src/stacks/available-stacks.js`. Adapters are never discovered by scanning folders; adding a file does not activate a stack.

Adapters may contribute through these hooks:

- `prompts` for a defined prompt slot;
- `authentication` models;
- `files` from `create-files.js`, as `(answers, context) -> FileMap`;
- `environment` names such as `API_URL`;
- `install` steps;
- `docker` and `ci` fragments;
- `verification` cases.

```js
// src/stacks/frontends/nextjs/index.js
import { defineStackAdapter } from '../../rules.js'

export const nextjsAdapter = defineStackAdapter({
  id: 'nextjs',
  kind: 'frontend',
  label: 'Next.js',
  compatibleWith: {
    backend: ['none', 'postgres', 'supabase', 'springboot', 'laravel', 'fastapi'],
  },
  capabilities: {
    applicationShapes: ['fullstack', 'separate'],
    architectureProfiles: ['small', 'medium', 'large'],
    authenticationModels: ['public', 'undecided', 'supabase', 'session', 'oidc', 'sanctum-spa', 'laravel-oidc'],
  },
  contributes: {
    environment: ({ backend }) => (backend.id === 'none' ? [] : ['API_URL']),
    install: () => [{ cwd: '.', command: 'npm', args: ['install'] }],
    docker: () => [{ template: 'nextjs', developmentPath: 'Dockerfile.dev', productionPath: 'Dockerfile' }],
    ci: () => [{ template: 'nextjs', path: '.github/workflows/ci-frontend.yml' }],
  },
})
```

## Stack ownership

- **Next.js** owns its route-oriented Small layout, feature services/actions/queries and remote clients in Medium, and public feature APIs with enforced boundaries in Large.
- **React + Vite** owns thin browser features in Small, feature modules in Medium, and public feature APIs plus boundary checks in Large.
- **React Native** owns the Expo shell, mobile architecture profiles, local install, and CI. It deliberately has no frontend Docker workflow.
- **Spring Boot** owns the Maven launcher, application and security configuration, package-by-feature variants, migrations, tests, and runtime Docker/CI.
- **Laravel** owns Composer files, application files, authentication models, and Blade/Livewire/Inertia React variants under `create-files.js`, `composer.js`, `architecture.js`, `auth/`, and `ui/`.
- **Supabase** owns framework-specific clients, native token lifecycle, local project configuration, migrations, Row Level Security policies, and verification.
- **PostgreSQL + Prisma** owns schema, client setup, migration commands, database environment, and Docker contributions.
- **No backend** explicitly owns frontend-only compatibility and adds no server files, credentials, Docker services, or pretend authentication.

Core code owns prompt order, compatibility resolution, safe writes, process execution, and final composition. An adapter receives a read-only stack context and returns contributions. It cannot write arbitrary paths or install global tools. Adapters do not accept dependency tables or version fields.

Manifests declare identity and compatibility, dependency names and scripts, semantic environment names, supported architecture profiles, conditional playbooks, optional templates, constraints, and concerns. Client environment names are semantic in definitions and receive one framework prefix during resolution (`NEXT_PUBLIC_`, `VITE_`, or `EXPO_PUBLIC_`). A public prefix always means the value is shipped to the browser.

## Progressive project structure

Small, Medium, and Large are growing versions of one framework-native structure, not three unrelated layouts.

- **Small** contains framework entry points and the fewest useful files.
- **Medium** groups code by feature and adds a layer only when it is used.
- **Large** adds explicit public boundaries and automated checks.

A playbook may show a complete Large reference tree so people and agents can see available destinations. The generator creates only folders that contain working code. Generated `docs/architecture/overview.md` describes the files the user actually received and stays separate from a playbook's reference tree.

An agent may recommend removing an empty, obsolete, or misleading folder, but must explain the change, the current and future owner, and how to recreate the folder before asking for approval.

## Safe writes and installation

`src/engine/create-project.js` coordinates writes and refuses to merge into a non-empty destination. It adds documentation, selected playbooks, CI, Docker, Makefile, environment examples, and repository conventions around the working foundation.

`src/engine/write-files.js` validates destinations, writes to a staging area, removes failed staging trees, and moves completed trees into place. `src/engine/render-templates.js` combines rendering with that safe write boundary. `src/engine/install-dependencies.js` is the only engine process runner and stops at the first failed package-manager step.

The first `npm install` creates the lockfile. Generated CI uses `npm ci`, so the lockfile must be committed before CI is enabled. `create-win-project.profile.json` records the compatibility profile, architecture, styling, and authentication choices; after generation, the project owns its upgrade lifecycle.

## Compatibility profiles

Exactly one profile is `current` and one is `previous`. The current profile is the default.

A profile owns exact npm, Composer, Python, Spring Boot, runtime, and container versions. Definitions ask for names or capabilities only. Promotion creates a new dated profile, marks the former current profile as previous, and happens only after the generated-project matrix passes. Major changes also need migration notes. See [Dependency updates](dependencies.md).

## Documentation ownership

| File | Responsibility |
|---|---|
| `AGENTS.md` | Short always-on commands, workflow, safety rules, and definition of done. |
| `CONTEXT.md` | Product goals, boundaries, decisions, and project facts. |
| `RULES.md` | Generated router from a concern to the right playbook section. |
| `playbooks/` | Reusable standards, recipes, rationale, and stack guidance. |
| `docs/` | Documentation for the generator. |
| `docs/maintainers/contributing.md` | How to make a change and run checks. |

Manifest section names are checked against Markdown headings. Numbered headings are normalized, and contract tests reject unresolved `RULES.md` entries.

## Tests

The generator has three verification levels:

1. Unit tests for catalog composition and template rendering.
2. Generated-output contract tests for required files, environment naming, playbook routing, profile boundaries, authentication metadata and code, testing profiles, and overwrite safety.
3. A current-and-previous matrix across supported stack combinations, all three architecture profiles, and applicable authentication models. It installs and runs lint, typecheck, tests, builds, Expo checks and web export, Spring MVC/security/Modulith tests and Maven packaging, Compose validation, and current-profile container builds.

Architecture guards enforce the source boundaries. Tests mirror production folders under `tests/cli`, `tests/engine`, and `tests/stacks`.

Do not advertise a capability only because a playbook mentions it. A generated capability needs executable configuration and contract coverage.

## Adding a stack

The full checklist is in [Contributing](contributing.md). The short version:

1. Add its `library/**/definition.json` with names only, its playbooks, and any tested-version entries.
2. Add one `src/stacks/<frontends|backends>/<id>/` folder with `index.js`, `create-files.js`, and optional dependency, environment, `auth/`, or `ui/` files.
3. Register it once in `src/stacks/available-stacks.js`.
4. Add focused contract tests and compatibility cases.
5. Run repository tests, content validation, generated-project verification, smoke before `dev`, and full matrix before `main`.

Adding a stack must not require editing the engine or unrelated stacks.
