# Subagent Isolation

> 复杂任务用 sub-agent 隔离执行，避免污染主上下文

## 功能
把复杂任务拆解成独立子任务，用 sub-agent 并行执行。

## 触发
- 任务需要超过 10 轮交互
- 用户说"帮我做X"且X是大任务
- 对话超过 20 轮

## 核心思想

```
❌ 所有事情堆在主上下文 → 上下文爆炸

✅ sub-agent 隔离
   主对话: 拆解 → 派发 → 汇总结果
              ↓
         sub-agent 1: 任务A
         sub-agent 2: 任务B
         sub-agent 3: 任务C
```

## 使用方式

```javascript
// 并行派发（最多3个）
tasks: [
  { goal: "任务A", context: "背景信息", role: "leaf" },
  { goal: "任务B", context: "背景信息", role: "leaf" },
  { goal: "任务C", context: "背景信息", role: "leaf" }
]
```

## 适合场景
- 写多个页面（每个页面一个 agent）
- 调试多个独立 bug
- 研究多个主题

## 示例
```
用户: 帮我把 5 个前端页面全写了
AI: 好，拆成 5 个任务并行派发...
    ✅ agent/user.vue
    ✅ agent/account.vue
    ✅ agent/statistics.vue
    ⏳ merchant/account.vue
    汇总：完成！
```
