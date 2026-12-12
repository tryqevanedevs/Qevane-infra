FROM node:22-bookworm-slim
WORKDIR /app
COPY .sources/Qevane-integration/fixtures/rpc.js ./rpc.mjs
RUN sed -i "s/,'127.0.0.1');/,'0.0.0.0');/" rpc.mjs
USER node
CMD ["node","rpc.mjs"]
