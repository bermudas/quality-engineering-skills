# playwright-best-practices

Wrapper for the `playwright-best-practices` skill from [currents-dev/playwright-best-practices-skill](https://github.com/currents-dev/playwright-best-practices-skill). The actual skill files (`SKILL.md` plus 58 reference docs) are vendored under [`skills/playwright-best-practices/`](skills/playwright-best-practices) so the plugin install just works — no upstream `npx skills add` step needed.

## What it does

An **activity-based** reference for writing, debugging, and maintaining Playwright tests in TypeScript. Rather than loading everything at once, `SKILL.md` routes the assistant to the right reference for what you're doing. The 58 docs are organized into 8 categories:

| Category | Covers |
| --- | --- |
| `core/` | Test structure, locators, assertions/auto-waiting, Page Object Model, fixtures/hooks, test data, annotations, configuration, global setup, projects/dependencies |
| `debugging/` | Trace viewer & inspector, flaky-test diagnosis & quarantine, error/offline testing, console-error capture |
| `testing-patterns/` | Accessibility (axe-core), API & GraphQL, component, visual regression, file upload/download, forms, drag-and-drop, security (XSS/CSRF), performance, canvas/WebGL, i18n, Electron, browser extensions |
| `browser-apis/` | iframes, service workers/PWA, WebSockets |
| `advanced/` | Authentication & OAuth flows, multi-context, multi-user, mobile testing, clock mocking, network interception, third-party services |
| `architecture/` | POM vs fixtures, test architecture, when to mock |
| `frameworks/` | React, Vue, Angular, Next.js |
| `infrastructure-ci-cd/` | GitHub Actions, Docker, parallel/sharding, reporting, coverage, performance |

## When it triggers

You don't have to mention "skill" or "Playwright best practices" — describe the task and the assistant pulls the skill when relevant:

- Writing E2E, component, API, GraphQL, visual, or accessibility tests
- Fixing flaky tests or debugging failures
- Implementing Page Object Model, fixtures, or robust locators
- Handling auth/OAuth, geolocation, permissions, multi-tab flows
- Testing iframes, canvas/WebGL, service workers, Electron apps, or browser extensions
- Setting up CI/CD, sharding, coverage, or global setup/teardown

## Install

```bash
/plugin install playwright-best-practices@quality-engineering-skills
```

That's it — the skill files come with the plugin.

## Refreshing from upstream

This wrapper pins a specific commit of `currents-dev/playwright-best-practices-skill`. To refresh:

```bash
# pin a known sha, or omit SHA to take latest main (it prints the sha to pin)
SHA=<commit-sha> external_plugins/playwright-best-practices/scripts/vendor-from-upstream.sh
```

Then update the `sha` in [`scripts/marketplace-sources.json`](../../scripts/marketplace-sources.json) and regenerate (`python3 scripts/build-marketplace.py`). The nightly bump workflow advances that `sha` pointer automatically, but re-running the vendor script is what actually pulls the new files.

## Upstream

- Repo: <https://github.com/currents-dev/playwright-best-practices-skill>
- Upstream install (not needed here): `npx skills add https://github.com/currents-dev/playwright-best-practices-skill`
- License: MIT (vendored as `skills/playwright-best-practices/LICENSE.md`)
- Pinned SHA: see the `marketplace-sources.json` entry
