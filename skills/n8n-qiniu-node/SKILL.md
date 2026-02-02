---
name: n8n-qiniu-node
description: 七牛AI社区节点使用指南。在配置七牛AI节点、使用Chat/Image/Video/Audio/Agent/Tools操作、生成AI内容、网页搜索、图像视频处理、语音合成、AI智能体或内容审核时使用。提供节点配置模式、操作名称参考、错误预防和模型选择指导。
---

# 七牛AI节点

在 n8n 工作流中配置和使用七牛 AI 社区节点的专家指南。

---

## 快速开始

使用以下基础模板配置七牛 AI 节点：

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "chat",  // chat, image, video, audio, agent, tools
    "operation": "completion",  // ⚠️ 使用 "completion" 而非 "complete"
    "model": "claude-4.5-sonnet",
    "prompt": "={{ $json.prompt }}"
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

**核心规则：**
1. 使用 `qiniuAiApi` 凭证类型
2. 操作名称：`completion`（非 `complete`）、`webSearch`（非 `search`）
3. 使用表达式：`={{ $json.field }}` 获取动态值
4. 启用重试：`retryOnFail: true, maxTries: 3`
5. 根据任务选择 resource：`chat`、`image`、`video`、`audio`、`agent`、`tools`

### 安装与配置

**安装节点：**
1. 设置 → 社区节点 → 安装
2. 输入 `n8n-nodes-qiniu-ai` → 安装
3. 重启 n8n 服务

**配置凭证：**
1. 凭证 → 新建 → 搜索「Qiniu AI API」
2. 输入 API Key（来自七牛云控制台）
3. （可选）设置 Base URL 用于私有部署

**凭证类型**：`qiniuAiApi`（需要 API Key）

---

## 常用模式

### 带上下文的对话补全

使用字符串拼接动态构建提示词：

```javascript
{
  "resource": "chat",
  "operation": "completion",
  "model": "claude-4.5-sonnet",
  "prompt": "={{ '主题：' + $json.topic + '\\n\\n相关信息：\\n' + $json.searchSummary }}"
}
```

### 图像→视频工作流

将图像二进制数据作为视频首帧：

```javascript
// 图像节点输出：binary.data
// 视频节点配置：
{
  "resource": "video",
  "operation": "generate",
  "firstFrameBinaryProperty": "data"  // ⚠️ 必须与图像节点二进制属性名一致
}
```

### 异步视频生成

长时间视频生成使用异步模式：

```javascript
// 步骤 1：启动生成（返回 taskId）
{
  "resource": "video",
  "operation": "generate",
  "waitForCompletion": false
}

// 步骤 2：查询状态
{
  "resource": "video",
  "operation": "queryStatus",
  "taskId": "={{ $json.taskId }}"
}
```

### 网页搜索→对话

将搜索结果与对话补全结合：

```javascript
// 先搜索
{
  "resource": "tools",
  "operation": "webSearch",  // ⚠️ 使用 "webSearch" 而非 "search"
  "query": "={{ $json.question }}"
}

// 再生成回答
{
  "resource": "chat",
  "operation": "completion",
  "prompt": "={{ '问题：' + $json.question + '\\n\\n搜索结果：\\n' + JSON.stringify($json.results) }}"
}
```

---

## 错误预防

### 错误的操作名称

```javascript
// ❌ 错误
"operation": "complete"  // 应为 "completion"
"operation": "search"     // 应为 "webSearch"

// ✅ 正确
"operation": "completion"
"operation": "webSearch"
```

### 缺少重试配置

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

### 硬编码值

```javascript
// ❌ 错误
"prompt": "生成关于AI的内容"

// ✅ 正确
"prompt": "={{ $json.topic || '默认主题' }}"
```

### 二进制属性不匹配

```javascript
// ❌ 错误 - 属性名不匹配
{
  "firstFrameBinaryProperty": "image"  // 图像节点输出 "data"
}

// ✅ 正确 - 匹配实际属性名
{
  "firstFrameBinaryProperty": "data"
}
```

### 长时间任务同步等待

```javascript
// ❌ 错误 - 会超时
{
  "resource": "video",
  "operation": "generate",
  "waitForCompletion": true
}

// ✅ 正确 - 使用异步模式
{
  "resource": "video",
  "operation": "generate",
  "waitForCompletion": false
}
// 然后使用 queryStatus 检查进度
```

---

## 模型选择

**对话模型：**
- 通用：`claude-4.5-sonnet`、`gemini-3.0-pro-preview`
- 快速：`qwen-turbo`、`gemini-2.5-flash`
- 复杂：`claude-4.5-opus`、`deepseek-r1`

**图像模型：**
- 高质量：`kling-v2-1`、`gemini-3.0-pro-image-preview`
- 快速：`gemini-2.5-flash-image`

**视频模型：**
- 高质量：`kling-video-o1`、`veo-3.1-generate-preview`
- 快速：`kling-v2-5-turbo`、`mimo-v2-flash`

