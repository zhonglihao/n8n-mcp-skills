# 工具操作

内容安全与视频处理工具：网页搜索、OCR、图像/视频审核、视频帧提取。

---

## 快速开始

### 基础配置 - 网页搜索

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "tools",
    "operation": "webSearch",  // ⚠️ 使用 "webSearch" 而非 "search"
    "query": "={{ $json.keyword }}",
    "maxResults": 10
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

1. **操作名称**：`webSearch`（非 `search`）、`imageCensor`、`videoCensor`、`ocr`、`vframe`
2. **二进制数据**：OCR 和审核操作需要二进制数据，使用 `={{ $binary.data }}`
3. **异步审核**：视频审核为异步，需轮询状态
4. **结果格式**：不同操作返回不同格式

---

## 常用模式

### 网页搜索

```javascript
{
  "resource": "tools",
  "operation": "webSearch",
  "query": "={{ $json.keyword }}",
  "maxResults": 10
}
```

### OCR 识别

```javascript
{
  "resource": "tools",
  "operation": "ocr",
  "imageFile": "={{ $binary.data }}",
  "language": "zh-CN"
}
```

### 图像审核

```javascript
{
  "resource": "tools",
  "operation": "imageCensor",
  "imageUrl": "={{ $json.url || $json.imageUrl }}"
}
```

### 视频审核（异步）

```javascript
// 步骤 1：启动审核
{
  "resource": "tools",
  "operation": "videoCensor",
  "videoFile": "={{ $binary.data }}",
  "pollInterval": 5000
}

// 步骤 2：查询状态（如需要）
{
  "resource": "tools",
  "operation": "queryStatus",
  "taskId": "={{ $json.taskId }}"
}
```

---

## 操作说明

### webSearch - 网页搜索

AI 驱动的网页信息搜索。

**参数**：
- `query`（必填）：搜索关键词，支持表达式
- `maxResults`（可选）：最大结果数，默认 10，范围 1-50

**输出**：
- `title`：结果标题
- `url`：结果 URL
- `description`：结果描述
- `snippet`：内容摘要

### ocr - OCR 识别

识别图像中的文字。

**参数**：
- `imageFile`（必填）：图像文件（二进制数据）
- `language`（可选）：语言代码（如 "zh-CN"、"en-US"）

**输出**：
- `text`：识别文本
- `confidence`：识别置信度
- `regions`：文字区域信息（如支持）

### imageCensor - 图像审核

图像内容安全同步检测。

**参数**：
- `imageUrl`（推荐）：图像 URL（使用表达式：`={{ $json.url || $json.imageUrl }}`）
- `imageFile`（可选）：图像文件（二进制数据），提供 `imageUrl` 时可不填

**输出**：
- `safe`：是否安全（true/false）
- `suggest`：建议（pass/review/block）
- `scenes`：检测场景（porn/violence/politician 等）
- `details`：详细检测结果

### videoCensor - 视频审核

异步视频内容安全检测，支持轮询。

**参数**：
- `videoFile`（必填）：视频文件（二进制数据）
- `pollInterval`（可选）：轮询间隔（毫秒），默认 5000

**输出**：
- `taskId`：任务 ID
- `status`：任务状态
- `safe`：是否安全（完成时）
- `suggest`：建议
- `scenes`：检测场景

### vframe - 视频帧提取

从指定时间点提取视频帧。

**参数**：
- `videoUrl`（必填）：视频 URL
- `timeOffset`（必填）：时间戳，格式 "HH:MM:SS" 或秒数

**输出**：
- `imageUrl`：提取帧图像 URL
- `imageData`：Base64 编码图像数据（如支持）
- `timestamp`：时间戳

---

## 错误预防

### 网页搜索操作名称错误

```javascript
// ❌ 错误
"operation": "search"  // 应为 "webSearch"

// ✅ 正确
"operation": "webSearch"
```

### OCR/审核缺少二进制数据

```javascript
// ❌ 错误 - 无图像文件
{
  "resource": "tools",
  "operation": "ocr"
}

// ✅ 正确 - 包含图像文件
{
  "resource": "tools",
  "operation": "ocr",
  "imageFile": "={{ $binary.data }}"
}
```

### 硬编码图像 URL

```javascript
// ❌ 错误 - 硬编码 URL
{
  "operation": "imageCensor",
  "imageUrl": "https://example.com/image.jpg"
}

// ✅ 正确 - 使用表达式
{
  "operation": "imageCensor",
  "imageUrl": "={{ $json.url || $json.imageUrl }}"
}
```

### 状态查询缺少 taskId

```javascript
// ❌ 错误 - 无 taskId
{
  "resource": "tools",
  "operation": "queryStatus"
}

// ✅ 正确 - 包含 taskId
{
  "resource": "tools",
  "operation": "queryStatus",
  "taskId": "={{ $json.taskId }}"
}
```

### 帧提取时间格式错误

```javascript
// ❌ 错误 - 无效格式
{
  "operation": "vframe",
  "timeOffset": "5 seconds"
}

// ✅ 正确 - 使用 HH:MM:SS 或秒数
{
  "operation": "vframe",
  "timeOffset": "00:00:05"  // 或 "5"
}
```

---

## 操作名称参考

| 功能 | 正确操作 | 错误示例 |
|------|----------|----------|
| 网页搜索 | `webSearch` | ❌ `search` |
| OCR 识别 | `ocr` | - |
| 图像审核 | `imageCensor` | - |
| 视频审核 | `videoCensor` | - |
| 视频帧提取 | `vframe` | - |

**注意**：
- **Tools 资源**：网页搜索使用 `operation: "webSearch"`
- **Agent 内置工具**：Agent 节点内部使用 `"search"`（与 Tools 资源操作不同）

---

## 最佳实践

### 1. 搜索优化

- 使用具体关键词，避免过于宽泛的查询
- 根据实际需求设置 maxResults
- 重复查询可考虑缓存

### 2. 内容安全

- 发布前进行内容审核
- 视频审核使用异步模式，设置合理轮询间隔
- 根据审核结果采取相应措施

### 3. 性能

- 启用重试应对网络错误
- 批量处理使用 Split In Batches 节点
- 使用错误处理节点检查结果

---

## 相关资源

- [SKILL.md](SKILL.md) - 主文档
- [AGENT_OPERATIONS.md](AGENT_OPERATIONS.md) - 智能体操作（内置工具详情）
