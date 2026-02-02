# Message（消息）操作

飞书消息发送和接收操作详解。

---

## Quick Start

### Basic Configuration - Send Text Message

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "message",
    "operation": "message:send",  // ⚠️ 注意：格式为 "resource:operation"
    "receiveId": "={{ $json.userId }}",
    "receiveIdType": "user_id",
    "msgType": "text",
    "content": "={{ JSON.stringify({text: $json.message}) }}"  // ⚠️ 必须是JSON字符串
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu account"
    }
  },
  "retryOnFail": true,
  "maxTries": 3
}
```

### Essential Rules

1. **操作格式**: `message:send`（格式为 `资源:操作`）
2. **参数格式**: `content` 参数必须是JSON字符串，使用 `JSON.stringify()`
3. **接收者类型**: `receiveIdType` 可以是 `user_id`、`chat_id`、`open_id`、`union_id`
4. **消息类型**: `msgType` 支持 `text`、`post`、`image`、`interactive` 等

---

## 概述

Message资源提供飞书消息的发送和接收能力，支持多种消息类型，适用于通知、提醒、自动化消息等场景。

---

## 发送消息

### 发送文本消息

**基本配置**:
```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "message",
    "operation": "message:send",
    "receiveId": "={{ $json.userId }}",
    "receiveIdType": "user_id",
    "msgType": "text",
    "content": "={{ JSON.stringify({text: $json.message}) }}"  // ⚠️ 必须是JSON字符串
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu account"
    }
  }
}
```

**参数说明**:
- `receiveId`: 接收者ID（用户ID、群聊ID等）
- `receiveIdType`: 接收者ID类型（`user_id`、`chat_id`、`open_id`、`union_id`）
- `msgType`: 消息类型（`text`、`post`、`image`、`interactive`等）
- `content`: 消息内容（必须是JSON字符串格式）

### 发送富文本消息

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "message",
    "operation": "message:send",
    "receiveId": "={{ $json.chatId }}",
    "receiveIdType": "chat_id",
    "msgType": "post",
    "content": "={{ JSON.stringify({post: {zh_cn: {title: '通知', content: [[{tag: 'text', text: '这是一条富文本消息'}, {tag: 'a', text: '点击查看', href: 'https://example.com'}]]
          ]
        ]
      }
    }
  }
}
```

### 发送卡片消息

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "message",
    "operation": "message:send",
    "receiveId": "={{ $json.chatId }}",
    "receiveIdType": "chat_id",
    "msgType": "interactive",
    "content": "={{ JSON.stringify({card: {config: {wide_screen_mode: true}, elements: [{tag: 'div', text: {tag: 'lark_md', content: '这是一张卡片消息'}}]}}) }}"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu account"
    }
  }
}
```

---

## 接收消息（Webhook）

### 配置消息接收

1. **在飞书开放平台配置事件订阅**:
   - 配置事件订阅地址（n8n Webhook URL）
   - 订阅 `im.message.receive_v1` 事件

2. **在 n8n 中配置 Webhook 节点**:
   - 创建 Webhook 节点
   - 设置 HTTP Method 为 POST
   - 获取 Webhook URL

3. **处理消息数据**:
```javascript
// Webhook 数据在 $json.body 中
const event = $json.body.event;
const message = event.message;
const content = JSON.parse(message.content);

return [{
  json: {
    messageId: message.message_id,
    chatId: message.chat_id,
    content: content.text,
    senderId: event.sender.sender_id.user_id
  }
}];
```

---

## receiveIdType 类型说明

| 类型 | 说明 | 使用场景 |
|------|------|----------|
| `user_id` | 用户ID | 发送给特定用户 |
| `chat_id` | 群聊ID | 发送到群聊 |
| `open_id` | 开放平台用户ID | OAuth2场景 |
| `union_id` | 用户统一ID | 跨应用场景 |

---

## 消息类型（msgType）

### text - 文本消息
```javascript
{
  "text": "消息内容"
}
```

### post - 富文本消息
```javascript
{
  "post": {
    "zh_cn": {
      "title": "标题",
      "content": [[{"tag": "text", "text": "内容"}]]
    }
  }
}
```

### image - 图片消息
```javascript
{
  "image_key": "img_xxx"
}
```

### interactive - 卡片消息
```javascript
{
  "card": {
    "config": {},
    "elements": []
  }
}
```

---

## 常见模式

### 模式1：根据条件发送消息

```javascript
// IF节点判断条件
{
  "conditions": {
    "string": [{
      "value1": "={{ $json.status }}",
      "operation": "equals",
      "value2": "error"
    }]
  }
}

// 发送错误通知
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "message",
    "operation": "message:send",
    "receiveId": "={{ $json.adminId }}",
    "receiveIdType": "user_id",
    "msgType": "text",
    "content": "={{ JSON.stringify({text: '系统错误: ' + $json.error}) }}"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu account"
    }
  }
}
```

### 模式2：批量发送消息

```javascript
// Code节点处理批量发送
const users = $input.all();
const messages = users.map(user => ({
  json: {
    receiveId: user.json.userId,
    receiveIdType: "user_id",
    msgType: "text",
    content: JSON.stringify({text: `Hello ${user.json.name}!`})  // ⚠️ 必须是JSON字符串
  }
}));
return messages;
```

---

## 最佳实践

1. **使用表达式动态获取接收者ID**
2. **错误处理**: 设置 `continueOnFail: true`
3. **消息内容**: 避免硬编码，使用表达式动态生成
4. **权限检查**: 确保应用有发送消息的权限

---

**相关文档**: [SKILL.md](SKILL.md)
