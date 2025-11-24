# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

这是一个名为"godot-piupiu"的 Godot 4.5 游戏项目（射击游戏）。项目使用 Forward Plus 渲染方法，视口分辨率为 1920x1080，配置为视口拉伸模式。

## 项目结构

项目遵循标准的 Godot 组织模式：

- **addons/**: 第三方插件和自定义工具
- **assets/**: 游戏资源，按类型组织
  - `audio/music/`: 背景音乐
  - `audio/sfx/`: 音效
  - `fonts/`: 字体文件
  - `sprites/`: 精灵图片，细分为 characters（角色）、enemies（敌人）、environment（环境）、items（道具）和 ui（界面）
- **autoload/**: 全局单例脚本（游戏管理器、音频管理器等）
- **resources/**: 自定义资源文件（.tres），包括 UI 主题
- **scenes/**: 场景文件（.tscn），按类型组织：characters、enemies、items、levels、ui
- **scripts/**: 独立的 GDScript 脚本文件（.gd）

## 运行项目

在 Godot Editor 4.5+ 中打开项目：
```bash
godot project.godot
```

可以直接在 Godot 编辑器中使用 F5 或播放按钮运行项目。

## 架构要点

1. **命名规范**: 项目对所有文件名和标识符使用 `snake_case`（Godot/GDScript 规范）

2. **场景-脚本关系**: 每个场景应该有对应的脚本文件

3. **可复用组件**: 将通用功能提取为可复用的场景

4. **配置数据**: 使用资源文件（.tres）存储配置数据，而不是硬编码数值

5. **全局状态管理**: 使用 autoload/ 目录存放单例脚本，用于管理游戏中的全局状态和功能

6. **资源组织**: 资源在 assets/ 目录中按类型和功能严格组织，以保持射击游戏开发的清晰性
