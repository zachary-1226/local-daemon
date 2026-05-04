# local-daemon

一个用于实时 Web 与主机通信的本地守护程序。

## 如何运行

使用以下命令构建并运行该守护程序：
```bash
go build -o daemon daemon.go
./daemon
```
或使用 `Justfile`：
```bash
just build
```
