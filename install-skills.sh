#!/bin/bash

# n8n-skills 安装脚本
# 将技能安装到 Claude Code 的默认技能目录，使其在所有对话中自动可用

set -e

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}n8n-skills 安装脚本${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# 获取脚本所在目录
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SKILLS_SOURCE="$SCRIPT_DIR/skills"

# 确定 Claude Code 技能目录
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    # Windows (Git Bash)
    CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
else
    echo -e "${YELLOW}警告: 无法确定操作系统类型，使用默认路径${NC}"
    CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
fi

echo -e "${BLUE}源目录:${NC} $SKILLS_SOURCE"
echo -e "${BLUE}目标目录:${NC} $CLAUDE_SKILLS_DIR"
echo ""

# 检查源目录是否存在
if [ ! -d "$SKILLS_SOURCE" ]; then
    echo -e "${YELLOW}错误: 找不到技能源目录: $SKILLS_SOURCE${NC}"
    exit 1
fi

# 创建目标目录（如果不存在）
if [ ! -d "$CLAUDE_SKILLS_DIR" ]; then
    echo -e "${BLUE}创建技能目录: $CLAUDE_SKILLS_DIR${NC}"
    mkdir -p "$CLAUDE_SKILLS_DIR"
fi

# 复制技能
echo -e "${BLUE}正在安装技能...${NC}"
echo ""

SKILLS_COUNT=0
for skill_dir in "$SKILLS_SOURCE"/*; do
    if [ -d "$skill_dir" ]; then
        skill_name=$(basename "$skill_dir")
        target_dir="$CLAUDE_SKILLS_DIR/$skill_name"
        
        echo -e "  ${GREEN}✓${NC} 安装: $skill_name"
        
        # 如果目标目录已存在，先备份
        if [ -d "$target_dir" ]; then
            backup_dir="${target_dir}.backup.$(date +%Y%m%d_%H%M%S)"
            echo -e "    ${YELLOW}→${NC} 备份现有版本到: $(basename $backup_dir)"
            mv "$target_dir" "$backup_dir"
        fi
        
        # 复制技能目录
        cp -r "$skill_dir" "$target_dir"
        SKILLS_COUNT=$((SKILLS_COUNT + 1))
    fi
done

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}安装完成！${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "已安装 ${GREEN}$SKILLS_COUNT${NC} 个技能到:"
echo -e "  ${BLUE}$CLAUDE_SKILLS_DIR${NC}"
echo ""
echo -e "${BLUE}技能列表:${NC}"
for skill_dir in "$CLAUDE_SKILLS_DIR"/n8n-*; do
    if [ -d "$skill_dir" ]; then
        echo -e "  • $(basename $skill_dir)"
    fi
done
echo ""
echo -e "${YELLOW}下一步:${NC}"
echo -e "  1. 重启 Claude Code 以加载新技能"
echo -e "  2. 技能会根据关键词自动激活"
echo -e "  3. 查看 README.md 了解技能激活条件"
echo ""
echo -e "${BLUE}技能激活示例:${NC}"
echo -e "  • \"查找 Slack 节点\" → 激活 n8n MCP Tools Expert"
echo -e "  • \"编写 n8n 表达式\" → 激活 n8n Expression Syntax"
echo -e "  • \"创建 webhook 工作流\" → 激活 n8n Workflow Patterns"
echo ""

