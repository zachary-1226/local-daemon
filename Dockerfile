# 使用适合 Go 1.23 的官方轻量级镜像
FROM golang:1.23-bookworm

# 全局设定工作目录为 /app
WORKDIR /app

# 将当前目录下的所有文件拷贝到容器的 /app 目录下
COPY . .

# 下载 Go 依赖项
RUN go mod download

# 构建守护程序的可执行文件
RUN go build -o daemon daemon.go

# 暴露服务的默认端口（5000）
EXPOSE 5000

# 容器启动时运行编译好的核心服务
CMD ["./daemon"]
