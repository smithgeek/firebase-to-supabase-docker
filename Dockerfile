FROM node:22.14.0-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json ./

RUN npm install

COPY server.js ./

CMD ["node", "server.js"]