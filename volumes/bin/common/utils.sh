#!/usr/bin/env sh

#
# 工具函数 - 打印错误日志
#
util_print_error() {
  # 定义内部变量
  local error_message="${1:-}"
  # 打印错误日志
  echo "错误：$error_message" >&2
}

#
# 工具函数 - 抛出异常
#
util_throw_error() {
  # 定义内部变量
  local error_message="${1:-}"
  # 打印错误日志
  util_print_error "$error_message"
  # 退出脚本
  exit 1
}

#
# 工具函数 - 校验文件是否存在
#
util_check_file_exists() {
  # 定义内部变量
  local file_path="${1:-}"
  # 校验文件是否存在
  [ -f "$file_path" ] || util_throw_error "文件 $file_path 不存在！"
}

#
# 工具函数 - 校验参数是否为空
#
util_check_not_empty() {
  # 定义内部变量
  local key="${1:-}"
  local val="${2:-}"
  # 校验参数是否为空
  [ -n "$val" ] || util_throw_error "参数 $key 不能为空！"
}