完整模型列表见各操作文档。

---

## 资源选择

根据任务选择 resource：

- **chat** - 文本生成、问答、内容创作
- **image** - 图像生成、风格迁移
- **video** - 视频生成、图生视频
- **audio** - 语音合成、语音识别
- **agent** - 带工具的 AI 智能体、多步推理
- **tools** - 网页搜索、OCR、内容审核

详细操作指南见：
- [CHAT_OPERATIONS.md](CHAT_OPERATIONS.md) - 对话操作
- [IMAGE_OPERATIONS.md](IMAGE_OPERATIONS.md) - 图像操作
- [VIDEO_OPERATIONS.md](VIDEO_OPERATIONS.md) - 视频操作
- [AUDIO_OPERATIONS.md](AUDIO_OPERATIONS.md) - 音频操作
- [AGENT_OPERATIONS.md](AGENT_OPERATIONS.md) - 智能体操作
- [TOOLS_OPERATIONS.md](TOOLS_OPERATIONS.md) - 工具操作

---

## 最佳实践

### 1. 模型选择策略

根据任务需求选择模型：
- **速度优先**：使用 `qwen-turbo`、`gemini-2.5-flash`
- **质量优先**：使用 `claude-4.5-opus`、`deepseek-r1`
- **平衡**：使用 `claude-4.5-sonnet`、`gemini-3.0-pro-preview`

### 2. 重试配置

生产工作流务必启用重试：
```javascript
{
  "retryOnFail": true,
  "maxTries": 3  // 根据 API 可靠性调整
}
```

### 3. 长时间任务异步模式

视频生成（>30秒）使用异步模式：
```javascript
// 启动生成
{"waitForCompletion": false}

// 轮询状态
{"operation": "queryStatus", "taskId": "={{ $json.taskId }}"}
```

### 4. 表达式使用

所有动态值使用表达式：
```javascript
// ✅ 正确
"prompt": "={{ $json.topic + '\\n\\n' + $json.context }}"

// ❌ 错误
"prompt": "固定提示词"
```

### 5. 错误处理

妥善处理 API 错误：
- 启用重试应对瞬时故障
- 使用 IF 节点检查响应状态
- 记录错误便于调试

---

## 与其他 Skill 的集成

### n8n 表达式语法

使用表达式获取动态提示词和参数：
- `={{ $json.field }}` 访问数据
- `={{ JSON.stringify({...}) }}` 复杂对象
- `={{ $node["节点名称"].json.field }}` 跨节点数据

### n8n Code JavaScript

在 Code 节点中处理七牛 AI 响应：
```javascript
const response = $input.first().json;
const result = {
  json: {
    answer: response.result,
    model: response.model,
    tokens: response.usage?.total_tokens
  }
};
return [result];
```

### n8n MCP Tools Expert

使用 MCP 工具发现和配置七牛 AI 节点：
- `search_nodes({query: "qiniu"})` - 查找七牛 AI 节点
- `get_node({nodeType: "nodes-base.qiniuAi"})` - 获取节点详情
- `validate_node({...})` - 验证配置

### n8n Workflow Patterns

七牛 AI 常用模式：
- **Webhook → 七牛 AI → 响应**：聊天机器人工作流
- **Schedule → 七牛 AI → 通知**：每日摘要
- **HTTP Request → 七牛 AI → 数据库**：内容生成流水线

### n8n Node Configuration

理解七牛 AI 节点属性：
- 资源选择影响可用操作
- 操作名称必须完全匹配（`completion` 非 `complete`）
- 模型选择影响成本和质量

---

## 配置检查清单

部署七牛 AI 节点前确认：

- [ ] 已安装节点（`n8n-nodes-qiniu-ai`）
- [ ] 已配置凭证（`qiniuAiApi` 类型，含 API Key）
- [ ] 操作名称正确（`completion` 非 `complete`，`webSearch` 非 `search`）
- [ ] 动态值使用表达式（`={{ $json.field }}`）
- [ ] 已启用重试（`retryOnFail: true, maxTries: 3`）
- [ ] 已选择模型（适合任务）
- [ ] 二进制属性匹配（图生视频工作流）
- [ ] 长时间视频使用异步模式

---

## 更多资源

- **操作指南**：见 [CHAT_OPERATIONS.md](CHAT_OPERATIONS.md)、[IMAGE_OPERATIONS.md](IMAGE_OPERATIONS.md)、[VIDEO_OPERATIONS.md](VIDEO_OPERATIONS.md)、[AUDIO_OPERATIONS.md](AUDIO_OPERATIONS.md)、[AGENT_OPERATIONS.md](AGENT_OPERATIONS.md)、[TOOLS_OPERATIONS.md](TOOLS_OPERATIONS.md)
- **GitHub**：https://github.com/bowenQT/n8n-nodes-qiniu-ai
