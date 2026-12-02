# rise-tool-template-docker

这是一个 Docker Compose 通用服务的项目模板

## Usage

### 项目构建

```bash
#
# 执行项目构建
#
sudo bash scripts/build.sh
```

### 服务管理

#### 命令参数

|参数名称|参数含义|是否必须|默认值|可选值|
|:-:|:-:|:-:|:-:|:-:|
|--label|目标实例标签|是|——|test1, test2|

#### 服务启动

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

#### 服务关闭

```bash
#
# 例如：要关闭 rise-service-template-test1 实例
#
sudo bash scripts/close.sh --label test1
```

#### 服务重启

```bash
#
# 例如：要重启 rise-service-template-test1 实例
#
sudo bash scripts/rerun.sh --label test1
```

### 项目清理

```bash
#
# 执行项目清理
#
sudo bash scripts/clean.sh
```

## Development

### 版本管理

```bash
#
# 创建版本分支
#
git checkout main
git pull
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
