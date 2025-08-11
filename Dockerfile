# Stage 1: Build dependencies
FROM node:24-alpine AS builder

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm ci --omit=dev

# Copy app source
COPY . .

# Stage 2: Production image
FROM node:24-alpine

# Create non-root user
RUN addgroup -S app && adduser -S -G app app

# Set working directory
WORKDIR /app

# Copy only necessary files from builder
COPY --chown=app:app --from=builder /app ./

# Use non-root user
USER app

# Expose port
EXPOSE 3000

# Start app
CMD ["node", "app.js"]
