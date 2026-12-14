# Getting started

## What you need

- Node.js 22.14+ with npm 11.19+ (tested on Node 24), or Docker if you are working from a clone.
- An empty folder, or a folder name the generator can create for you.

Run the generator:

```bash
npx create-win-project@latest
```

## Choose what to create

The first question asks for one of two modes:

| Mode | What you get |
|---|---|
| **Planning folders only** | Medium folder anchors for the selected stack, `.gitkeep` files, and a short `ARCHITECTURE.md`. No application code, package files, CI, Docker, or agent playbooks. |
| **Runnable project** | An application you can install and start, plus the tests, tools, documentation, and guidance you select. This is the default. |

Both modes ask for the application shape and stack. A runnable project also asks about structure size, sign-in, optional features, testing, agent guidance, Docker, Makefile, CI, security checks, and dependency installation.

## Answer the interview

The questions follow this order:

1. **Application shape** — one website, a website plus an API, an API only, or a mobile app.
2. **Project name and description** — lowercase letters, numbers, and hyphens for the name.
3. **Framework and backend** — only combinations that work together are offered.
4. **Styling, structure size, and sign-in** — styling depends on the frontend, structure size applies to runnable projects, and sign-in depends on the backend.
5. **Optional features** — file uploads, background jobs, and mobile offline support when they apply.
6. **Project setup** — testing depth, AI agent guidance, Docker, Makefile, build/test CI, security checks, and whether to install packages now.
7. **Optional guidance topics** — extra topics for the generated playbooks; leave this empty if unsure.

If you choose to install packages, the generator also creates the lockfiles that CI expects. You can skip installation and run it later inside the generated project.

## After generation

Enter the new folder and read:

- `README.md` for a short overview.
- `docs/guides/setup.md` for environment setup, required services, startup, and validation.
- `ARCHITECTURE.md` or `docs/architecture/overview.md` for the folder structure you received.

The generator writes to a temporary location first, then moves the finished project into place. It refuses to overwrite a non-empty destination.

If installation fails, the generated files are kept so you can fix the cause and run the install command again.

## Work from a clone

With Node.js installed:

```bash
npm ci
npm run doctor
npm start
```

With Docker:

```bash
docker compose build
docker compose run --rm app
```

The repository also has a `Makefile` with shortcuts for the Docker workflow, tests, and releases. See [Development commands](maintainers/commands.md).

Next: [Choose a stack](capabilities.md) or go straight to [What gets generated](generated-project.md).
