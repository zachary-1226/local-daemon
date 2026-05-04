build:
    GOOS=linux GOARCH=arm GOARM=7 go build -ldflags "-s -w" -o daemon

copy: build
    scp ./daemon root@172.16.42.2:/usr/sbin/daemon
