# Installation

This guide targets Linux, macOS, and Windows. Commands are separated by platform. The Debian 13 path is the initial reference setup; macOS and Windows instructions should be treated as unverified until tested on those systems.

## 1. Install Ollama

Install Ollama using the official instructions for your operating system: https://ollama.com/download

After installation, open a terminal and confirm it is available:

```sh
ollama --version
```

If the command is not found, restart the terminal and check that the Ollama installation directory is on your PATH.

## 2. Download Qwen 2.5:3B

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

## 3. Install Goose

Follow the official Goose installation instructions for your operating system: https://block.github.io/goose/docs/getting-started/installation/

Verify the installation using the command documented for your selected installation method. On standard CLI installations this is typically:

```sh
goose --version
```

If the command is not found, reopen the terminal and check the installer's PATH instructions.

## 4. Platform notes

### Linux

Use your distribution's supported package or installer from the official Ollama and Goose documentation. On Debian-based systems, avoid copying commands intended for a different distribution without checking package compatibility.

### macOS

Install the macOS builds from the official Ollama and Goose installation pages. If using Homebrew, use only commands currently documented by the respective project.

### Windows

Install the Windows version of Ollama and follow Goose's current Windows/CLI instructions. Use PowerShell for the commands above unless the Goose documentation specifies another shell. If a command is unavailable, check whether the installer requires a new terminal session or PATH update.

## 5. Hardware and model expectations

Qwen 2.5:3B is a small model, but actual speed and tool-use reliability depend on available memory, CPU/GPU, quantization, context length, and workload. A model loading successfully does not prove that it will reliably select or correctly call every MCP tool. Test tool use with low-risk read-only actions before enabling any write-capable workflow.

## Next

Continue with [Goose configuration](GOOSE-CONFIGURATION.md), then [Cancore MCP connection](CANCORE-CONNECTION.md).
