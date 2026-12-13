# 使用 Alpine 精简 Node 基础镜像，大幅缩小上传给 NexaCloud 的镜像体积
FROM node:22-alpine

WORKDIR /app

# 仅复制运行与安装内核所需文件
COPY package.json server.js ./
COPY scripts ./scripts

ARG NC_ENV_HASH

# 构建阶段下载并校验官方 Xray-core 二进制
RUN node scripts/download-xray.js

ENV NODE_ENV=production PORT=3000 HOSTNAME=0.0.0.0
EXPOSE 3000

CMD ["node", "server.js"]
