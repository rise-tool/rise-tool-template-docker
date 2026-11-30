#!/usr/bin/env sh

#
# 加载工具
#
source "/workspace/bin/common/utils.sh"

#
# 任务函数 - 启动应用服务
#
task_start_app() {
  exec node "/workspace/run/app/main.js"
}
