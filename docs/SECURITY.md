# Security and approval model

This guide connects a local language model to external services through Goose and the Cancore MCP server. Local inference does not make external requests, wallet actions, or blockchain activity offline.

## Keep secrets out of the agent

- Never paste a seed phrase, private key, wallet password, recovery code, or API secret into a prompt.
- Do not commit `.env` files, credential files, grant files, logs containing tokens, or wallet data.
- Use a dedicated wallet or account with only the funds and permissions needed for testing.
- Store credentials using the operating system's normal secret-storage facilities where possible.
- Keep file permissions restrictive on Unix-like systems and use an account-specific protected directory on Windows.

## Review before approving

Treat every proposed transaction, signature, permission grant, and external action as untrusted until you have reviewed it. Verify the destination, network, asset, amount, contract or application, and requested permissions using a trusted source independent of the agent.

Do not enable unattended signing or broad wallet permissions for convenience. Prefer explicit, per-action approval and the smallest available permission scope.

## Understand the trust boundary

The local model generates suggestions. Goose coordinates the agent and tools. The MCP server mediates requests to Cancore. Cancore and the relevant network perform the remote operations. Data may leave your computer whenever a tool contacts a remote service, even if model inference happens locally.

## Reporting problems

If you suspect a credential leak or unauthorized action, stop the agent, revoke affected credentials or permissions through the relevant official interface, and inspect account activity. Do not publish sensitive logs when asking for help.

## Scope

This document is general operational guidance, not a security audit or a guarantee that any particular wallet, MCP server, model, or operating system is secure.
