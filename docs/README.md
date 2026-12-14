# Documentation

These pages are ordered from “create a project” to “maintain the generator.”

## If you are creating a project

1. [Getting started](getting-started.md) — install the CLI, choose a mode, answer the interview, and open the result.
2. [Choose a stack](capabilities.md) — supported combinations, sign-in choices, and optional features.
3. [What gets generated](generated-project.md) — folder layouts, architecture sizes, and optional files.
4. [Production readiness](production-contract.md) — what the generator guarantees and what your team still owns.
5. [Versions and upgrades](compatibility.md) — tested profiles, lockfiles, and safe upgrade steps.

## If you are maintaining the generator

1. [Contributing](maintainers/contributing.md) — set up a clone, make a change, and open a pull request.
2. [Development commands](maintainers/commands.md) — host, Docker, Make, test, and release commands.
3. [Architecture](maintainers/architecture.md) — where generator code lives and how generation works.
4. [Content model](maintainers/content-model.md) — where each kind of documentation belongs.
5. [CI and releases](maintainers/ci-strategy.md) — required checks, branch rules, and publishing.
6. [Dependency updates](maintainers/dependencies.md) — tested profiles, Renovate, and promotion.

## Other documentation

The `library/` directory contains manifests and compact playbooks that are copied into generated projects for coding agents. It is not general user documentation.

Personal implementation history under `docs/superpowers/` is ignored by Git and is not part of the public documentation.
