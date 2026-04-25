#!/bin/bash
# install-hermes.sh — 安装 Hermes Skills

set -e

SKILLS_DIR="$HOME/.hermes/skills"
TARGET_DIR="$HOME/hermes-skills/skills"

echo "🚀 开始安装 Hermes Skills..."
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

# 创建 sessions 目录
mkdir -p "$HOME/.hermes/sessions"

# 初始化 README
if [ ! -f "$HOME/.hermes/sessions/README.md" ]; then
    cat > "$HOME/.hermes/sessions/README.md" << 'EOF'
# Session Archives

| 日期 | 主题 | 状态 | 文件 |
|------|------|------|------|
EOF
fi

echo ""
echo "✅ 安装完成！"
echo ""
echo "📂 已安装的 Skills:"
ls -1 "$SKILLS_DIR"/*/*.md 2>/dev/null | xargs -I {} basename {} | sort | uniq | sed 's/^/  - /'
echo ""
echo "🎯 下一步:"
echo "  - 说 '整理一下' 开始使用"
echo "  - 说 '检查状态' 快速诊断"
echo "  - 查看 ~/.hermes/sessions/ 查看存档"
