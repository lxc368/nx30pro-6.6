#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

set -e

# 注：libfuse-dev 等编译依赖已统一移到 workflow 的 DEPS 里安装（apt 需要 -y，
# 放在这里非交互环境下会卡住），此脚本只做源码层面的替换。

# ---------------------------------------------------------------------------
# 1) golang 语言包：已移除（2026-12-13）
#    .config 里没有任何依赖 golang 的包（PassWall / xray / sing-box 均已放弃），
#    这步 clone 出来的 Go 工具链永远不会被用上，纯属浪费，故删掉。
#    以后真要用需要 golang 的插件，把下面两行加回来即可：
#      rm -rf feeds/packages/lang/golang
#      git clone --depth 1 https://github.com/sbwml/packages_lang_golang -b 24.x feeds/packages/lang/golang
# ---------------------------------------------------------------------------

# ---------------------------------------------------------------------------
# 2) ZeroTier：保持 feed 自带的 1.14.1，不再就地升版。
#    2026-11-22 试过升到 1.16.2，编译在打 patch 阶段就失败：
#      patches/0003-fix-compilation-for-arm_cortex-a7-neon.patch
#      -> node/Constants.hpp Hunk #1 FAILED at 123
#    24.10 feed 的 patch 是按 1.14.1 源码写的，1.16.2 的 Constants.hpp 已经改过。
#    要升版必须连 patches/ 一起从 25.12 / master 搬，代价不值，功能也没有缺。
#    结论：这里什么都不做，用 feed 默认版本。
# ---------------------------------------------------------------------------
