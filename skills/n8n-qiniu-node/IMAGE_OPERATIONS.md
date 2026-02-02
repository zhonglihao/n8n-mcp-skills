# 图像操作

AI 图像生成与编辑能力。

---

## 快速开始

### 基础配置 - 图像生成

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "image",
    "operation": "generate",
    "model": "kling-v2-1",
    "prompt": "={{ $json.description }}",
    "waitForCompletion": true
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

1. **操作**：`generate`（生成）或 `edit`（编辑）
2. **二进制数据**：编辑需要 `imageFile` 参数，使用 `={{ $binary.data }}`
3. **等待完成**：设置 `waitForCompletion: true` 等待生成完成
4. **图生视频**：生成的图像可作为视频首帧，见 [VIDEO_OPERATIONS.md](VIDEO_OPERATIONS.md)

---

## 常用模式

### 文生图

```javascript
{
  "resource": "image",
  "operation": "generate",
  "model": "kling-v2-1",
  "prompt": "={{ $json.description }}",
  "aspectRatio": "16:9",
  "waitForCompletion": true
}
```

### 编辑现有图像

```javascript
{
  "resource": "image",
  "operation": "edit",
  "model": "gemini-3.0-pro-image-preview",
  "imageFile": "={{ $binary.data }}",
  "prompt": "Convert to watercolor style",
  "waitForCompletion": true
}
```

### 图像→视频工作流

先生成图像，再作为视频首帧：

```
图像节点（generate）
  ↓ (输出: binary.data)
视频节点（generate）
  - firstFrameBinaryProperty: "data"
```

详见 [VIDEO_OPERATIONS.md](VIDEO_OPERATIONS.md)。

---

## 支持的模型

### Kling（推荐）
- `kling-v2-1` - 最新版，推荐
- `kling-v2` - V2 版
- `kling-v1-5` - V1.5 版

### Gemini
- `gemini-3.0-pro-image-preview` - 最新预览版
- `gemini-2.5-flash-image` - 快速版

### 其他
- `doubao-1.5-vision-pro` - 豆包视觉模型
- `qwen2.5-vl-72b-instruct` - 通义视觉模型

---

## 操作说明

### generate - 生成图像

从文本提示词创建新图像。

**输出结构**（JSON）：
```javascript
{
  "images": [{ "url": "https://...", "index": 0 }],
  "status": "succeed",
  "taskId": "..."
}
```
图片 URL 在 `images[0].url`。下游 Code 节点提取示例：`d.images?.[0]?.url || d.url || d.imageUrl || null`。

**参数**：
- `prompt`（必填）：图像描述
- `model`（必填）：模型名
- `waitForCompletion`（可选）：等待完成，默认 true
- `size`（可选）：图像尺寸，如 "1024x1024"
- `aspectRatio`（可选）：宽高比，如 "16:9"

### edit - 编辑图像

编辑现有图像。

**参数**：
- `imageFile`（必填）：图像文件（二进制数据）
- `prompt`（必填）：编辑描述
- `model`（必填）：模型名
- `waitForCompletion`（可选）：等待完成

---

## 错误预防

### 编辑缺少二进制数据

```javascript
// ❌ 错误 - 无图像文件
{
  "resource": "image",
  "operation": "edit",
  "prompt": "Change background"
}

// ✅ 正确 - 包含图像文件
{
  "resource": "image",
  "operation": "edit",
  "imageFile": "={{ $binary.data }}",
  "prompt": "Change background"
}
```

### 错误的二进制属性名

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

### 硬编码提示词

```javascript
// ❌ 错误
"prompt": "Beautiful sunset"

// ✅ 正确
"prompt": "={{ $json.description }}"
```

### 错误的模型选择

```javascript
// ❌ 错误 - 对话模型用于图像
"model": "claude-4.5-sonnet"

// ✅ 正确 - 图像模型
"model": "kling-v2-1"
```

### 缺少等待完成

```javascript
// ❌ 错误 - 可能提前返回
{
  "operation": "generate",
  "waitForCompletion": false
}

// ✅ 正确 - 等待结果
{
  "operation": "generate",
  "waitForCompletion": true
}
```

---

## 最佳实践

### 1. 模型选择

- **高质量**：`kling-v2-1` 或 `gemini-3.0-pro-image-preview`
- **快速生成**：`gemini-2.5-flash-image`

### 2. 提示词优化

- 使用具体、详细的描述
- 包含风格、色彩、构图元素
- 避免抽象描述

### 3. 性能

- 批量生成使用异步模式
- 设置合适图像尺寸平衡质量与速度
- 启用重试应对网络错误

---

## 相关资源

- [SKILL.md](SKILL.md) - 主文档
- [VIDEO_OPERATIONS.md](VIDEO_OPERATIONS.md) - 视频操作（图生视频工作流）
