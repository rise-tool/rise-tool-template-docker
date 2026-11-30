#!/usr/bin/env bash

#
# 公共路径
#
# PROJECT_ROOT_PATH        项目 root 路径
# PROJECT_ENVS_PATH        项目 envs 目录路径
# COMPOSE_BUILD_YAML_PATH  Docker Compose 镜像构建配置文件路径
# COMPOSE_SERVE_YAML_PATH  Docker Compose 实例运行配置文件路径
#
PROJECT_ROOT_PATH="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
PROJECT_ENVS_PATH="${PROJECT_ROOT_PATH}/envs"
COMPOSE_BUILD_YAML_PATH="${PROJECT_ROOT_PATH}/compose.build.yaml"
COMPOSE_SERVE_YAML_PATH="${PROJECT_ROOT_PATH}/compose.serve.yaml"

#
# 公共变量
#
# COMPOSE_INSTANCE_PREF  Docker Compose 实例名称前缀
# COMPOSE_INSTANCE_NAME  Docker Compose 实例名称（项目名称）
# COMPOSE_ENV_FILE_PATH  Docker Compose 实例 env 文件路径
#
COMPOSE_INSTANCE_PREF="rise-service-template"
COMPOSE_INSTANCE_NAME=""
COMPOSE_ENV_FILE_PATH=""

#
# 加载工具
#
source "${PROJECT_ROOT_PATH}/scripts/common/utils.sh"

#
# 任务函数 - 解析命令参数
#
task_parse_command_args() {
  # 定义内部变量
  local label=""
  # 循环读取参数
  while (($#)); do
    local arg_key="${1:-}"
    local arg_val="${2:-}"
    case "$arg_key" in
      --label)
        util_check_not_empty "arg" "$arg_key" "$arg_val"
        label="${arg_val,,}"
        shift 2
        ;;
      *)
        util_throw_error "命令参数 $arg_key 不支持！"
        ;;
    esac
  done
  # 校验命令参数是否为空
  util_check_not_empty "arg" "--label" "$label"
  # 更新 Docker Compose 实例名称（项目名称）
  COMPOSE_INSTANCE_NAME="${COMPOSE_INSTANCE_PREF}-${label}"
  # 更新 Docker Compose 实例 env 文件路径
  COMPOSE_ENV_FILE_PATH="${PROJECT_ENVS_PATH}/${label}.env"
  # 校验环境变量文件路径
  util_check_file_exists "$COMPOSE_ENV_FILE_PATH"
}

#
# 任务函数 - 执行项目构建
#
task_exec_compose_build() {
  # 执行项目构建
  docker compose -f "$COMPOSE_BUILD_YAML_PATH" build
}

#
# 任务函数 - 执行服务启动
#
task_exec_compose_start() {
  # 解析命令行参数
  task_parse_command_args "$@"
  # 执行服务启动
  docker compose \
    -f "$COMPOSE_SERVE_YAML_PATH" \
    -p "$COMPOSE_INSTANCE_NAME" \
    --env-file "$COMPOSE_ENV_FILE_PATH" \
    up -d --no-build
}

#
# 任务函数 - 执行服务关闭
#
task_exec_compose_close() {
  # 解析命令行参数
  task_parse_command_args "$@"
  # 执行服务关闭
  docker compose \
    -f "$COMPOSE_SERVE_YAML_PATH" \
    -p "$COMPOSE_INSTANCE_NAME" \
    --env-file "$COMPOSE_ENV_FILE_PATH" \
    stop
}

#
# 任务函数 - 执行服务重启
#
task_exec_compose_rerun() {
  # 解析命令行参数
  task_parse_command_args "$@"
  # 定义内部变量
  local compose=(
    docker compose \
      -f "$COMPOSE_SERVE_YAML_PATH" \
      -p "$COMPOSE_INSTANCE_NAME" \
      --env-file "$COMPOSE_ENV_FILE_PATH"
  )
  # 执行服务关闭
  "${compose[@]}" stop
  # 执行服务启动
  "${compose[@]}" up -d --no-build
}

#
# 任务函数 - 执行项目清理（Docker Containers）
#
task_exec_compose_clean_containers() {
  # 定义内部变量
  local env_file_path
  local instance_name
  local container_ids
  # 循环所有 env 文件
  for env_file_path in "$PROJECT_ENVS_PATH"/*.env; do
    # env 文件不存在，跳过清理
    [[ -f "$env_file_path" ]] || continue
    # 拼接 Docker Compose 实例名称（项目名称）
    instance_name="${COMPOSE_INSTANCE_PREF}-$(basename "$env_file_path" .env)"
    # 按 Compose 项目标签查询该实例的全部容器 ID（含已停止容器）
    container_ids="$(
      docker container ls -aq --filter "label=com.docker.compose.project=$instance_name"
    )"
    # Docker 容器 ID 不存在，跳过清理
    [[ -n "$container_ids" ]] || continue
    # 关闭实例服务，执行清理
    docker compose \
      -f "$COMPOSE_SERVE_YAML_PATH" \
      -p "$instance_name" \
      --env-file "$env_file_path" \
      down --remove-orphans
  done
}

#
# 任务函数 - 执行项目清理（Docker Images）
#
task_exec_compose_clean_images() {
  # 定义内部变量
  local image_all
  local image_ref
  local image_ids
  # 获取构建配置声明的镜像引用并去重
  image_all="$(
    docker compose -f "$COMPOSE_BUILD_YAML_PATH" config --images | sort -u
  )"
  # 逐个删除本机存在的项目镜像
  while IFS= read -r image_ref; do
    # Docker 镜像 ref 不存在，跳过清理
    [[ -n "$image_ref" ]] || continue
    # 查询 Docker 镜像 ID
    image_ids="$(
      docker image ls --quiet --filter "reference=$image_ref"
    )"
    # Docker 镜像 ID 不存在，跳过清理
    [[ -n "$image_ids" ]] || continue
    # 镜像存在，执行清理
    docker image rm "$image_ref"
  done <<< "$image_all"
}
