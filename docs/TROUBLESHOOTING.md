# Troubleshooting

## Ollama problems

### Goose cannot see `qwen2.5:3b`

Run:

```sh
ollama list
```

If the model is missing, pull it again:

```sh
ollama pull qwen2.5:3b
```

Confirm Ollama is running and use the local endpoint `http://localhost:11434` in Goose. Restart the terminal or Goose after installation or PATH changes.

### Model answers but does not call tools reliably

A small model may struggle with complex tool descriptions or structured arguments. Use short, explicit prompts, ask it to summarize the intended action before proposing it, and manually verify every argument. Do not treat a plausible explanation as proof that a tool call was correct.

## Goose extension problems

### Cancore extension does not start

- Confirm Node.js and `npx` are installed and available in the same environment Goose uses.
- Check that the extension command is `npx` and its arguments are `-y` and `@cancore/mcp`.
- Confirm the environment variable names and URLs are spelled correctly.
- Check Goose's extension logs for the actual process error.
- Do not add debug output to stdout for an stdio MCP server; stdout is reserved for protocol messages.

### Extension starts but wallet is not connected

Run the Cancore wallet connection flow. A successful extension startup does not mean the wallet owner has approved a grant.

## Cancore authorization problems

- **Consent code mismatch:** decline the request. Do not approve it.
- **Browser did not open:** manually open the consent URL returned by the connect tool.
- **Authorization is pending:** resume the same request instead of starting a second request.
- **401 response:** the grant is revoked or expired; reconnect when prompted.
- **403 response:** check whether the grant has the required scope and whether the proposal surface is enabled on the selected environment.

## Network and environment problems

Confirm that `CANCORE_API_URL` and `CANCORE_APP_URL` both point to the same intended environment. They are separate settings and should not be inferred from each other. Check DNS, proxy, firewall, and TLS connectivity if the MCP process cannot reach the service.

## Safe support checklist

When asking for help, share the operating system, Goose version, Node.js version, Ollama version, model identifier, the exact non-secret error text, and which environment you selected. Remove tokens, grant files, private keys, seed phrases, personal wallet details, and other credentials from logs before sharing.
