#!/usr/bin/env sh

#
# 加载工具
#
source "/workspace/bin/common/utils.sh"

#
# 任务函数 - 启动应用服务
#
task_start_app() {
  # 定义内部变量
  local SEC_PATH="/run/secrets"
  local TPL_PATH="/workspace/tmp/app.secret.template.json"
  local OUT_PATH="/workspace/run/etc/app.secret.json"
  # 读取 secret（只读文件，读完即用）
  SERVER_USERNAME=$(cat "$SEC_PATH/server_username")
  SERVER_PASSWORD=$(cat "$SEC_PATH/server_password")
  # 校验参数是否为空
  util_check_not_empty "SERVER_USERNAME" "$SERVER_USERNAME"
  util_check_not_empty "SERVER_PASSWORD" "$SERVER_PASSWORD"
  # ??
  export SERVER_USERNAME SERVER_PASSWORD
  # 校验模板文件是否存在
  util_check_file_exists "$TPL_PATH"
  # 渲染模板文件
  umask 077
  envsubst '$SERVER_USERNAME $SERVER_PASSWORD' < "$TPL_PATH" > "$OUT_PATH"
  # ???
  chmod 600 "$OUT_PATH"
  # ???
  exec node "/workspace/run/app/main.js"
}
