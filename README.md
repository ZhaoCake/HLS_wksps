# Vitis HLS TCL 模板

这个模板使用 TCL 脚本（非 GUI）运行一个基础的 Vitis HLS 流程。

## 目录结构

- scripts/init_env.ps1：在当前 PowerShell 会话中设置 Vitis HLS 的 PATH。
- scripts/run_hls.tcl：创建并运行 HLS 项目/solution。
- src/top.cpp：示例顶层函数。
- tb/top_tb.cpp：用于 csim 的简易 C++ 测试桩。

## 快速开始（PowerShell）

1) 初始化环境

   .\scripts\init_env.ps1

2) 运行 HLS

   vitis_hls -f scripts/run_hls.tcl

## 默认配置

- 工具版本：Vitis HLS 2023.2
- 器件：xc7a50tfgg484-2
- 时钟周期：20 ns
- 顶层函数：top（C++）

## 说明

- TCL 脚本会在工作区根目录下创建名为 "hls_prj" 的项目文件夹。
- 如需修改器件、时钟或 HLS 指令，请编辑 scripts/run_hls.tcl。
