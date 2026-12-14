# Choose a stack

The generator only offers combinations that work together. If a pairing is unsupported, it stops before writing files.

## Application shapes

| Shape | What it means | Example |
|---|---|---|
| One website | The frontend also owns the server or uses no server | Next.js with no backend |
| Website + API | Two deployable apps connected over HTTP | Next.js frontend with Spring Boot API |
| API only | A backend with no generated website | Spring Boot, Laravel, or FastAPI |
| Mobile app | Expo app with an API or managed data | React Native with Supabase |
| Frontend only | Browser code with no generated server | React with Vite and no backend |

## Supported applications

| Frontend | Available backends and data |
|---|---|
| Next.js | None, Supabase, PostgreSQL (Prisma), Spring Boot, Laravel, FastAPI |
| React + Vite | None, Supabase, Spring Boot, Laravel, FastAPI |
| Expo / React Native | None, Supabase, Spring Boot, Laravel, FastAPI |
| Laravel UI | Blade, Livewire, or Inertia React with Laravel |
| API only | Spring Boot, Laravel, or FastAPI |

FastAPI uses Python with `uv`, async SQLAlchemy/PostgreSQL, and Alembic migrations.

## Sign-in choices

Sign-in starts with your intent:

- **Yes** — generate sign-in for stacks that support it.
- **Decide later** — no login yet, and protected backend access stays closed. This is the safe default.
- **Public app** — no sign-in planned.

The generator then picks the right model for the stack and audience:

- Supabase Auth for Supabase.
- A server-managed browser session for a website.
- Sanctum SPA for Laravel with a separate single-page frontend.
- OpenID Connect (OIDC) validation for multiple clients or API-only access.

FastAPI supports OIDC bearer tokens only; it does not offer browser sessions.

## Optional features

| Choice | What it adds |
|---|---|
| Private file uploads | Permission checks, size and file-type checks, generated names, quarantine/scanning, cleanup, and tests |
| Background jobs | Bounded retries, timeouts, idempotency, failed-job handling, monitoring, and replay rules |
| Mobile offline mode | Cached reads or offline edits with sync, including ownership, keys, expiry, invalidation, privacy, reconnect states, and conflict handling |

Shared server caching is not added automatically. Add it only when you have a measured need and can document ownership, keys, expiry, invalidation, privacy, and multi-instance behavior.

Next: [What gets generated](generated-project.md).
