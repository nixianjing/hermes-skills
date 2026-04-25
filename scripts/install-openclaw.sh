#!/bin/bash
# install-openclaw.sh — 安装 OpenClaw Skills (Claude Code)

set -e

SKILLS_DIR="$HOME/.claude/skills"
TARGET_DIR="$HOME/hermes-skills/openclaw/skills"

echo "🚀 开始安装 OpenClaw Skills..."
echo ""

# 检查源目录
if [ ! -d "$TARGET_DIR" ]; then
    echo "❌ 找不到源目录: $TARGET_DIR"
    echo "请先克隆仓库: git clone https://github.com/nixianjing/hermes-skills.git ~/hermes-skills"
    exit 1
fi

# 创建 skills 目录
mkdir -p "$SKILLS_DIR"

# 复制 skills
echo "📦 复制 Skills 到 $SKILLS_DIR ..."
cp -r "$TARGET_DIR"/* "$SKILLS_DIR/"

echo ""
echo "✅ 安装完成！"
echo ""
echo "📂 已安装的 Skills:"
ls -1 "$SKILLS_DIR"/*.md 2>/dev/null | xargs -I {} basename {} | sed 's/^/  - /'
echo ""
echo "🎯 下一步:"
echo "  - 重启 Claude Code 以加载新 Skills"
echo "  - 查看 https://docs.anthropic.com/claude-code/docs/skills 了解如何使用"
