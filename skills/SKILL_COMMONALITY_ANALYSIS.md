# SKILL文档共性分析报告

基于对现有SKILL文档的全面分析，总结出SKILL文档的标准结构和内容组织原则。

---

## 一、YAML Frontmatter标准格式

### 必需字段

```yaml
---
name: skill-name
description: 完整描述 + "Use when"触发条件
---
```

### description字段要求

**格式**: `功能描述 + "Use when" + 具体触发场景列表`

**示例**:
```yaml
description: Write JavaScript code in n8n Code nodes. Use when writing JavaScript in n8n, using $input/$json/$node syntax, making HTTP requests with $helpers, working with dates using DateTime, troubleshooting Code node errors, or choosing between Code node modes.
```

**关键原则**:
- ✅ 包含"Use when"信息（这是触发机制）
- ✅ 列出具体使用场景（用"or"连接）
- ✅ 描述技能的核心功能
- ❌ 不要在body中写"When to Use This Skill"（body只在触发后加载）

---

## 二、文档结构标准

### 1. 标题和分隔

```markdown
# 技能名称（英文或中文）

简短的一句话描述

---
```

### 2. Quick Start（必需）

**位置**: 文档开头，紧跟在分隔符后

**内容**:
- 基本配置模板（可运行的代码示例）
- Essential Rules（3-7条核心规则）

**格式**:
```markdown
## Quick Start

[代码示例]

### Essential Rules

1. **规则1** - 简短说明
2. **规则2** - 简短说明
...
```

### 3. Common Patterns（必需）

**位置**: Quick Start之后

**内容**:
- 3-5个最常见的使用模式
- 每个模式包含：用途说明 + 代码示例

**格式**:
```markdown
## Common Patterns

### Pattern Name

**Use when**: 使用场景

[代码示例]
```

### 4. Error Prevention（必需）

**位置**: Common Patterns之后

**内容**:
- Top 5最常见的错误
- 每个错误包含：❌错误示例 + ✅正确示例

**格式**:
```markdown
## Error Prevention

### #1: Error Name

```javascript
// ❌ WRONG
[错误代码]

// ✅ CORRECT
[正确代码]
```
```

### 5. Best Practices（推荐）

**位置**: Error Prevention之后

**内容**:
- 5-7条最佳实践
- 使用 ✅/❌ 标记

### 6. Integration with Other Skills（推荐）

**位置**: Best Practices之后

**内容**:
- 列出相关技能
- 说明如何配合使用

### 7. Quick Reference Checklist（推荐）

**位置**: 文档末尾，Additional Resources之前

**内容**:
- 部署前检查清单
- 使用复选框格式

**格式**:
```markdown
## Quick Reference Checklist

Before deploying, verify:

- [ ] 检查项1
- [ ] 检查项2
...
```

### 8. Additional Resources（推荐）

**位置**: 文档最后

**内容**:
- 相关文档链接
- 外部资源链接（GitHub、官方文档等）

---

## 三、内容组织原则

### 1. 渐进式披露（Progressive Disclosure）

**原则**: 从简单到复杂，从核心到细节

**顺序**:
1. Quick Start（立即可用）
2. Common Patterns（常见场景）
3. Error Prevention（避免错误）
4. Advanced/Detailed（高级用法）
5. Best Practices（优化建议）

### 2. 代码示例要求

**格式**:
- 使用代码块（```javascript 或 ```json）
- 包含完整可运行的配置
- 使用实际参数名（不是占位符）

**示例标准**:
```javascript
{
  "type": "nodes-base.code",
  "parameters": {
    "jsCode": "const items = $input.all();\nreturn items;"
  }
}
```

### 3. 错误对比格式

**标准格式**:
```markdown
### #1: Error Name

```javascript
// ❌ WRONG
[错误代码]

// ✅ CORRECT
[正确代码]
```

**说明**: 解释为什么错误，如何修复
```

### 4. 链接到Reference文件

**原则**: SKILL.md保持简洁，详细内容移到reference文件

**格式**:
```markdown
For detailed operation guides, see:
- [OPERATIONS.md](OPERATIONS.md) - 详细说明
- [EXAMPLES.md](EXAMPLES.md) - 更多示例
```

---

## 四、写作风格要求

### 1. 使用命令式/不定式

**✅ 正确**:
- "Use when configuring nodes"
- "Choose resource based on task"
- "Configure Qiniu AI node with this template"

**❌ 错误**:
- "This skill is used when..."
- "You should use this when..."

### 2. 简洁明了

**原则**: 
- 每个段落不超过5行
- 避免冗余解释
- 用代码示例代替长段文字

### 3. 强调关键信息

**方法**:
- 使用 **粗体** 标记重要概念
- 使用 ⚠️ 标记警告
- 使用 ✅/❌ 标记正确/错误

---

## 五、文档长度控制

### SKILL.md目标长度

- **理想**: 300-500行
- **最大**: 700行
- **超过**: 拆分到reference文件

### 拆分原则

