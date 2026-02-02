# 智能体操作

带内置工具（搜索、OCR、图像/视频生成）和 ReAct 循环的 AI 智能体。

---

## 快速开始

### 基础配置

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "agent",
    "operation": "execute",
    "model": "claude-4.5-sonnet",
    "prompt": "={{ $json.task }}",
    "tools": ["search", "ocr"],
    "threadId": "={{ $json.sessionId }}"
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

1. **工具配置**：在 `tools` 数组中指定可用工具（如 `["search", "ocr", "image_generate"]`）
2. **对话记忆**：使用 `threadId` 配合 Memory 节点实现跨执行对话记忆
3. **ReAct 循环**：智能体自动执行 思考→行动→观察 循环
4. **工具限制**：仅启用必要工具以提高效率、降低成本

---

## 常用模式

### 带搜索的简单智能体

```javascript
{
  "resource": "agent",
  "operation": "execute",
  "model": "claude-4.5-sonnet",
  "prompt": "={{ $json.userQuestion }}",
  "tools": ["search"],
  "threadId": "={{ $json.sessionId }}"
}
```

### 多工具智能体

```javascript
{
  "resource": "agent",
  "operation": "execute",
  "model": "claude-4.5-sonnet",
  "prompt": "分析此图像中的文字，然后生成相关图像",
  "tools": ["ocr", "image_generate"],
  "threadId": "={{ $json.taskId }}"
}
```

### 带记忆的智能体

使用 Memory 节点实现持久化对话：

```
Redis/Postgres Chat Memory 节点
  ↓ (Session ID)
七牛 AI Agent 节点
  - Thread ID: ={{ $json.sessionId }}
```

---

## 内置工具

### search - 网页搜索
- 功能：搜索网页信息
- 场景：信息查询、内容研究

### ocr - OCR 识别
- 功能：识别图像中的文字
- 场景：文档识别、图像文字提取

### image_generate - 图像生成
- 功能：生成 AI 图像
- 场景：内容创作、图像生成

### video_generate - 视频生成
- 功能：生成 AI 视频
- 场景：视频创作、内容生成

---

## ReAct 循环

智能体使用 ReAct（推理 + 行动）循环模式：

1. **思考**：智能体分析任务，决定使用哪些工具
2. **行动**：调用相应工具
3. **观察**：获取工具执行结果
4. **推理**：基于结果推理，决定下一步
5. 重复直至任务完成

---

## 错误预防

### 缺少 tools 数组

```javascript
// ❌ 错误 - 未指定工具
{
  "resource": "agent",
  "operation": "execute",
  "prompt": "Search for AI news"
}

// ✅ 正确 - 指定工具
{
  "resource": "agent",
  "operation": "execute",
  "tools": ["search"],
  "prompt": "Search for AI news"
}
```

### 错误的工具名称

```javascript
// ❌ 错误 - 无效工具名
{
  "tools": ["webSearch", "imageGenerate"]
}

// ✅ 正确 - 使用正确工具名
{
  "tools": ["search", "image_generate"]
}
```

### 记忆模式缺少 threadId

```javascript
// ❌ 错误 - 无 threadId
{
  "resource": "agent",
  "operation": "execute",
  "tools": ["search"]
}

// ✅ 正确 - 包含 threadId
{
  "resource": "agent",
  "operation": "execute",
  "tools": ["search"],
  "threadId": "={{ $json.sessionId }}"
}
```

### 工具过多

```javascript
// ❌ 错误 - 不必要工具增加成本
{
  "tools": ["search", "ocr", "image_generate", "video_generate"]
}

// ✅ 正确 - 仅启用所需工具
{
  "tools": ["search"]  // 仅所需
}
```

### 硬编码提示词

```javascript
// ❌ 错误
"prompt": "Search for AI news"

// ✅ 正确
"prompt": "={{ $json.task }}"
```

---

## 最佳实践

### 1. 模型选择

- **复杂推理**：`claude-4.5-sonnet` 或 `claude-4.5-opus`
- **快速响应**：`gemini-2.5-flash`
- **多轮对话**：使用长上下文支持的模型

### 2. 工具选择

- 仅启用必要工具以降低成本
- 根据任务类型选择合适工具组合
- 考虑工具调用顺序和依赖关系

### 3. 对话记忆

- 使用 Memory 节点实现跨执行对话记忆
- 确保 Thread ID 与 Session ID 正确匹配
- 生产环境可考虑 KodoCheckpointer

### 4. 性能

- 设置合理超时值
- 长时间任务考虑异步处理
- 启用重试应对网络错误

---

## 相关资源

- [SKILL.md](SKILL.md) - 主文档
- [CHAT_OPERATIONS.md](CHAT_OPERATIONS.md) - 对话操作（基础对话）
- [TOOLS_OPERATIONS.md](TOOLS_OPERATIONS.md) - 工具操作（内置工具详情）
