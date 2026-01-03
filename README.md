# Penpot MCP Docker Compose

Docker Compose setup for running [Penpot MCP server](https://github.com/penpot/penpot-mcp) with a single command.

## What is this?

This repository provides Docker configuration to run the official Penpot MCP server without manual setup. Simply run `docker compose up` to start the server with external access enabled.

## Usage

### 1. Start the server

```bash
docker compose up -d
```

The server will be available on ports 4400-4403.

### 2. Configure Claude Code

Add to your `.mcp.json`:

```json
{
  "mcpServers": {
    "penpot": {
      "type": "http",
      "url": "http://localhost:4401/mcp"
    }
  }
}
```

### 3. Connect from Penpot

In Penpot's Plugin Manager, add:

```
http://localhost:4400/manifest.json
```

For detailed instructions, see the [official documentation](https://github.com/penpot/penpot-mcp?tab=readme-ov-file#2-load-the-plugin-in-penpot-and-establish-the-connection).

## What it does

- Clones the official penpot-mcp repository
- Configures vite server to accept external connections (0.0.0.0)
- Installs dependencies and starts all services
- Exposes ports 4400-4403 for MCP, WebSocket, and REPL interfaces
