# Installation

This guide targets Linux, macOS, and Windows. Commands are separated by platform where needed. Debian 13 is the initial reference environment; macOS and Windows instructions should be treated as unverified until tested on those systems.

## 1. Install Ollama

Install Ollama using the official instructions for your operating system:

https://ollama.com/download

After installation, open a new terminal and confirm it is available:

```sh
ollama --version
```

If the command is not found, restart the terminal and check the installationer's PATH instructions.

## 2. Install Node.js

The Cancore MCP server is launched with `npx`, which is provided by npm with Node.js. Install a current supported Node.js LTS release from:

https://nodejs.org/en/download

Open a new terminal and verify both commands:

```sh
node --version
npx --version
```

On Windows, use PowerShell unless the official installer or Goose documentation specifies another shell. On Linux and macOS, use your preferred terminal.

## 3. Download Qwen 2.5:3B

On Linux, macOS, Windows PowerShell, or another shell where Ollama is available, run:

```sh
ollama pull qwen2.5:3b
```

Confirm the model is present:

```sh
ollama list
```

Run a local test:

```sh
ollama run qwen2.5:3b
```

Type a short prompt, confirm the model responds, then exit the interactive session with `/bye`.

## 4. Install Goose

Follow the official Goose installation instructions for your operating system:

https://block.github.io/goose/docs/getting-started/installation/

Verify the installation using:

```sh
goose --version
```

If the command is not found, reopen the terminal and check the installer's PATH instructions.

## 5. Platform notes

### Linux

Use your distribution's supported package or installer from the official Ollama, Node.js, and Goose documentation. On Debian-based systems, avoid copying commands intended for a different distribution without checking package compatibility.

### macOS

Install the macOS builds from the official Ollama, Node.js, and Goose installation pages. If using Homebrew, use only commands currently documented by the respective project.

### Windows

Install the Windows versions of Ollama, Node.js, and Goose from their official installation pages. Use PowerShell for the commands above unless the Goose documentation specifies another shell. If a command is unavailable, check whether the installer requires a new terminal session or PATH update.

## 6. Hardware and model expectations

Qwen 2.5:3B is a small model, but actual speed and tool-use reliability depend on available memory, CPU/GPU, quantization, context length, and workload. A model loading successfully does not prove that it will reliably select or correctly call every MCP tool. Test tool use with low-risk actions before enabling any write-capable workflow.

## Next

Continue with [Goose configuration](GOOSE-CONFIGURATION.md), then [Cancore MCP connection](CANCORE-CONNECTION.md).
