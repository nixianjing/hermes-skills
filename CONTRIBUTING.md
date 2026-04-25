# 投稿指南

欢迎为 hermes-skills 贡献新的 Skills！

## 📋 投稿流程

1. **Fork** 这个仓库
2. **创建** 你的 Skill 目录
3. **编写** SKILL.md
4. **测试** 你的 Skill
5. **提交 Pull Request**

## 📁 Skill 目录结构

```
skills/
└── <category>/              # 分类目录
    └── <skill-name>/        # Skill 目录（英文，用连字符）
        └── SKILL.md         # Skill 定义文件
```

## 📝 SKILL.md 格式

```yaml
---
name: <skill-name>           # 唯一标识（英文，用连字符）
description: <描述>          # 一句话描述功能
triggers:                    # 触发条件（自动加载的关键字）
  - 触发条件1
  - 触发条件2
category: <category>         # 分类（见下方列表）
author: <作者名>             # 可选
version: "1.0.0"            # 可选
---

# Skill 标题

## 功能
详细说明这个 Skill 是做什么的。

## 工作流程
### Step 1: ...
### Step 2: ...

## 触发条件
什么时候应该使用这个 Skill？

## 验证步骤
如何验证 Skill 正常工作？

## 使用示例
```
用户: ...
AI: ...
```
```

## 📂 分类列表

| 分类 | 说明 |
|------|------|
| `productivity` | 效率工具（存档、整理、诊断等） |
| `autonomous-ai-agents` | AI Agent 相关 |
| `devops` | 开发运维 |
| `data-science` | 数据科学 |
| `creative` | 创意内容 |
| `research` | 学术研究 |
| `social-media` | 社交媒体 |
| `other` | 其他 |

## ✅ 检查清单

投稿前请确认：

- [ ] SKILL.md 格式正确（YAML frontmatter + Markdown）
- [ ] name 是唯一的
- [ ] description 清晰
- [ ] triggers 包含触发关键字
- [ ] 工作流程完整
- [ ] 有使用示例
- [ ] OpenClaw 适配版本已准备（如适用）

## 🐛 问题反馈

发现 Bug 或有改进建议？
- GitHub Issues
- Pull Request

## 💡 建议

想贡献但不知道做什么？
- 查看 [Issues](https://github.com/nixianjing/hermes-skills/issues)
- 看看哪些功能还没有 Skill

---

感谢你的贡献！🦞
