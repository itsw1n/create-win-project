# Dependency updates

`library/tested-versions.json` is the only owner of versions written into generated projects. Stack and concern definitions declare package names and capabilities, never ranges or versions.

Direct npm dependencies are generated as exact versions. Consumers commit the lockfile created by their first install.

## Profile policy

- Keep exactly one `current` and one `previous` profile.
- Use a dated, immutable profile ID (`YYYY.MM`). Do not rewrite a released profile that generated projects already use.
- Build a new candidate from the current profile. Promote it only when the complete generated-project workflow passes.
- Keep a support date and successor link on the previous profile.
- Require review and release notes for every major runtime, framework, or package upgrade. Document project migration steps in `docs/compatibility.md` when generated projects are affected.
- Treat Expo, React Native, its React override, and related Expo packages as one set. `CI=1 npx expo install --check` is a release gate.

The two initial profiles intentionally start from the same known-good set. Future promotions keep the old current profile unchanged as the previous fallback.

## Automated proposals

Renovate scans only the current profile and opens weekly grouped proposals for web frameworks, Expo, Prisma, testing, TypeScript and lint, Spring Boot, and runtime/container versions. Security alerts are allowed immediately.

A Renovate pull request is a proposal, not proof of compatibility. CI must pass before merge.

When a runtime and its container image must move together, update both in the same pull request. Catalog validation rejects:

- mismatched Node, Java, Maven, or PostgreSQL ownership;
- ranges and missing versions;
- duplicate dependency ownership;
- unknown package requests.

## Promotion checklist

1. Create the new dated candidate profile. Leave the previous profile unchanged.
2. Review upstream release and migration notes, especially for major versions.
3. Run `npm test` and the compatibility workflow for every stack, architecture size, and applicable authentication model.
4. Confirm Expo install and sign-in lifecycle checks, browser production builds and Playwright, Spring MVC/security/Modulith tests and Maven packages, Supabase RLS tests, Compose parsing, npm package contents, and container builds.
5. Mark the candidate `current`, the former current `previous`, and remove profiles older than the supported previous profile.
6. Summarize breaking changes and required migrations in the pull request.

Generated projects do not follow catalog updates automatically. Their profile record explains their starting point; they manage later upgrades independently.

Back to the [documentation map](../README.md).
