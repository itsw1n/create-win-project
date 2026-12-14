# Production readiness

A runnable project gives you a stack-appropriate starting point for production. It is not a finished or approved product.

## What the generator guarantees

- The recorded profile and exact direct dependency versions are deterministic.
- Tests, CI, browser tests, and Docker files follow your interview choices.
- Runnable projects include production builds, security rules, environment validation, and operations guidance where the stack supports them.
- Planning folders only contains planning folders and guidance, with no runtime code.
- Expo projects include an EAS-ready baseline. They do not submit themselves to an app store.

## What your team still owns

The generated starting point does not make an unfinished product safe to launch. Your team still owns:

- Who may access which data.
- Infrastructure sizing and deployment.
- Secrets and provider configuration.
- Monitoring and alerting targets.
- Data classification, privacy, and compliance.
- Device verification for mobile apps.
- Backups, restore drills, and rollback plans.

## Dependency ownership

`library/tested-versions.json` owns the exact direct npm, Composer, and Python versions for the current and previous profiles.

Package managers validate peer requirements, choose transitive packages, and create project lockfiles. Generated projects own and commit those lockfiles. The generator does not freeze or silently upgrade the transitive dependency graph.

## Standard baseline

- Lint and type checks, production builds, security rules, environment validation, and operations documentation are standard in runnable projects.
- Tests and CI are selected during the interview.
- Vite production serving uses non-root nginx with single-page-app fallback, security headers, safe caching, and `no-store` for API responses. Next.js keeps framework-native caching.
- Server and database stacks document readiness, graceful shutdown, connection pooling, migration preflight, encrypted backups, restore checks, retention, deployment, and rollback.
- Docker files are generated only when you choose Docker.
- Shared Redis caching, queues, object storage, offline sync, and malware scanning appear only when you explicitly choose a supported feature.

## Optional features

- **Private uploads** — permission checks, size and file-type checks, generated names, quarantine/scanning, cleanup, and rejection tests.
- **Background jobs** — bounded retries, idempotency, timeouts, failed-job handling, correlation, and replay.
- **Mobile cache or sync** — ownership, key namespaces, expiry, invalidation, privacy, reconnect states, and conflict handling.

Unsupported combinations stop before any destination is written.

## Support and recovery

The current and previous dated profiles are supported through their catalog dates.

Run this from an existing project folder for a read-only comparison:

```bash
create-win-project upgrade-report .
```

The report never changes files, updates packages, or applies migrations. Major deviations require approval and a decision record in `CONTEXT.md`.

Next: [Versions and upgrades](compatibility.md).
