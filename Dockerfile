FROM docker.code.firfe.work/node:20.20.0-alpine3.23 AS build
WORKDIR /app

# 先复制依赖文件
COPY 代码/package*.json ./
COPY 代码/pnpm-*.yaml ./
RUN npm config set registry https://registry.npmmirror.com && \
    npm uninstall electron electron-builder && \
    npm install

# 再复制全部文件
COPY 代码 .

RUN npm run build

RUN chmod -R 777 /app/docs

FROM docker.code.firfe.work/lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY --from=build /app/docs /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5179" ]

# 暴露端口
EXPOSE 5179

LABEL 原项目地址="https://github.com/setube/taoyuan"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/taoyuan"
LABEL Gitee主页="https://gitee.com/firfe/taoyuan"

# docker buildx build --platform linux/amd64 --tag firfe/taoyuan:1.7.0 --load .
# docker buildx build --platform linux/arm64 --tag firfe/taoyuan:1.7.0-arm64 --load .

