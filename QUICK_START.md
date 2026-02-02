# n8n-skills 快速配置指南

## 🎯 目标

将 n8n-skills 配置为默认技能，使其在所有 Claude Code 对话中自动可用。

## ⚡ 快速安装（3步）

### 1. 运行安装脚本

```bash
cd /Users/admin/Downloads/n8n-mcp-skills-v1.1.0
./install-skills.sh
```

### 2. 重启 Claude Code

关闭并重新打开 Claude Code，让技能加载。

### 3. 验证安装

在 Claude Code 中尝试：

```
"帮我查找一个 Slack 节点"
```

如果技能正常工作，AI 会使用 n8n MCP 工具来查找节点。

## 📍 安装位置

技能将被安装到：
```
~/.claude/skills/
```

包含以下 7 个技能：
- ✅ n8n-code-javascript
- ✅ n8n-code-python  
- ✅ n8n-expression-syntax
- ✅ n8n-mcp-tools-expert
- ✅ n8n-node-configuration
- ✅ n8n-validation-expert
- ✅ n8n-workflow-patterns

## 🔄 自动激活

技能会根据对话关键词**自动激活**，无需手动配置：

| 你说 | 激活的技能 |
|-----|----------|
| "查找节点" | n8n MCP Tools Expert |
| "编写表达式" | n8n Expression Syntax |
| "创建工作流" | n8n Workflow Patterns |
| "验证错误" | n8n Validation Expert |
| "配置节点" | n8n Node Configuration |
| "Code节点" | n8n Code JavaScript |
| "Python代码" | n8n Code Python |

## ❓ 故障排除

**技能未激活？**
1. 检查安装：`ls -la ~/.claude/skills/n8n-*`
2. 重启 Claude Code
3. 使用更明确的 n8n 关键词

**找不到目录？**
```bash
mkdir -p ~/.claude/skills
./install-skills.sh
```

## 📚 详细文档

- 完整配置指南：`CONFIGURATION.md`
- 项目说明：`README.md`
- 技能文档：`skills/*/README.md`

---

**安装完成后，技能将在所有新对话中自动可用！** 🚀

