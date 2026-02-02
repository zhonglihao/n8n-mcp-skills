# 音频操作

语音合成（TTS）和语音识别（ASR）能力。

---

## 快速开始

### 基础配置 - 语音合成（TTS）

```javascript
{
  "type": "n8n-nodes-qiniu-ai.qiniuAi",
  "typeVersion": 1,
  "parameters": {
    "resource": "audio",
    "operation": "tts",
    "text": "={{ $json.text }}",
    "voice": "zh-CN-XiaoxiaoNeural"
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

1. **操作**：`tts`（语音合成）或 `asr`（语音识别）
2. **二进制数据**：ASR 需要 `audioFile` 参数，使用 `={{ $binary.data }}`
3. **音色选择**：TTS 支持不同音色和参数
4. **语言支持**：ASR 支持多语言

---

## 常用模式

### 语音合成

```javascript
{
  "resource": "audio",
  "operation": "tts",
  "text": "={{ $json.content }}",
  "voice": "zh-CN-XiaoxiaoNeural",
  "speed": 1.0,
  "pitch": 1.0
}
```

### 语音识别

```javascript
{
  "resource": "audio",
  "operation": "asr",
  "audioFile": "={{ $binary.data }}",
  "language": "zh-CN"
}
```

### 音频处理工作流

```
音频上传
  ↓
ASR（语音转文字）
  ↓
文本处理
  ↓
TTS（文字转语音）
  ↓
音频输出
```

---

## 操作说明

### tts - 语音合成

将文字转换为语音音频。

**参数**：
- `text`（必填）：待转换的文本内容
- `voice`（可选）：音色/音调类型
- `speed`（可选）：语速（0.5-2.0，默认 1.0）
- `pitch`（可选）：音高（0.5-2.0，默认 1.0）
- `format`（可选）：输出格式（如 "mp3"、"wav"）

### asr - 语音识别

将语音音频转换为文字。

**参数**：
- `audioFile`（必填）：音频文件（二进制数据）
- `language`（可选）：语言代码（如 "zh-CN"、"en-US"）
- `format`（可选）：音频格式（如 "mp3"、"wav"）

---

## 错误预防

### ASR 缺少二进制数据

```javascript
// ❌ 错误 - 无音频文件
{
  "resource": "audio",
  "operation": "asr",
  "language": "zh-CN"
}

// ✅ 正确 - 包含音频文件
{
  "resource": "audio",
  "operation": "asr",
  "audioFile": "={{ $binary.data }}",
  "language": "zh-CN"
}
```

### 错误的操作名称

```javascript
// ❌ 错误
"operation": "textToSpeech"
"operation": "speechToText"

// ✅ 正确
"operation": "tts"
"operation": "asr"
```

### 硬编码文本

```javascript
// ❌ 错误
"text": "Hello, world"

// ✅ 正确
"text": "={{ $json.content }}"
```

### 错误的语言代码

```javascript
// ❌ 错误
"language": "chinese"

// ✅ 正确
"language": "zh-CN"
```

### 缺少重试

```javascript
// ❌ 错误 - 网络错误时失败
{
  "resource": "audio",
  "operation": "tts"
}

// ✅ 正确 - 处理瞬时故障
{
  "resource": "audio",
  "operation": "tts",
  "retryOnFail": true,
  "maxTries": 3
}
```

---

## 最佳实践

### 1. TTS 优化

- 选择合适音色
- 根据场景调整语速和音高
- 长文本考虑分段

### 2. ASR 优化

- 确保音频清晰
- 选择正确语言代码
- 多语言音频考虑分段

### 3. 性能

- 使用合适的音频格式和采样率
- 批量处理使用异步模式
- 启用重试应对网络错误

---

## 相关资源

- [SKILL.md](SKILL.md) - 主文档
