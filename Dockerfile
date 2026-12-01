#
# 设置基础镜像
#
FROM rockylinux:9-minimal

#
# 安装系统依赖
#
# nodejs   Node.js 24 LTS
# npm      Node.js 包管理器
# gettext  envsubst 由 gettext 提供，入口脚本用它渲染配置模板
#
RUN microdnf module enable nodejs:24 -y && \
    microdnf install -y --nodocs nodejs npm gettext && \
    microdnf clean all

#
# 设置工作目录
#
WORKDIR /workspace/run

#
# 安装服务依赖
#
COPY package.json pnpm-lock.yaml ./
RUN npm install -g pnpm --allow-scripts=pnpm && \
    pnpm install --frozen-lockfile

#
# 部署服务应用
#
COPY app/ ./app/

#
# 设置启动脚本
#
ENTRYPOINT ["/bin/sh", "/workspace/bin/entrypoint.sh"]
