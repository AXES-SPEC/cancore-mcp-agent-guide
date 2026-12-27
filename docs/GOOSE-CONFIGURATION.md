# Goose configuration

Goose supports local model providers and MCP extensions. Provider labels and configuration fields can change between releases, so use the current official documentation linked below as the source of truth.

## 1. Start Ollama

Make sure Ollama is running and the model is available:

```sh
ollama list
```

If needed, start the model once to confirm local inference works:

```sh
ollama run qwen2.5:3b
```

## 2. Select Ollama in Goose

Open Goose's configuration interface and select the Ollama provider. Choose the `qwen2.5:3b` model. If the model is not listed, confirm Ollama is running and that `ollama list` shows the exact model name.

Use the current Goose provider documentation for the correct provider URL, model selection, and any required context-length or tool-calling settings:

- https://block.github.io/goose/docs/getting-started/providers/

## 3. Add Cancore MCP as an extension

Use Goose's extension configuration instructions and the current Cancore MCP documentation. Do not copy an old configuration block blindly: package names, environment variables, and extension fields must match the current official release.

- Goose extensions: https://block.github.io/goose/docs/getting-started/using-extensions/
- Cancore MCP SDK: https://docs.cancore.io/sdk/mcp/

## 4. Validate safely

1. Restart or reload Goose after changing provider or extension settings.
2. Confirm Goose can respond using the local Qwen model.
3. Confirm the Cancore MCP extension starts without errors.
4. Begin with read-only or low-risk tools, if available.
5. Do not approve a write, transaction, signature, or permission change until you understand exactly what it will do.

## Troubleshooting

- **Model unavailable:** run `ollama list`, verify Ollama is running, and check the selected model identifier.
- **MCP process fails to start:** verify the runtime required by the current Cancore installation instructions, check the package name, and inspect Goose's extension logs.
- **Tool calls are unreliable:** a 3B model may not reliably follow complex tool schemas. Try simpler prompts, keep the task narrow, and verify every proposed action manually.
