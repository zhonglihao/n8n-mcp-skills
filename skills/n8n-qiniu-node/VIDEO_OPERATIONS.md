# 视频操作

AI 视频生成、混剪及状态查询能力。

---

## 快速开始

### 基础配置 - 视频生成

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "video",
    "operation": "generate",
    "model": "kling-video-o1",
    "prompt": "={{ $json.description }}",
    "aspectRatio": "16:9"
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

1. **异步模式**：视频生成通常需要异步处理（generate → queryStatus）
2. **首帧**：可使用图像节点二进制数据作为首帧（`firstFrameBinaryProperty: "data"`）
3. **状态查询**：使用 `queryStatus` 操作检查生成进度
4. **超时**：视频生成耗时较长，需增加节点超时时间

---

## 常用模式

### 文生视频

```javascript
{
  "resource": "video",
  "operation": "generate",
  "model": "kling-video-o1",
  "prompt": "={{ $json.description }}",
  "aspectRatio": "16:9"
}
```

### 图像→视频工作流

使用生成的图像作为视频首帧：

**步骤 1：生成图像**
```javascript
{
  "resource": "image",
  "operation": "generate",
  "model": "kling-v2-1",
  "prompt": "Beautiful landscape",
  "waitForCompletion": true
}
```

**步骤 2：生成视频**
```javascript
{
  "resource": "video",
  "operation": "generate",
  "model": "kling-video-o1",
  "prompt": "Dynamic landscape video",
  "firstFrameBinaryProperty": "data",  // 使用上一节点图像
  "aspectRatio": "16:9"
}
```

### 异步视频生成

长时间视频生成：

**步骤 1：启动生成**
```javascript
{
  "resource": "video",
  "operation": "generate",
  "waitForCompletion": false  // 立即返回 taskId
}
```

**步骤 2：查询状态**
```javascript
{
  "resource": "video",
  "operation": "queryStatus",
  "taskId": "={{ $json.taskId }}"
}
```

---

## 支持的模型

### Kling（推荐）
- `kling-video-o1` - 最新版，推荐
- `kling-v2-1` - V2.1 版
- `kling-v2-5-turbo` - 快速版

### Veo
- `veo-3.1-generate-preview` - 最新预览版
- `veo-3.0-generate-preview` - V3.0 预览版
- `veo-2.0-generate-001` - V2.0 版

### 其他
- `sora-2` - Sora 2.0
- `minimax-m2` - MiniMax M2
- `mimo-v2-flash` - Mimo 快速版

---

## 操作说明

### generate - 生成视频

从文本提示词或图像创建新视频。

**参数**：
- `prompt`（必填）：视频描述
- `model`（必填）：模型名
- `aspectRatio`（可选）：宽高比，如 "16:9"、"9:16"、"1:1"
- `firstFrameBinaryProperty`（可选）：首帧图像二进制属性名

### mix - 视频混剪

混剪多个视频。

**参数**：
- `videoFiles`（必填）：视频文件数组
- `model`（必填）：模型名
- `mixConfig`（可选）：混剪配置

### queryStatus - 查询状态

查询异步视频生成任务状态。

**参数**：
- `taskId`（必填）：任务 ID

---

## 错误预防

### 长时间任务同步等待

```javascript
// ❌ 错误 - 会超时
{
  "resource": "video",
  "operation": "generate",
  "waitForCompletion": true  // 长视频可能超时
}

// ✅ 正确 - 使用异步模式
{
  "resource": "video",
  "operation": "generate",
  "waitForCompletion": false
}
// 然后使用 queryStatus 检查进度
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

### 状态查询缺少 taskId

```javascript
// ❌ 错误 - 无 taskId
{
  "resource": "video",
  "operation": "queryStatus"
}

// ✅ 正确 - 包含 taskId
{
  "resource": "video",
  "operation": "queryStatus",
  "taskId": "={{ $json.taskId }}"
}
```

### 硬编码提示词

```javascript
// ❌ 错误
"prompt": "A cat playing with a ball"

// ✅ 正确
"prompt": "={{ $json.description }}"
```

### 错误的模型选择

```javascript
// ❌ 错误 - 图像模型用于视频
"model": "kling-v2-1"

// ✅ 正确 - 视频模型
"model": "kling-video-o1"
```

---

## 最佳实践

### 1. 模型选择

- **高质量**：`kling-video-o1` 或 `veo-3.1-generate-preview`
- **快速生成**：`kling-v2-5-turbo` 或 `mimo-v2-flash`

### 2. 提示词优化

- 具体描述，包含动作、场景、风格
- 图生视频时描述动态效果
- 避免过于复杂的场景描述

### 3. 异步模式

- 长时间任务（>30秒）使用异步模式
- 定期轮询状态
- 设置合适超时值

### 4. 错误处理

- 视频生成增加节点超时时间
- 使用 queryStatus 检查进度
- 启用重试应对网络错误

---

## 相关资源

- [SKILL.md](SKILL.md) - 主文档
- [IMAGE_OPERATIONS.md](IMAGE_OPERATIONS.md) - 图像操作（图生视频工作流）
