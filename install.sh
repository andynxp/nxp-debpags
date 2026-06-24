#!/bin/bash
set -e

echo "Installing NXP Debian Package Repository..."

# 下载并安装 GPG 密钥
curl -fsSL https://andynxp.github.io/nxp-debpkgs/nxp-debpkgs.gpg.key | \
    sudo gpg --dearmor -o /usr/share/keyrings/nxp-debpkgs.gpg

# 下载源配置
sudo curl -fsSL https://andynxp.github.io/nxp-debpkgs/nxp-debpkgs.sources \
    -o /etc/apt/sources.list.d/nxp-debpkgs.sources

# 更新
sudo apt update

echo ""
echo "Done! You can now install NXP packages."
echo "Example: sudo apt install <package-name>"
