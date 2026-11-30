#!/usr/bin/env sh

#
# 工具函数 - 打印错误日志
#
util_print_error() {
  # 打印错误日志
  echo "错误：${1:-}" >&2
}

#
# 工具函数 - 抛出异常
#
util_throw_error() {
  # 打印错误日志
  util_print_error "${1:-}"
  # 退出脚本
  exit 1
}

#
# 工具函数 - 校验文件是否存在
#
util_check_file_exists() {
  # 校验文件是否存在
  [ -f "${1:-}" ] || util_throw_error "文件 ${1:-} 不存在！"
}

#
# 工具函数 - 校验参数是否为空
#
util_check_not_empty() {
  # 校验参数是否为空
  [ -n "${2:-}" ] || util_throw_error "参数 ${1:-} 不能为空！"
}
