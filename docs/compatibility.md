# Versions and upgrades

## What a profile is

A profile is a dated, tested starting point. It records exact direct npm, Composer, and Python versions, plus tested runtime and container versions.

The generator asks for package names. Your package manager chooses transitive dependencies and creates the project lockfiles: `package-lock.json`, `composer.lock`, or `uv.lock`.

Profiles are tested starting points, not permanent locks:

- The **current** profile is the default for new projects.
- The **previous** profile stays supported for its documented period.
- Profile history lives in `library/tested-versions.json`.

## Check an existing project

The generator never changes an existing project automatically.

If the project has `create-win-project.profile.json`, run this from the project folder:

```bash
create-win-project upgrade-report .
```

The report compares the project's profile, runtimes, and production contract with the current supported profile. It does not update packages, rewrite files, or apply migrations.

## Upgrade steps

1. Commit or back up the project and its lockfiles.
2. Read the release notes for every runtime or major framework you plan to change.
3. Review the project's `CONTEXT.md`, architecture, sign-in setup, deployment, and migration policy.
4. Update direct dependencies and lockfiles deliberately in the project repository.
5. Run the project's formatter, linter, type checker, tests, build, migration checks, and deployment checks.
6. Record approved architecture or provider changes in `CONTEXT.md`.

A newly generated project can be a reference for the new profile, but application behavior and data migrations must be merged by hand. The generator never upgrades a project by regenerating into its folder.

Back to the [documentation map](README.md).
