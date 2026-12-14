<div align="center">
  <img src="./public/logo.svg" alt="W1N Project logo" width="160">
  <h1>W1N PROJECT</h1>
  <p>Generate a project scaffold or a runnable web, mobile, or backend application.</p>
</div>

> **Answer a few questions about your stack.** create-win-project turns them into a tested starting point for your project.

## Start

```bash
npx create-win-project@latest
```

Choose what you want to create:

- **Planning folders only** gives you the selected stack's Medium folder layout, `.gitkeep` files, and a short `ARCHITECTURE.md`. It does not create application code.
- **Runnable project** gives you an application you can install and start, plus the tests, tools, documentation, and agent guidance you select.

The interview only asks questions that apply to your choices. The generator never overwrites an existing non-empty folder.

## Supported stacks

| Application | Backends and data |
|---|---|
| Next.js | None, Supabase, PostgreSQL, Spring Boot, Laravel, FastAPI |
| React + Vite | None, Supabase, Spring Boot, Laravel, FastAPI |
| Expo / React Native | None, Supabase, Spring Boot, Laravel, FastAPI |
| Laravel UI | Blade, Livewire, or Inertia React with Laravel |
| API only | Spring Boot, Laravel, or FastAPI |

See [Choose a stack](./docs/capabilities.md) for supported combinations and optional features.

## Documentation

Start with the [documentation map](./docs/README.md).

**Use the generator**

- [Getting started](./docs/getting-started.md)
- [Choose a stack](./docs/capabilities.md)
- [What gets generated](./docs/generated-project.md)

**Understand the result**

- [Production readiness](./docs/production-contract.md)
- [Versions and upgrades](./docs/compatibility.md)

**Maintain the generator**

- [Contributing](./docs/maintainers/contributing.md)
- [Development commands](./docs/maintainers/commands.md)

## Development

With Node.js 22.14+ (tested on Node 24):

```bash
git clone https://github.com/itsw1n/create-win-project
cd create-win-project
npm ci
npm test
npm start
```

Or use the container workflow:

```bash
docker compose build
docker compose run --rm app
```

Read the [contributor guide](./docs/maintainers/contributing.md) before changing generated behavior, compatibility profiles, or CI.

## License

Licensed under the [MIT License](./LICENSE). Copyright © 2026 itsw1n.
