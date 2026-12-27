# Connect Cancore MCP

This document explains the connection workflow at a high level. Use the current Cancore documentation for exact package names, environment variables, commands, authorization steps, and supported tool names. These details can change between releases.

## Official references

- Cancore MCP SDK: https://docs.cancore.io/sdk/mcp/
- Cancore AI agent guide: https://docs.cancore.io/guides/ai-agent/
- Goose extensions: https://block.github.io/goose/docs/getting-started/using-extensions/

## Connection workflow

1. Read the Cancore MCP setup page and identify the currently supported installation method and runtime requirements.
2. Confirm the package source and version. Prefer the official package and avoid unofficial forks or copied binaries.
3. Add the MCP server to Goose using the extension format currently documented by Goose and Cancore.
4. Supply only the required, non-secret configuration values. Keep API credentials and authorization files out of prompts and source control.
5. Start or reload Goose and confirm the MCP server initializes successfully.
6. Complete Cancore's official authorization or device-approval flow, if required.
7. Verify the available tools and their permission requirements before using them.

## Environment selection

Use the production environment only when you intentionally want to interact with production services. If Cancore provides a development or test environment, use it for initial experiments and confirm the correct URLs in the official documentation before configuring the agent.

## Approval discipline

An MCP connection does not mean every operation is safe or automatically authorized. Read the tool description and requested scope, review any proposed action, and approve only what you intend. Never give the agent a seed phrase or private key.

## Do not assume

- Do not assume the MCP server is offline because the model runs locally.
- Do not assume a successful server startup means authorization is complete.
- Do not assume all tools are read-only.
- Do not assume a small local model will reliably interpret every tool response.
