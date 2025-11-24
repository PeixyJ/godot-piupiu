# godot-piupiu

## 项目目录结构

```
godot-piupiu/
├── addons/                      # 插件和扩展
├── assets/                      # 游戏资源
│   ├── audio/                   # 音频资源
│   │   ├── music/              # 背景音乐
│   │   └── sfx/                # 音效
│   ├── fonts/                   # 字体文件
│   └── sprites/                 # 精灵图片
│       ├── characters/         # 角色精灵
│       ├── enemies/            # 敌人精灵
│       ├── environment/        # 环境/背景精灵
│       ├── items/              # 道具精灵
│       └── ui/                 # UI元素
├── autoload/                    # 自动加载的单例脚本
├── resources/                   # 自定义资源文件
│   └── themes/                 # UI主题
├── scenes/                      # 场景文件
│   ├── characters/             # 角色场景
│   ├── enemies/                # 敌人场景
│   ├── items/                  # 道具场景
│   ├── levels/                 # 关卡场景
│   └── ui/                     # UI场景
├── scripts/                     # GDScript脚本
├── .editorconfig
├── .gitattributes
├── .gitignore
└── project.godot               # 项目配置文件
```

## 目录说明

- **addons/**: 存放第三方插件或自定义工具
- **assets/**: 所有游戏资源文件（图片、音频、字体等）
- **autoload/**: 全局单例脚本（如游戏管理器、音频管理器等）
- **resources/**: 自定义资源文件（.tres）
- **scenes/**: 所有场景文件（.tscn），按类型分类
- **scripts/**: 独立的脚本文件（.gd）

## 最佳实践

1. 每个场景应该有对应的脚本文件
2. 将可复用的组件制作成场景
3. 使用资源文件（.tres）存储配置数据
4. 保持清晰的命名规范（snake_case）
5. 使用autoload管理全局状态和功能
