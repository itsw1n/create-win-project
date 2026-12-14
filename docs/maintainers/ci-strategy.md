# CI and releases

`dev` is the integration branch. `main` is the protected, release-ready branch. Feature branches merge into `dev`, and `dev` merges into `main` at a release boundary.

Use merge commits so contribution history stays visible. Protect both branches: require pull requests, resolve conversations, reject force pushes and deletions, and require branches to be current before merging. Restrict direct pushes to `main`.

## Required checks

| Pull request | Required checks | Coverage |
|---|---|---|
| Feature → `dev` | `quality`, `compatibility-gate` | Repository tests plus 10 current-profile smoke projects |
| `dev` → `main` | `quality`, `compatibility-gate` | Every current and previous metadata contract plus representative native and container lanes on the current profile |

Require the stable `compatibility-gate` check, not individual matrix job names. Required workflows intentionally have no path filters. A skipped workflow cannot report its check, which can leave a pull request waiting forever or encourage a bypass.

## Manual verification

`Generated compatibility` can be started with `workflow_dispatch`.

- Choose `full` before changing a compatibility default or investigating a release candidate.
- Choose `smoke` for a quick diagnostic.
- Automatic pull requests use smoke for `dev` and full for `main`.

The quality suite runs once per revision. The full matrix generates every supported combination and checks its metadata contract. Representative current-profile lanes install and run native tools. Retained previous profiles are checked through metadata only, so upstream patch drift in pinned runtimes cannot fail the release gate. One current-profile lane per container family builds images.

## Definition of done

Repository unit tests are necessary but not sufficient. For each affected stack shape, verification must generate a project in a temporary folder and exercise the result with its native tools:

1. Install the exact profile dependencies without weakening install-script controls.
2. Run the generated formatter, linter, type checker, and tests.
3. Apply migrations to the declared database and check for drift.
4. Build the application, validate Compose, and build containers for full verification.
5. Exercise each affected root layout, architecture size, and authentication model.

A warning may be reported separately, but a failed native command is a failed implementation. Do not approve a pull request based only on file presence, string assertions, fixture hashes, or an agent's completion statement. `compatibility-gate` is the acceptance boundary.

## Releasing

A release moves `dev` into `main`, then publishes from a GitHub release. The publish workflow requires the package version and a successful `compatibility-gate` check on the release commit.

The full release checklist, manual fallback, and verification commands are in [Development commands](commands.md#release-checklist).

Next: [Dependency updates](dependencies.md).
