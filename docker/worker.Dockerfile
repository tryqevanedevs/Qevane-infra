FROM node:22-bookworm-slim
WORKDIR /app
COPY .sources/Qevane-node/src ./src
COPY .sources/Qevane-node/package.json ./
RUN mkdir -p /data && chown node:node /data
USER node
CMD ["node","src/main.js"]
