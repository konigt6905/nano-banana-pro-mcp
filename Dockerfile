FROM node:20-slim

WORKDIR /app

# Copy package files
COPY package*.json ./
COPY tsconfig.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY src/ ./src/

# Build TypeScript
RUN npm run build

# Create output directory for generated images
RUN mkdir -p /output

# Set environment variables
ENV OUTPUT_DIR=/output
ENV NODE_ENV=production

# Run the MCP server
CMD ["node", "dist/index.js"]
