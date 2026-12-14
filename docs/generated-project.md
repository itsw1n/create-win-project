# What gets generated

The generator produces one of two results, depending on the mode you choose.

| Mode | What it contains |
|---|---|
| **Planning folders only** | Medium folder anchors, `.gitkeep` files, `README.md`, `ARCHITECTURE.md`, and profile metadata. No runnable code. |
| **Runnable project** | Source code, tests, environment examples, setup guides, and the optional tools you select. |

Every project also gets `create-win-project.profile.json`. It records the generator schema, mode, stack, tested profile, architecture size, styling, sign-in choice, capabilities, runtimes, and production guarantees. The file is a read-only record for comparisons; it does not control your project later.

## Planning folders only

This mode uses the Medium layout for the selected stack. It creates the folders that show where code belongs, such as routes, components, features, backend core, migrations, and tests.

It does not create fake feature code or every folder a future feature might need, such as queries, actions, repositories, jobs, or policies. `ARCHITECTURE.md` explains what each folder is for and includes practical do/don't rules. Add a folder when a real responsibility exists, then remove its `.gitkeep` file.

## Runnable project options

### Structure size

All supported stacks offer the same three sizes. They describe the starter structure, not how large your project may grow.

| Size | Starter shape |
|---|---|
| **Small** | Framework entry points and the fewest useful files for a focused app. |
| **Medium** | Code grouped by feature. Layers such as reads, writes, schemas, services, and persistence appear only when used. |
| **Large** | Medium plus explicit feature interfaces and automated checks for dependency boundaries. |

Folders are created only when they contain working code. Start with the smallest valid feature and add a layer when its responsibility exists.

The folder examples in a stack's playbook are reference maps. They are not instructions to create every listed folder.

### Optional files

Build/test CI and security checks are separate choices:

| Build/test CI | Security checks | Generated GitHub files |
|---|---|---|
| No | No | None |
| Yes | No | Frontend and backend CI workflows where supported |
| No | Yes | `.github/workflows/security.yml` |
| Yes | Yes | CI workflows, `security.yml`, and `.github/PULL_REQUEST_TEMPLATE.md` |

Docker, Makefile, agent guidance, and dependency installation are also separate choices. Planning folders only never includes these files.

### Agent guidance

| Guidance | What it adds |
|---|---|
| None | README and normal project docs only. |
| Compact | A short `AGENTS.md` and project context. |
| Full | `AGENTS.md`, `RULES.md`, and the selected playbooks. |

`AGENTS.md` is the small always-on instruction file. `RULES.md` points an agent to the right playbook section for a task, so detailed guidance is loaded only when needed.

When full guidance is selected, the project also gets:

- `CONTEXT.md` — product status, confirmed goals, the generated baseline, decisions, and approved deviations.
- `PROGRESS.md` — current phases, work, and blockers.
- `playbooks/` — reusable standards and stack guidance that apply to the project.

## Product onboarding

A new runnable project starts with `Product status: incomplete` in `CONTEXT.md`.

Before building product features, the agent loads the product-onboarding sections named in `RULES.md`, gathers missing requirements, and asks you to confirm the direction. It then records the confirmed product truth in `CONTEXT.md`, changes the status to `active`, and records current work in `PROGRESS.md`.

An active project does not repeat onboarding for an ordinary task. If you supply a new or substantially changed specification, the agent compares it with the recorded profile, context, code, tests, capabilities, and approved deviations.

The generator does not guess special product types such as portfolio, blog, or dashboard. An agent may suggest simplifying the starter after requirements are clear, but changing the generated baseline requires explanation and approval.

## Folder layouts

### Website with a separate API

A Next.js + FastAPI project using the Medium size keeps the two apps separate and groups code by feature:

```text
my-project/
├── src/
│   ├── app/                         Next.js routes and page composition
│   └── features/status/
│       ├── components/
│       └── types.ts
└── backend/
    ├── app/
    │   ├── core/
    │   └── features/status/
    │       ├── router.py
    │       └── schemas.py
    └── tests/
```

React + Vite puts its browser app under `frontend/`. A Next.js app stays at the repository root because it can own server behavior as well as browser UI.

### Shared UI

Shared UI does not replace feature ownership. These folders appear when the first real shared component needs them:

```text
src/                                  frontend/src/ for React + Vite
├── app/globals.css                  Next.js global styles
├── styles.css                       React + Vite global styles
├── components/
│   ├── layout/                       page structure and landmarks
│   └── common/                       reusable controls with no domain logic
└── features/<feature>/components/    UI owned by one feature
```

Component-specific CSS Modules stay beside their component. Tailwind classes stay where they are used, with global imports and tokens in the framework's global stylesheet.

### Mobile app

Expo Router owns navigation while product code stays grouped by feature:

```text
my-project/
├── app/                              routes and navigation layouts
├── features/status/
│   ├── components/
│   └── types.ts
├── lib/                              platform and service adapters
└── backend/                          present when an API is paired
```

StyleSheet definitions stay beside the route or component by default. Page structure belongs in `components/layout/`; reusable controls with no domain logic belong in `components/common/`.

### API only

Backend-only projects use the repository root. A Medium FastAPI project looks like this:

```text
my-api/
├── app/
│   ├── main.py
│   ├── core/
│   └── features/status/
│       ├── router.py
│       └── schemas.py
├── alembic/                          database migrations
└── tests/
```

Spring Boot keeps its usual `src/main/java/<package>/` layout. Laravel keeps its `app/`, `routes/`, `database/`, and `tests/` layout.

Runnable projects with full agent guidance include the selected stack's rules under `playbooks/stack/<stack>/structure.md`.

Next: [Production readiness](production-contract.md).
