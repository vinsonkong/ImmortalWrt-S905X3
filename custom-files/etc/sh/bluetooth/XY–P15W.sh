#!/bin/bash

TARGET_MAC="DA:11:BF:F8:71:17"

# 第一步：开启扫描
bluetoothctl <<EOF
power on
agent on
default-agent
scan on
quit
EOF

# 第二步：等待设备被发现
echo "Scanning for 5 seconds..."
sleep 8

# 第三步：停止扫描，信任并连接
bluetoothctl <<EOF
scan off
trust $TARGET_MAC
connect $TARGET_MAC
quit
EOF

echo "Done."
