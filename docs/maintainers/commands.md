# Development commands

Use either the host commands or the Docker workflow. The Docker image uses the current tested Node version, so host Node is optional.

## Host commands

Requires Node.js 22.14+ and npm 11.19+.

| Command | Purpose |
|---|---|
| `npm ci` | Install exact repository dependencies. |
| `npm start` | Run the generator. |
| `npm run doctor` | Show detected host tools and versions. |
| `npm test` | Run all repository tests. |
| `npm run validate:content` | Validate library manifests, playbooks, and headings. |
| `npm run package:check` | Check the published package contents. |
| `npm run matrix:smoke` | Generate the 10 smoke cases used for feature PRs. |
| `npm run matrix:full` | Generate and verify the full compatibility matrix. |

Focused generated-project check:

```bash
npm run verify:generated -- \
  --profile=<profile-id> \
  --case=<frontend>-<backend> \
  --architecture=medium \
  --authentication=yes
```

Read-only comparison for an existing generated project:

```bash
create-win-project upgrade-report .
```

## Docker and Make

```bash
docker compose build
docker compose run --rm app
docker compose run --rm app doctor
docker compose run --rm --entrypoint npm app test
```

The `Makefile` wraps the same workflow. Run `make` or `make help` to list commands.

| Command | Purpose |
|---|---|
| `make build` | Build the CI-aligned image. |
| `make rebuild` | Rebuild without layer cache. |
| `make shell` | Open a shell in the container. |
| `make clean` | Remove the image and `.demo/`. |
| `make generate` | Run the generator in a disposable container. |
| `make doctor` | Check tools inside the container. |
| `make demo` | Run the CLI against `.demo/`. |
| `make test` | Run repository tests in the container. |
| `make audit` | Scan for engine stack branches and stack-owned environment prefixes. |
| `make publish VERSION=x.y.z` | Manually dispatch the npm publish fallback. |

## Release checklist

Normal releases use a GitHub release. The publish workflow uses npm trusted publishing and produces provenance.

1. Confirm `dev` and `main` are current and all required checks pass.
2. On a release branch from `dev`, update the version in `package.json` and `package-lock.json`. Open a PR into `dev`.
3. Promote `dev` to `main` with a pull request. Wait for the full `quality` and `compatibility-gate` checks on the `main` commit.
4. Create a GitHub release with tag `v<version>` on that `main` commit.

The publish workflow then:

- always requires a successful `compatibility-gate` check on the release commit;
- on a manual dispatch, also requires `main` and the requested package version;
- runs `npm ci`, `npm test`, and `npm run package:check`;
- publishes to npm with provenance.

If GitHub release publishing is unavailable, use the fallback:

```bash
make publish VERSION=x.y.z
```

This dispatches `publish.yml` on `main`. The manual path needs the `NPM_TOKEN` repository secret; the release path uses trusted publishing. A workflow dispatch must name `main` and the version already present in `package.json`.

Published versions cannot be reused. Verify with:

```bash
npm view create-win-project version
```

Next: [Architecture](architecture.md).
