# rise-tool-template-docker

这是一个 Docker Compose 通用服务的项目模板

## Configuration

### 1. 环境变量

|变量名称|变量含义|默认值|可选值|
|:-:|:-:|:-:|:-:|
|——|——|——|——|

### 2. 命令参数

|参数名称|参数含义|默认值|可选值|
|:-:|:-:|:-:|:-:|
|--label|目标实例标签（启动、关闭、重启时必填）|——|——|

## Usage

### 1. 构建项目

```bash
#
# 执行项目构建
#
sudo bash scripts/build.sh
```

### 2. 启动服务

```bash
#
# 例如：要启动 rise-service-template-test1 实例
#
# 第一步：设置密钥（如果已经设置，可跳过）
#
umask 077 && \
mkdir -p secrets/test1 && \
echo "xxx" > secrets/test1/server_username.txt && \
echo "xxx" > secrets/test1/server_password.txt

#
# 第二步：启动服务
#
sudo bash scripts/start.sh --label test1
```

### 3. 关闭服务

```bash
#
# 例如：要关闭 rise-service-template-test1 实例
#
sudo bash scripts/close.sh --label test1
```

### 4. 重启服务

```bash
#
# 例如：要重启 rise-service-template-test1 实例
#
sudo bash scripts/rerun.sh --label test1
```

### 5. 清理项目

```bash
#
# 执行项目清理
#
sudo bash scripts/clean.sh
```

## Development

### 1. 版本管理

```bash
#
# 创建版本分支
#
git checkout main
git checkout -b version/v1.0.0
git push origin version/v1.0.0

#
# 创建版本标签
#
git tag -a v1.0.0 -m "首个正式版本"

#
# 查看当前版本（可选）
#
git show v1.0.0

#
# 推送版本标签
#
git push origin v1.0.0
```
