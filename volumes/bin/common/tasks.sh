#!/usr/bin/env sh

#
# 加载工具
#
. "/workspace/bin/common/utils.sh"

#
# 定义路径
#
# SEC_PATH  密钥目录路径
# TPL_PATH  配置模板路径
# OUT_PATH  配置渲染路径
#
SEC_PATH="/run/secrets"
TPL_PATH="/workspace/run/etc/app.secret.json.template"
OUT_PATH="/workspace/run/etc/app.secret.json"

#
# 任务函数 - 启动应用服务
#
task_start_app() {
  # 从 Compose 挂载的密钥文件读取用户名和密码
  SERVER_USERNAME=$(cat "$SEC_PATH/server_username")
  SERVER_PASSWORD=$(cat "$SEC_PATH/server_password")
  # 校验参数是否为空
  util_require_nonempty "SERVER_USERNAME" "$SERVER_USERNAME"
  util_require_nonempty "SERVER_PASSWORD" "$SERVER_PASSWORD"
  # 导出变量，供 envsubst 渲染模板
  export SERVER_USERNAME SERVER_PASSWORD
  # 校验模板文件是否存在
  util_require_file "$TPL_PATH"
  # 渲染模板文件
  umask 077
  envsubst '$SERVER_USERNAME $SERVER_PASSWORD' < "$TPL_PATH" > "$OUT_PATH"
  # 将输出文件的权限设为 600，包括已存在的文件
  chmod 600 "$OUT_PATH"
  # 启动 node 服务
  exec node "/workspace/run/app/main.js"
}
