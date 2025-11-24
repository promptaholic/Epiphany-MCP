#!/bin/bash
# Deploy with ngrok tunnel

echo "🚀 Starting Epiphany MCP with ngrok..."
echo ""

# Start MCP server in background
mcp-proxy --port 8080 node ../epiphany-mcp-server.js &
MCP_PID=$!

# Wait for server to start
sleep 2

# Start ngrok
echo "Starting ngrok tunnel..."
ngrok http 8080 --log=stdout > ngrok.log &
NGROK_PID=$!

# Wait for ngrok to start
sleep 3

# Get ngrok URL
NGROK_URL=$(curl -s http://localhost:4040/api/tunnels | grep -o '"public_url":"https://[^"]*' | cut -d'"' -f4)

if [ -z "$NGROK_URL" ]; then
    echo "❌ Failed to get ngrok URL"
    kill $MCP_PID $NGROK_PID
    exit 1
fi

echo ""
echo "✅ MCP Server running!"
echo "✅ ngrok tunnel active"
echo ""
echo "================================================"
echo "📋 Copy this URL to ElevenLabs MCP config:"
echo ""
echo "   $NGROK_URL/sse"
echo ""
echo "================================================"
echo ""
echo "Press Ctrl+C to stop both services"

# Trap SIGINT and cleanup
trap "kill $MCP_PID $NGROK_PID; exit" INT

# Wait for user interrupt
wait
