# agent-qa

Connect Claude Code to [Agent QA](https://github.com/vostride/agent-qa), a QA toolkit for AI agents that coordinates natural-language API, CLI, browser, and mobile test plans and retains video and network evidence.

## Requirements

- Node.js 24 or newer
- `npx` on `PATH`
- Any model, browser, or device-provider credentials required by the test plan you run

## Install

```bash
/plugin install agent-qa@quality-engineering-skills
```

The plugin starts Agent QA's documented stdio MCP entry point with:

```bash
npx -y agent-qa@latest mcp
```

## Verify

Inside Claude Code, run:

```text
/mcp
```

You should see `agent-qa` listed. Agent QA's own CLI is also available through `npx agent-qa`.

## Notes

- This wrapper only provides the MCP wiring; Agent QA itself is maintained in the [upstream repository](https://github.com/vostride/agent-qa).
- The current Agent QA release is source-available under FSL-1.1-ALv2, not OSI open source. Each release converts to Apache-2.0 two years after publication.
- Model, browser, and device providers may charge separately.
- See the [Agent QA documentation](https://vostride.com/docs/agent-qa) for configuration and test-plan guidance.
