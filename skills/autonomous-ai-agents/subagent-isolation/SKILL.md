---
name: subagent-isolation
description: Sub-agent 任务隔离 — 复杂任务自动拆解用 sub-agent 执行，避免污染主上下文
triggers:
  - 任务需要超过10轮交互
  - 用户说"帮我做X"且X是独立的大任务
  - 需要同时做多个互不干扰的子任务
  - 对话超过20轮
---

# Sub-agent Isolation — 任务隔离

## 功能
复杂任务自动拆解，用 sub-agent 独立执行，保持主上下文干净。

## 核心思想

```
❌ 不好：所有事情堆在主上下文
   主对话: 任务A → 任务B → 任务C → ... → 上下文爆炸

✅ 好用：sub-agent 隔离
   主对话: 拆解 → 派发 → 汇总结果
              ↓
         sub-agent 1: 任务A（干净上下文）
         sub-agent 2: 任务B（干净上下文）
         sub-agent 3: 任务C（干净上下文）
```

## 触发条件
- 任务需要超过 10 轮交互
- 多个互不干扰的子任务可以并行
- 用户说"帮我做..."
- 对话超过 20 轮

## 使用方式

### delegate_task 参数设计

```javascript
// 单任务派发
goal: "具体要做什么，描述清楚背景和目标"

context: """
  背景信息（项目路径、技术栈、约束条件）
  ← 把主上下文里这部分信息传进去，sub-agent 就不需要从对话里继承了
"""

role: "leaf"  // 叶子 agent，不能再派发
```

### 并行派发（最多3个并发）

```javascript
tasks: [
  {
    goal: "任务A",
    context: "背景信息",
    role: "leaf"
  },
  {
    goal: "任务B",
    context: "背景信息",
    role: "leaf"
  },
  {
    goal: "任务C",
    context: "背景信息",
    role: "leaf"
  }
]
// 注意：超过3个会排队，控制并发数量
```

## 工作流程

### Step 1: 识别大任务
判断标准：
- 预计超过 10 轮交互？
- 是否可以拆成多个独立子任务？
- 是否涉及大量文件读写？

### Step 2: 拆分任务
把大任务拆成 N 个独立子任务，每个：
- 有明确目标
- 所需信息一次性传入 context
- 不依赖其他子任务的结果

### Step 3: 派发执行
- 并行数 ≤ 3
- 每个 sub-agent 有独立 session
- 主上下文只存任务描述和最终结果

### Step 4: 汇总结果
- 收集各 sub-agent 的结果
- 整理成最终报告
- 告知用户完成情况

## 适合场景

| 场景 | 怎么做 |
|------|--------|
| 写 5 个前端页面 | 拆成 5 个任务，并行派发给 3 个 agent |
| 调试多个独立 Bug | 每个 Bug 一个 agent |
| 研究多个主题 | 每个主题一个 agent |
| 重构多个文件 | 按模块拆解派发 |

## 不适合场景

| 场景 | 原因 |
|------|------|
| 需要多轮迭代的调试 | sub-agent 上下文也会慢慢满 |
| 依赖其他任务结果 | 需要主上下文协调 |
| 简单的一次性任务 | 没必要，徒增复杂度 |

## 验证步骤
- sub-agent 都完成了吗？
- 结果都汇总了吗？
- 有失败的吗？需要重试？

## 使用示例

```
用户: 帮我把 SaaS 电商的 5 个前端页面全写了

AI: 好，我拆成 5 个独立任务，并行派发给 sub-agent：
    任务1: agent/user.vue
    任务2: agent/account.vue
    任务3: agent/statistics.vue
    任务4: merchant/account.vue
    任务5: merchant/statistics.vue
    
    派发中...（3个并行，等前一批完成再派发剩余2个）
    
    ✅ agent/user.vue — 完成
    ✅ agent/account.vue — 完成
    ✅ agent/statistics.vue — 完成
    ⏳ merchant/account.vue — 进行中
    ⏳ merchant/statistics.vue — 等待中
    
    汇总：5个页面全部完成！
```
