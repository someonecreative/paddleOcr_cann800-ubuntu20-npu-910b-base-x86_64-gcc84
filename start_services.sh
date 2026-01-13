#!/bin/bash
echo "正在准备环境..."
echo "启动 Supervisor 管理的服务..."
# 运行 supervisord
exec supervisord -c /etc/supervisord.conf
