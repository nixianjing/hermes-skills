# Hermes Skills — 上下文压力缓解

> 让 Hermes Agent 更好地管理上下文压力，保持长期高效工作

[![Stars](https://img.shields.io/github/stars/nixianjing/hermes-skills)](https://github.com/nixianjing/hermes-skills/stargazers)

## 🎯 这是什么

这是一套为 **Hermes Agent** 开发的 Skills，用于缓解上下文压力问题。

当你在做大型项目或长时间对话时，上下文会越来越长，最终导致：
- AI 开始忘记之前的信息
- 回复质量下降
- 效率变低

这套 Skills 提供了完整的解决方案。

## 📦 包含的 Skills

| Skill | 功能 | 触发条件 |
|-------|------|---------|
| **session-archive** | 对话存档 | 对话超过 30 轮 |
| **memory-maintenance** | Memory 整理 | Memory 超过 80% |
| **subagent-isolation** | 任务隔离 | 复杂任务超过 10 轮 |
| **context-pressure-relief** | 主控入口 | 用户说"整理一下" |
| **context-diagnosis** | 快速诊断 | 用户说"检查状态" |

## 🚀 快速开始

### 安装（Hermes）

```bash
# 克隆仓库
git clone https://github.com/nixianjing/hermes-skills.git ~/hermes-skills

# 运行安装脚本
bash ~/hermes-skills/scripts/install-hermes.sh
```

### 安装（OpenClaw / Claude Code）

```bash
# 克隆仓库
git clone https://github.com/nixianjing/hermes-skills.git ~/hermes-skills

# 运行安装脚本
bash ~/hermes-skills/scripts/install-openclaw.sh
```

## 📁 目录结构

```
hermes-skills/
├── README.md
├── LICENSE
├── CONTRIBUTING.md              # 投稿指南
│
├── skills/                      # Hermes Skills
│   └── productivity/
│       ├── session-archive/
│       ├── memory-maintenance/
│       ├── context-pressure-relief/
│       └── context-diagnosis/
│   └── autonomous-ai-agents/
│       └── subagent-isolation/
│
├── openclaw/                    # OpenClaw 适配
│   └── skills/
│       └── *.md
│
└── scripts/
    ├── install-hermes.sh
    └── install-openclaw.sh
```

## 🦞 架构说明

```
┌─────────────────────────────────────────────────────┐
│              上下文压力缓解体系                        │
├─────────────────────────────────────────────────────┤
│                                                     │
│  [预防] subagent-isolation                         │
│    └─ 复杂任务自动隔离，不污染主上下文               │
│                                                     │
│  [诊断] context-diagnosis                          │
│    └─ 一键检查 Memory/对话轮数/后台进程            │
│                                                     │
│  [清理] memory-maintenance                         │
│    └─ 扫描过时/重复信息，一键清理                  │
│                                                     │
│  [归档] session-archive                            │
│    └─ 长对话存档到 ~/.hermes/sessions/            │
│                                                     │
│  [总控] context-pressure-relief                    │
│    └─ 统一入口，智能推荐策略                       │
│                                                     │
└─────────────────────────────────────────────────────┘
```

## 🤝 投稿

欢迎贡献新的 Skills！

参见 [CONTRIBUTING.md](CONTRIBUTING.md)

## 📖 详细文档

- [Session Archive 使用指南](skills/productivity/session-archive/)
- [Memory Maintenance 使用指南](skills/productivity/memory-maintenance/)
- [Subagent Isolation 使用指南](skills/autonomous-ai-agents/subagent-isolation/)

## 📜 License

MIT License

---

**Made with 🦞 by 龙虾大王**
