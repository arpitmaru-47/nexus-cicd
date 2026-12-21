
FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY src/ ./src/


FROM node:22-alpine AS production

WORKDIR /app

# Apply available Alpine security updates
RUN apk upgrade --no-cache

# Copy only the application and production dependencies
COPY --from=builder --chown=node:node /app /app

ENV NODE_ENV=production

EXPOSE 3000

# npm and npx are not required at runtime
RUN rm -rf /usr/local/lib/node_modules/npm \
    /usr/local/bin/npm \
    /usr/local/bin/npx \
    /root/.npm \
    /home/node/.npm

USER node

CMD ["node", "src/server.js"]
