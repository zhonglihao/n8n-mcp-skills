# n8n-skills 配置指南

本指南说明如何将 n8n-skills 配置为默认技能，使其在所有 Claude Code 对话中自动可用。

## 📋 目录

1. [快速安装](#快速安装)
2. [手动安装](#手动安装)
3. [验证安装](#验证安装)
4. [技能激活机制](#技能激活机制)
5. [配置为默认技能](#配置为默认技能)
6. [故障排除](#故障排除)

---

## 🚀 快速安装

### 方法 1: 使用安装脚本（推荐）

```bash
# 1. 进入项目目录
cd /Users/admin/Downloads/n8n-mcp-skills-v1.1.0

# 2. 给脚本添加执行权限
chmod +x install-skills.sh

# 3. 运行安装脚本
./install-skills.sh
```

脚本会自动：
- 检测 Claude Code 技能目录位置
- 创建必要的目录结构
- 复制所有 7 个技能
- 备份已存在的技能（如果有）

### 方法 2: 使用插件安装（如果支持）

```bash
# 在 Claude Code 中执行
/plugin install czlonkowski/n8n-skills
```

---

## 📁 手动安装

如果脚本无法运行，可以手动安装：

### macOS / Linux

```bash
# 1. 创建技能目录（如果不存在）
mkdir -p ~/.claude/skills

# 2. 复制所有技能
cp -r /Users/admin/Downloads/n8n-mcp-skills-v1.1.0/skills/* ~/.claude/skills/

# 3. 验证安装
ls -la ~/.claude/skills/
```

### Windows

```powershell
# 1. 创建技能目录（如果不存在）
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude\skills"

# 2. 复制所有技能
Copy-Item -Recurse "C:\Users\admin\Downloads\n8n-mcp-skills-v1.1.0\skills\*" "$env:USERPROFILE\.claude\skills\"

# 3. 验证安装
Get-ChildItem "$env:USERPROFILE\.claude\skills\"
```

---

## ✅ 验证安装

安装完成后，验证技能是否正确安装：

```bash
# 检查技能目录
ls -la ~/.claude/skills/

# 应该看到以下 7 个技能目录：
# - n8n-code-javascript
# - n8n-code-python
# - n8n-expression-syntax
# - n8n-mcp-tools-expert
# - n8n-node-configuration
# - n8n-validation-expert
# - n8n-workflow-patterns
```

每个技能目录应包含：
- `SKILL.md` - 主要技能文件（必需）
- `README.md` - 技能说明
- 其他相关文档文件

---

## 🎯 技能激活机制

技能会根据对话中的关键词**自动激活**，无需手动配置。

### 激活关键词映射

| 技能名称 | 激活关键词示例 |
|---------|---------------|
| **n8n MCP Tools Expert** | "查找节点", "搜索节点", "验证配置", "创建工作流", "MCP工具" |
| **n8n Expression Syntax** | "n8n表达式", "{{ }}", "$json", "表达式语法", "表达式错误" |
| **n8n Workflow Patterns** | "创建工作流", "webhook工作流", "API集成", "数据库操作", "AI代理" |
| **n8n Validation Expert** | "验证错误", "验证失败", "修复验证", "验证警告" |
| **n8n Node Configuration** | "配置节点", "节点配置", "HTTP Request配置", "节点属性" |
| **n8n Code JavaScript** | "Code节点", "JavaScript代码", "$input", "$helpers", "Code节点错误" |
| **n8n Code Python** | "Python代码", "Python Code节点", "Python限制", "标准库" |

### 自动激活示例

```
用户: "帮我创建一个 webhook 到 Slack 的工作流"
→ 自动激活:
   - n8n Workflow Patterns (识别 webhook 模式)
   - n8n MCP Tools Expert (查找节点)
   - n8n Node Configuration (配置节点)
```

---

## ⚙️ 配置为默认技能

### 方法 1: 确保技能在正确位置

技能安装在 `~/.claude/skills/` 后，Claude Code 会自动扫描并加载这些技能。

### 方法 2: 创建技能索引（可选）

如果需要强制加载，可以创建索引文件：

```bash
# 创建技能索引
cat > ~/.claude/skills/.index.json << 'EOF'
{
  "skills": [
    "n8n-code-javascript",
    "n8n-code-python",
    "n8n-expression-syntax",
    "n8n-mcp-tools-expert",
    "n8n-node-configuration",
    "n8n-validation-expert",
    "n8n-workflow-patterns"
  ],
  "autoActivate": true
}
EOF
```

### 方法 3: 使用环境变量（如果支持）

某些版本的 Claude Code 可能支持环境变量：

```bash
# 添加到 ~/.bashrc 或 ~/.zshrc
export CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
export CLAUDE_AUTO_LOAD_SKILLS=true
```

---

## 🔄 更新技能

当技能更新时，重新运行安装脚本：

```bash
cd /Users/admin/Downloads/n8n-mcp-skills-v1.1.0
git pull  # 如果是从 git 仓库安装
./install-skills.sh
```

脚本会自动备份旧版本。

---

## 🐛 故障排除

### 问题 1: 技能未激活

**症状**: 对话中没有使用技能知识

**解决方案**:
1. 检查技能是否正确安装：
   ```bash
   ls -la ~/.claude/skills/n8n-*
   ```

2. 重启 Claude Code

3. 使用明确的激活关键词，例如：
   - "使用 n8n MCP 工具查找 Slack 节点"
   - "如何编写 n8n 表达式"

### 问题 2: 找不到技能目录

**症状**: `~/.claude/skills` 目录不存在

**解决方案**:
```bash
# 手动创建目录
mkdir -p ~/.claude/skills

# 然后重新运行安装脚本
./install-skills.sh
```

### 问题 3: 权限错误

**症状**: 无法复制文件到技能目录

**解决方案**:
```bash
# 检查目录权限
ls -ld ~/.claude

# 如果需要，修改权限
chmod 755 ~/.claude
chmod 755 ~/.claude/skills
```

### 问题 4: 技能冲突

**症状**: 多个版本的技能冲突

**解决方案**:
```bash
# 查看备份
ls -la ~/.claude/skills/*.backup.*

# 删除旧版本
rm -rf ~/.claude/skills/n8n-*.backup.*

# 重新安装
./install-skills.sh
```

---

## 📝 技能目录结构

安装后的目录结构：

```
~/.claude/skills/
├── n8n-code-javascript/
│   ├── SKILL.md
│   ├── README.md
│   ├── DATA_ACCESS.md
│   ├── COMMON_PATTERNS.md
│   └── ERROR_PATTERNS.md
├── n8n-code-python/
│   ├── SKILL.md
│   ├── README.md
│   └── ...
├── n8n-expression-syntax/
├── n8n-mcp-tools-expert/
├── n8n-node-configuration/
├── n8n-validation-expert/
└── n8n-workflow-patterns/
```

---

## 🎓 使用建议

1. **明确关键词**: 使用明确的 n8n 相关关键词来激活技能
2. **组合使用**: 多个技能可以同时激活，协同工作
3. **参考文档**: 每个技能的 README.md 包含详细的使用说明
4. **定期更新**: 保持技能版本最新以获得最佳体验

---

## 📚 相关资源

- [n8n-skills GitHub](https://github.com/czlonkowski/n8n-skills)
- [n8n-mcp MCP Server](https://github.com/czlonkowski/n8n-mcp)
- [n8n 官方文档](https://docs.n8n.io/)

---

## 💡 提示

- 技能会根据对话内容**自动激活**，无需手动选择
- 所有技能都包含在 `SKILL.md` 文件的前置元数据中定义的激活条件
- 如果技能未激活，尝试使用更明确的 n8n 相关关键词

---

**配置完成后，重启 Claude Code，技能将在所有新对话中自动可用！** 🎉

