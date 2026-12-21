
FROM node:22-alpine

WORKDIR /app

# Update npm and its bundled dependencies
RUN npm install -g npm@latest \
    && npm cache clean --force

COPY package*.json ./

RUN npm ci --omit=dev \
    && npm cache clean --force

COPY src/ ./src/

ENV NODE_ENV=production

EXPOSE 3000

USER node

CMD ["node", "src/server.js"]
