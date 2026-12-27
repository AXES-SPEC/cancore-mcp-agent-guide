# Installation

This guide targets Linux, macOS, and Windows. **The automated setup currently supports Debian 13 and compatible Debian/Ubuntu systems only.** macOS and Windows automation will be added after the Debian workflow is tested.

## Fast setup: Debian 13 / Ubuntu

The repository includes a setup script that checks for existing tools, installs missing prerequisites, downloads Qwen 2.5:3B, and configures Goose for Ollama and Cancore MCP.

1. Download the script from [scripts/setup-debian.sh](../scripts/setup-debian.sh) and inspect it before running.
2. In the directory where it was downloaded, run:

```sh
bash setup-debian.sh
```

The script asks for confirmation before making changes. It may request your sudo password to install missing system packages or start the Ollama service. It backs up an existing Goose configuration before updating it and keeps other configured providers and extensions.

It does **not** connect a wallet, request a seed phrase, or approve permissions. Wallet connection and consent remain manual.

## Manual installation: other platforms

Until the macOS and Windows setup scripts are available and tested, use the official installers below.

### 1. Install Ollama

https://ollama.com/download

### 2. Install Node.js

The Cancore MCP server is launched with `npx`, provided by npm with Node.js. Install a supported Node.js LTS release:

https://nodejs.org/en/download

### 3. Download Qwen 2.5:3B

```sh
ollama pull qwen2.5:3b
```

### 4. Install Goose

Follow the official installation instructions:

https://block.github.io/goose/docs/getting-started/installation/

### 5. Configure Goose

Follow [Goose configuration](GOOSE-CONFIGURATION.md), then complete the [Cancore MCP connection](CANCORE-CONNECTION.md).

## Hardware and model expectations

Qwen 2.5:3B is a small model, but actual speed and tool-use reliability depend on available memory, CPU/GPU, quantization, context length, and workload. A model loading successfully does not prove that it will reliably select or correctly call every MCP tool. Test tool use with low-risk actions before enabling any write-capable workflow.
