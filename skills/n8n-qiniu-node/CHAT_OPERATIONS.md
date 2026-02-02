# 对话操作

多模型对话补全，用于文本生成和对话。

---

## 快速开始

### 基础配置

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "chat",
    "operation": "completion", 
    "model": "claude-4.5-sonnet",
    "prompt": "={{ $json.prompt || 'Hello!' }}"
  },
  "credentials": {
    "qiniuAiApi": {
      "id": "凭证ID",
      "name": "Qiniu AI account"
    }
  },
  "retryOnFail": true,
  "maxTries": 3
}
```

### 核心规则

1. **操作名称**：必须为 `"completion"`（非 `"complete"`）
2. **参数选择**：使用 `prompt` 字段（无需 `messages`）
3. **表达式**：`prompt` 支持 n8n 表达式 `={{ $json.field }}`
4. **模型选择**：根据任务复杂度选择模型

---

## 常用模式

### 简单对话补全

```javascript
{
  "resource": "chat",
  "operation": "completion",
  "model": "claude-4.5-sonnet",
  "prompt": "={{ $json.question }}"
}
```

### 带上下文的对话

动态构建带上下文的提示词：

```javascript
{
  "resource": "chat",
  "operation": "completion",
  "model": "claude-4.5-sonnet",
  "prompt": "={{ '主题：' + $json.topic + '\\n\\n相关信息：\\n' + $json.searchSummary + '\\n\\n请基于以上信息生成内容大纲。' }}"
}
```

### 带选项的对话

```javascript
{
  "resource": "chat",
  "operation": "completion",
  "model": "claude-4.5-sonnet",
  "prompt": "={{ $json.prompt }}",
  "options": {
    "temperature": 0.7,
    "maxTokens": 2000
  }
}
```

---

## 支持的模型

### 通用
- `claude-4.5-sonnet` - 大多数任务推荐
- `gemini-3.0-pro-preview` - 最新预览版
- `qwen-turbo` - 快速响应

### 复杂推理
- `claude-4.5-opus` - 最高质量
- `deepseek-r1` - R1 推理模型
- `qwen3-235b-a22b` - 大模型

### 快速响应
- `qwen-turbo` - 极快
- `gemini-2.5-flash` - 快速响应

---

## 参数说明

### 必填
- `resource`：`"chat"`
- `operation`：`"completion"` ⚠️（非 `"complete"`）
- `model`：支持列表中的模型名
- `prompt`：提示词文本（字符串，支持表达式）

### 可选
- `temperature`：随机度（0-1）
- `maxTokens`：最大生成 token 数
- `stream`：启用流式输出

---

## 错误预防

### 错误的操作名称

```javascript
// ❌ 错误
"operation": "complete"

// ✅ 正确
"operation": "completion"
```

### 使用 messages 而非 prompt

```javascript
// ❌ 错误 - 复杂格式
{
  "operation": "completion",
  "messages": [{"role": "user", "content": "Hello"}]
}

// ✅ 正确 - 简单 prompt
{
  "operation": "completion",
  "prompt": "={{ $json.question }}"
}
```

### 硬编码提示词

```javascript
// ❌ 错误
"prompt": "Hello, how are you?"

// ✅ 正确
"prompt": "={{ $json.question }}"
```

### 错误的模型名称

```javascript
// ❌ 错误
"model": "gpt-4"  // 不支持

// ✅ 正确
"model": "claude-4.5-sonnet"  // 来自支持列表
```

### 缺少重试

```javascript
// ❌ 错误 - 网络错误时失败
{
  "resource": "chat",
  "operation": "completion"
}

// ✅ 正确 - 处理瞬时故障
{
  "resource": "chat",
  "operation": "completion",
  "retryOnFail": true,
  "maxTries": 3
}
```

---

## 最佳实践

### 1. 模型选择

- **通用任务**：`claude-4.5-sonnet` 或 `gemini-3.0-pro-preview`
- **快速响应**：`qwen-turbo` 或 `gemini-2.5-flash`
- **复杂推理**：`claude-4.5-opus` 或 `deepseek-r1`

### 2. 提示词构建

使用表达式构建动态提示词：

```javascript
"prompt": "={{ '你是一个专业助手。\\n\\n主题：' + $json.topic + '\\n\\n内容：' + $json.content }}"
```

### 3. 错误处理

生产工作流启用重试：

```javascript
{
  "retryOnFail": true,
  "maxTries": 3
}
```

### 4. 多轮对话

多轮对话请使用 Agent 资源配合 Memory 节点。见 [AGENT_OPERATIONS.md](AGENT_OPERATIONS.md)。

---

## 相关资源

- [SKILL.md](SKILL.md) - 主文档
- [AGENT_OPERATIONS.md](AGENT_OPERATIONS.md) - 智能体操作（多轮对话）
