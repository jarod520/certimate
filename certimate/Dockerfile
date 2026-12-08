# Certimate Home Assistant Add-on
#
# 构建说明：
# - 从上游 Certimate 官方 release 的源码包构建（不内置任何预编译二进制）。
# - CERTIMATE_VERSION 由 .github/workflows/sync-upstream.yml 跟随上游 release 自动更新，
#   也可在构建时用 --build-arg CERTIMATE_VERSION=x.y.z 覆盖。
# - 只构建 amd64 / aarch64（上游 Web UI 的 lightningcss 不支持 armv7）。

ARG BUILD_FROM=alpine:3.21
ARG CERTIMATE_VERSION=0.4.39

# ---------- 阶段 1：下载上游源码 ----------
# 注意：pkg/sdk3rd-forked 是 git 子模块（.deps-repo-go 仓库），GitHub
# 生成的源码包里它是空目录；go.mod 的 replace 指向它下面的本地路径，
# 所以必须另外把它克隆进来，否则 go build 会报 replacement directory
# does not exist。该仓库是公开的，走 HTTPS 克隆。
FROM alpine:3.21 AS source
ARG CERTIMATE_VERSION
WORKDIR /src
RUN apk add --no-cache wget git ca-certificates \
    && wget -q "https://github.com/certimate-go/certimate/archive/refs/tags/v${CERTIMATE_VERSION}.tar.gz" -O certimate.tar.gz \
    && tar xzf certimate.tar.gz --strip-components=1 \
    && rm certimate.tar.gz \
    && rm -rf pkg/sdk3rd-forked \
    && git clone --depth 1 --branch main https://github.com/certimate-go/.deps-repo-go.git pkg/sdk3rd-forked

# ---------- 阶段 2：构建 Web UI ----------
# 注意：必须复制完整源码，不能只复制 ui/ —— vite.config.ts 要读
# ../internal/app/app.go 里的 AppVersion，只拷 ui/ 会报
# "Could not read app version: ENOENT"（上游 Dockerfile 也是整仓复制）。
FROM node:24-alpine AS webui-builder
WORKDIR /src
COPY --from=source /src /src
RUN cd /src/ui \
    && npm ci \
    && npm run build

# ---------- 阶段 3：构建 Go 服务端 ----------
FROM golang:1.25-alpine AS server-builder
ARG CERTIMATE_VERSION
WORKDIR /src
COPY --from=source /src /src
COPY --from=webui-builder /src/ui/dist /src/ui/dist
ENV CGO_ENABLED=0
RUN go build -trimpath -ldflags="-s -w" -o /certimate .

# ---------- 阶段 4：运行镜像（HA add-on 基础镜像） ----------
FROM ${BUILD_FROM}
COPY --from=server-builder /certimate /usr/bin/certimate
COPY run.sh /
RUN apk add --no-cache jq \
    && chmod a+x /run.sh
WORKDIR /data
CMD ["/run.sh"]
