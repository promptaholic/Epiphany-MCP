#!/bin/bash
# Test MCP server locally

echo "Starting Epiphany MCP server on port 8080..."
echo "SSE endpoint: http://localhost:8080/sse"
echo "Press Ctrl+C to stop"
echo ""

mcp-proxy --port 8080 node ../epiphany-mcp-server.js
