FROM node:22-slim

WORKDIR /app

# Install pnpm globally
RUN npm install -g pnpm@10 --no-fund --no-audit

# Copy everything (node_modules, mobile, dist, etc. excluded via .dockerignore)
COPY . .

# Install all workspace dependencies
RUN pnpm install --no-frozen-lockfile

# Build the Vite web-admin
RUN pnpm --filter @workspace/web-admin run build

# Make startup script executable
RUN chmod +x start.sh

EXPOSE 8080

CMD ["./start.sh"]
