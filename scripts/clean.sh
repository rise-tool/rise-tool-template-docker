#!/usr/bin/env bash

#
# 开启严格模式
#
set -euo pipefail

#
# 设置公共路径
#
# PROJECT_ROOT_PATH  项目 root 路径
#
PROJECT_ROOT_PATH="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

#
# 加载任务函数
#
source "${PROJECT_ROOT_PATH}/scripts/common/tasks.sh"

#
# 执行项目清理
#
task_exec_compose_clean_containers
task_exec_compose_clean_images
