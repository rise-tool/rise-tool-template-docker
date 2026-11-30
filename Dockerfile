#
# 设置基础镜像
#
FROM rockylinux:9-minimal

#
# 安装基础环境（Node.js 24 LTS）
#
RUN microdnf module enable nodejs:24 -y && \
    microdnf install -y --nodocs nodejs && \
    microdnf clean all

#
# 设置工作目录
#
WORKDIR /workspace

#
# 部署应用服务
#
COPY app package.json pnpm-lock.yaml /workspace/run/
RUN npm install -g pnpm && \
    cd /workspace/run && \
    pnpm install

#
# 设置启动脚本
#
RUN chmod 0755 /workspace/bin/entrypoint.sh
ENTRYPOINT ["/workspace/bin/entrypoint.sh"]
