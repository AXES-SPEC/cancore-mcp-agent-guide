# Connect Cancore MCP

Cancore's official MCP server package is `@cancore/mcp`. It runs over stdio and lets an agent queue requests for the wallet owner to review. The agent does not receive wallet keys or a signing tool.

Official reference: https://docs.cancore.io/sdk/mcp/

## 1. Configure the production endpoint

For production/mainnet, the official documented values are:

- `CANCORE_API_URL=https://api.cancore.io`
- `CANCORE_APP_URL=https://cancore.io`

For dev/test, Cancore documents the API host `https://api-dev.cancore.app`; set the corresponding app URL to the dev app URL shown in the current official documentation. The API and app URLs are separate settings. Do not guess or derive one from the other.

## 2. Install the MCP server in Goose

Follow [Goose configuration](GOOSE-CONFIGURATION.md). The command is:

```sh
npx -y @cancore/mcp
```

Pass the two environment variables above through Goose's extension configuration. The package can also be invoked directly from a compatible MCP client. Use the official Cancore page for client-specific examples.

## 3. Complete wallet consent

The first connection requires the wallet owner to approve a device-authorization request:

1. Ask the agent to connect the wallet using the Cancore connect tool.
2. The server returns a short user code and a consent-page URL.
3. Open the URL and compare the code displayed on the page with the code returned by the tool.
4. Approve only if the codes match and you initiated the request.
5. If the tool reports `pending`, continue the same authorization request; do not start a second one just because the wait period elapsed.

The grant is scoped to `agent:propose` and `agent:read`. It allows the agent to propose supported actions and inspect the intent queue; it does not grant general wallet, balance, or account access.

## 4. What the available tools do

The current official documentation lists these six tools:

- `cancore_connect_wallet` — start or resume wallet authorization
- `cancore_propose_autotrade` — queue a pool trade proposal
- `cancore_propose_order` — queue a cross-chain swap order proposal
- `cancore_propose_transfer` — queue a transfer proposal
- `cancore_intent_status` — check an intent's status
- `cancore_list_intents` — list intents awaiting a decision

A proposal is not an executed transaction. The wallet owner must review and sign/approve it in the wallet. Inspect the actual asset, network, destination, amount, and quote in the wallet before approving.

## 5. Grant file and revocation

On Unix-like systems, the documented default grant file is:

```text
~/.config/cancore-mcp/grants.json
```

Cancore documents file mode `0600`. The grant is stored locally, keyed by API base URL, and is not returned to the model. The documentation explicitly notes that the file is not encrypted at rest and can be read by processes running as the same OS user.

Revoke the grant from the wallet's Sessions screen. Treat the grant file as a credential: do not share it, upload it, or commit it. On Windows, protect the corresponding user data location with your account's file permissions; confirm the actual path for your installed runtime rather than assuming the Unix path.

## 6. Common authorization responses

- `401`: the grant is no longer accepted (for example, revoked or expired); reconnect when prompted.
- `403`: the grant may be valid but lacks the required scope, or the proposal surface may be disabled for that environment.
- A different code on the consent page: decline the request.
- No browser opens: copy/open the consent URL returned by the tool manually.

## Security boundary

The agent can ask; the owner decides. Never share a seed phrase or private key with the model or MCP server. Do not enable unattended signing. Local model inference does not mean the Cancore request or wallet interaction stays offline.
