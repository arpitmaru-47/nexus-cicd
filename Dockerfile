FROM node:22-alpine 

# Update Alpine OS packages and npm toolchain
RUN apk upgrade --no-cache \
    && npm install -g npm@latest

WORKDIR /app    

COPY package*.json ./ 

RUN npm ci --omit=dev 

COPY src/ ./src/

ENV NODE_ENV=production 

EXPOSE 3000

USER node 

CMD ["node", "src/server.js"]