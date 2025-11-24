FROM node:18-slim

# Install mcp-proxy
RUN npm install -g mcp-proxy

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy server code
COPY epiphany-mcp-server.js ./

# Expose port
EXPOSE 8080

# Set environment
ENV NODE_ENV=production

# Run via mcp-proxy
CMD ["mcp-proxy", "--port", "8080", "node", "epiphany-mcp-server.js"]
