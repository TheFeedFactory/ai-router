FROM node:24-alpine

# The node image tag lags the Alpine repository; pull the current OS patches.
RUN apk upgrade --no-cache

WORKDIR /app

COPY package*.json ./
# npm is only needed to install; it is removed afterwards because the npm bundled with the
# node image carries vulnerable libraries (pacote, sigstore, tar, ip-address) and the app runs without it.
RUN npm ci --omit=dev && npm cache clean --force \
    && rm -rf /usr/local/lib/node_modules/npm /usr/local/bin/npm /usr/local/bin/npx

COPY . .

EXPOSE 3000

USER node

CMD ["node", "index.js"]
