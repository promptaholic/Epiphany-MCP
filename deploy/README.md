# Epiphany MCP Server Deployment

## Local Testing

```bash
cd deploy
./test-local.sh
```

Access at: http://localhost:8080/sse

## Quick Deploy (ngrok)

```bash
cd deploy
./deploy-ngrok.sh
```

Copy the ngrok URL and paste into ElevenLabs MCP config.

## Docker

```bash
cd deploy
docker-compose up -d
```

Server runs on: http://localhost:8080/sse

## Production Deployment

### Railway

1. Push this repo to GitHub
2. Create new Railway project
3. Connect GitHub repo
4. Set environment variable: EPIPHANY_API_KEY
5. Deploy automatically detects Dockerfile
6. Get public URL from Railway dashboard
7. Add `/sse` to URL for ElevenLabs

### Render

1. Create new Web Service
2. Connect GitHub repo
3. Build command: `npm install && npm install -g mcp-proxy`
4. Start command: `mcp-proxy --port 8080 node epiphany-mcp-server.js`
5. Set environment variable: EPIPHANY_API_KEY
6. Get public URL
7. Add `/sse` to URL for ElevenLabs

### Linux Server (systemd)

```bash
# Copy service file
sudo cp epiphany-mcp.service /etc/systemd/system/

# Reload systemd
sudo systemctl daemon-reload

# Start service
sudo systemctl start epiphany-mcp

# Enable on boot
sudo systemctl enable epiphany-mcp

# Check status
sudo systemctl status epiphany-mcp
```

Then use reverse proxy (nginx/caddy) to expose HTTPS.

## ElevenLabs Integration

1. Go to: ElevenLabs Dashboard → MCP Integrations
2. Click "Add Custom MCP Server"
3. Fill in:
   - Name: Epiphany Booking
   - Description: VSL booking automation
   - Server URL: YOUR_URL/sse
   - Secret Token: (optional)
4. Test connection
5. Add to your agent

## Troubleshooting

**Server won't start:**
```bash
# Check if port 8080 is in use
lsof -i :8080

# Check logs
journalctl -u epiphany-mcp -f
```

**ElevenLabs can't connect:**
- Ensure URL is HTTPS (not HTTP)
- Check CORS headers
- Verify /sse endpoint works: `curl YOUR_URL/sse`

**API key errors:**
- Verify EPIPHANY_API_KEY is set
- Check key format: should start with `ep_`
