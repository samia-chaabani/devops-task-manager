
# Use Node.js LTS image
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install production dependencies
RUN npm ci --omit=dev

# Copy application source code
COPY server.js ./

# Expose application port
EXPOSE 3000

# Start the API
CMD ["npm", "start"]
