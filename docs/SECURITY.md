# Security and approval model

This guide connects a local language model to external services through Goose and the Cancore MCP server. Local inference does not make external requests, wallet actions, or blockchain activity offline.

## Keep secrets out of the agent

- Never paste a seed phrase, private key, wallet password, recovery code, or API secret into a prompt.
- Do not commit `.env` files, credential files, Cancore grant files, logs containing tokens, or wallet data.
- Use a dedicated wallet or account with only the funds and permissions needed for testing.
- Store credentials using the operating system's normal secret-storage facilities where possible.
- Keep file permissions restrictive on Unix-like systems and use an account-specific protected directory on Windows.

## Review before approving

Treat every proposed transaction, signature, permission grant, and external action as untrusted until you have reviewed it. Verify the destination, network, asset, amount, contract or application, and requested permissions using a trusted source independent of the agent.

Cancore's MCP design queues proposals for the wallet owner; it does not give the agent a signing tool or private key. The owner must inspect and approve the request in the wallet. Never enable unattended signing or broad wallet permissions for convenience.

## Goose tool permissions

Goose's documentation states that it operates autonomously by default. Depending on enabled extensions and permissions, it may run commands or modify files without asking first. Review Goose's permission mode and tool permissions before using it with a real wallet or valuable account. Start with restrictive settings and approve only actions you understand.

## Understand the trust boundary

The local model generates suggestions. Goose coordinates the agent and tools. The MCP server mediates requests to Cancore. Cancore and the relevant network perform remote operations. Data may leave your computer whenever a tool contacts a remote service, even if model inference happens locally.

## Cancore grant file

Cancore documents its default Unix-like grant file as `~/.config/cancore-mcp/grants.json` with mode `0600`. The file is not encrypted at rest and can be read by processes running as the same OS user. Treat it as a credential: do not share it or commit it. Revoke access from the wallet's Sessions screen when no longer needed.

## Reporting problems

If you suspect a credential leak or unauthorized action, stop the agent, revoke affected credentials or permissions through the relevant official interface, and inspect account activity. Do not publish sensitive logs when asking for help.

## Scope

This document is general operational guidance, not a security audit or a guarantee that any particular wallet, MCP server, model, or operating system is secure.
