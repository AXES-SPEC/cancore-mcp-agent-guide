# Goose configuration

Goose can use locally installed Ollama models and connect to MCP servers as extensions.

## 1. Configure Ollama as the model provider

First confirm the model is installed:

```sh
ollama list
```

Then run:

```sh
goose configure
```

Choose **Configure Providers**, select **Ollama**, and use the local Ollama host (normally `http://localhost:11434`). Enter the model identifier `qwen2.5:3b` if Goose does not discover it automatically.

The Goose documentation notes that locally installed Ollama models appear automatically in the model selector. If the model is not listed, check Ollama is running and enter the model ID manually.

## 2. Add Cancore as a command-line extension

Run:

```sh
goose configure
```

Choose **Add Extension** → **Command-Line Extension**. Use these values:

- Name: `Cancore MCP`
- Command: `npx`
- Arguments: `-y`, `@cancore/mcp`
- Timeout: `300` seconds (or a value appropriate to your connection)
- Environment variables:
  - `CANCORE_API_URL` = `https://api.cancore.io`
  - `CANCORE_APP_URL` = `https://cancore.io`

The server uses stdio transport. Do not wrap it in a shell script that writes status messages to stdout; stdout is reserved for MCP protocol messages.

## 3. Optional YAML configuration

Goose's macOS/Linux config file is normally `~/.config/goose/config.yaml`. Windows uses `%APPDATA%\\Block\\goose\\config\\config.yaml`. You can add an extension entry like this, adapting the indentation if merging into an existing file:

```yaml
extensions:
  cancore:
    name: Cancore MCP
    cmd: npx
    args:
      - -y
      - "@cancore/mcp"
    envs:
      CANCORE_API_URL: "https://api.cancore.io"
      CANCORE_APP_URL: "https://cancore.io"
    enabled: true
    type: stdio
    timeout: 300
```

Prefer the interactive `goose configure` flow if you are unfamiliar with YAML. Do not overwrite your entire Goose configuration file.

## 4. Validate safely

1. Restart or reload Goose after changing provider or extension settings.
2. Confirm Goose responds using the local Qwen model.
3. Confirm the Cancore MCP extension starts without errors.
4. Start with a read-only status/list operation where appropriate.
5. Review every proposed operation in the Cancore wallet before approving it.

## Model limitations

Qwen 2.5:3B is a small model. Tool selection and structured argument generation may be less reliable than with larger models. Keep prompts narrow and verify every argument, amount, network, and destination yourself.

References:
- [Goose provider setup](https://goose-docs.ai/docs/getting-started/providers/)
- [Goose extensions](https://goose-docs.ai/docs/getting-started/using-extensions/)
- [Goose configuration files](https://goose-docs.ai/docs/guides/config-files/)
