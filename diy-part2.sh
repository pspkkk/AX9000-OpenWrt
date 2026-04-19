#!/bin/bash

# 1. 强制修改 DTS 为 1GB 大分区布局 (rootfs 设为 768MB)
find target/linux/ipq807x/files/arch/arm64/boot/dts/qcom/ -name "*ax9000.dts*" | xargs sed -i 's/reg = <0x0 0x[0-9a-fA-F]\{7,8\}>;/reg = <0x0 0x30000000>;/g'

# 2. 修改默认 IP（可选，将 192.168.1.1 改为 192.168.10.1 防止冲突）
sed -i 's/192.168.1.1/192.168.8.1/g' package/base-files/files/bin/config_generate

# 3. 确保系统分区大小配置同步
echo "CONFIG_TARGET_ROOTFS_PARTSIZE=768" >> .config