**保留在SKILL.md**:
- Quick Start
- Essential Rules
- Common Patterns（3-5个）
- Error Prevention（Top 5）
- Best Practices（5-7条）
- Checklist

**移到Reference文件**:
- 详细操作指南
- 完整API参考
- 大量示例
- 深入的技术细节

---

## 六、表格使用

### 何时使用表格

**✅ 适合**:
- 快速参考（操作列表、参数对比）
- 资源选择指南
- 工具对比

**格式**:
```markdown
| Resource | Common Operations | Use When |
|----------|------------------|----------|
| `chat` | `completion` | Text generation |
| `image` | `generate` | Image creation |
```

---

## 七、与其他文档的关系

### SKILL.md vs Reference文件

**SKILL.md**:
- 核心工作流
- 选择指导
- 快速上手
- 错误预防

**Reference文件**:
- 详细操作说明
- 完整API参考
- 大量示例
- 深入技术细节

### 链接策略

**在SKILL.md中**:
- 明确说明何时阅读reference文件
- 提供清晰的导航

**示例**:
```markdown
For detailed operation guides, see:
- [CHAT_OPERATIONS.md](CHAT_OPERATIONS.md) - Chat operations
- [IMAGE_OPERATIONS.md](IMAGE_OPERATIONS.md) - Image operations
```

---

## 八、检查清单

### SKILL文档质量检查

**Frontmatter**:
- [ ] `name`字段存在且正确
- [ ] `description`包含"Use when"信息
- [ ] `description`列出具体触发场景

**结构**:
- [ ] 有Quick Start部分
- [ ] 有Essential Rules（3-7条）
- [ ] 有Common Patterns（3-5个）
- [ ] 有Error Prevention（Top 5）
- [ ] 有Best Practices（5-7条）
- [ ] 有Quick Reference Checklist
- [ ] 有Additional Resources

**内容**:
- [ ] 使用命令式/不定式
- [ ] 代码示例完整可运行
- [ ] 错误示例使用❌/✅格式
- [ ] 关键信息用粗体标记
- [ ] 链接到reference文件（如适用）

**长度**:
- [ ] SKILL.md不超过700行
- [ ] 详细内容已移到reference文件

**风格**:
- [ ] 简洁明了
- [ ] 避免冗余
- [ ] 渐进式披露（简单→复杂）

---

## 九、优秀SKILL文档示例

### 参考文档

1. **n8n-code-javascript/SKILL.md**
   - ✅ 清晰的Quick Start
   - ✅ 详细的Common Patterns
   - ✅ 完整的Error Prevention
   - ✅ 良好的代码示例

2. **n8n-expression-syntax/SKILL.md**
   - ✅ 简洁的结构
   - ✅ 清晰的错误对比
   - ✅ 实用的示例

3. **n8n-mcp-tools-expert/SKILL.md**
   - ✅ 工具选择指导
   - ✅ 常见错误预防
   - ✅ 链接到详细指南

---

## 十、当前两个节点SKILL文档评估

### n8n-qiniu-node/SKILL.md

**符合项**:
- ✅ YAML frontmatter正确（包含"Use when"）
- ✅ 有Quick Start和Essential Rules
- ✅ 有Common Patterns
- ✅ 有Error Prevention
- ✅ 有Checklist
- ✅ 使用命令式

**需要改进**:
- ⚠️ 缺少"Integration with Other Skills"部分
- ⚠️ Best Practices部分可以更详细
- ⚠️ 可以添加更多Common Patterns

### n8n-feishu-node/SKILL.md

**符合项**:
- ✅ YAML frontmatter正确（包含"Use when"）
- ✅ 有Quick Start和Essential Rules
- ✅ 有Common Patterns
- ✅ 有Error Prevention
- ✅ 有Checklist
- ✅ 使用命令式

**需要改进**:
- ⚠️ 缺少"Integration with Other Skills"部分
- ⚠️ Best Practices部分可以更详细
- ⚠️ 可以添加更多Common Patterns

---

## 十一、总结

### 核心原则

1. **简洁是关键** - SKILL.md保持简洁，详细内容移到reference
2. **渐进式披露** - 从Quick Start到Advanced
3. **实用优先** - 强调立即可用的代码示例
4. **错误预防** - Top 5错误必须包含
5. **命令式写作** - 使用命令式/不定式形式

### 标准结构

```
YAML Frontmatter
↓
# 标题 + 简短描述
↓
## Quick Start + Essential Rules
↓
## Common Patterns
↓
## Error Prevention
↓
## Best Practices
↓
## Integration with Other Skills
↓
## Quick Reference Checklist
↓
## Additional Resources
```

### 质量指标

- **长度**: 300-500行（理想），不超过700行
- **代码示例**: 每个Pattern至少1个完整示例
- **错误示例**: Top 5错误，每个都有❌/✅对比
- **链接**: 明确链接到reference文件

---

**基于此标准，当前两个节点的SKILL文档基本符合要求，但可以添加"Integration with Other Skills"部分以提升完整性。**
