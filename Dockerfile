# Use Node.js 22 LTS as base image
FROM node:22-slim

# Install git (required for cloning)
RUN apt-get update && \
    apt-get install -y git && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Clone Penpot repository
RUN git clone https://github.com/penpot/penpot-mcp.git /app

# Modify penpot-plugin/vite.config.ts to accept external connections
RUN node -e "\
const fs = require('fs'); \
let config = fs.readFileSync('penpot-plugin/vite.config.ts', 'utf8'); \
config = config.replace(/(defineConfig\s*\(\s*{)/, '\$1\n  server: {\n    host: \"0.0.0.0\",\n    port: 4400,\n  },'); \
config = config.replace(/(preview:\s*{)/, '\$1\n    host: \"0.0.0.0\",'); \
fs.writeFileSync('penpot-plugin/vite.config.ts', config); \
console.log('✓ vite.config.ts modified successfully');"

# Install dependencies
RUN npm install

# Expose required ports
# 4400-4403: MCP Server, WebSocket, and REPL interfaces
EXPOSE 4400 4401 4402 4403

# Run the bootstrap command which installs, builds, and starts all services
CMD ["npm", "run", "bootstrap"]
