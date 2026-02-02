# 工作流示例

基于GitHub仓库和实际工作流的配置示例。

---

## 实际工作流示例：读取电子表格数据

**来源**: nodeTest工作流（已验证可执行）。检查见 [n8n-workflow-test-expert](../n8n-workflow-test-expert/SKILL.md)

### 工作流结构

```
Schedule Trigger → Spreadsheet:getSheets → Spreadsheet:valuesRead
```

### 节点1: 获取工作表列表

**节点配置**:
```json
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "spreadsheet",
    "operation": "spreadsheet:getSheets",
    "spreadsheetToke": "JCVbst2rfhzu5qtSNGvcCLAHnJe"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "0oPAkQPlbbGlqYXQ",
      "name": "Feishu account"
    }
  },
  "retryOnFail": true,
  "maxTries": 5
}
```

**输出示例**:
```json
{
  "data": {
    "sheets": [
      {
        "sheet_id": "shtcnxxx",
        "title": "Sheet1"
      }
    ]
  }
}
```

### 节点2: 读取数据

**节点配置**:
```json
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "spreadsheet",
    "operation": "spreadsheet:valuesRead",
    "spreadsheetToke": "JCVbst2rfhzu5qtSNGvcCLAHnJe",
    "range": "={{ $json.data.sheets[0].sheet_id }}!A:C"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "0oPAkQPlbbGlqYXQ",
      "name": "Feishu account"
    }
  },
  "retryOnFail": true,
  "maxTries": 5
}
```

**关键点**:
- ✅ 使用表达式动态获取工作表ID：`$json.data.sheets[0].sheet_id`
- ✅ 参数名：`spreadsheetToke`（注意大小写）
- ✅ 范围格式：`工作表ID!列范围`（如 `shtcnxxx!A:C`）

---

## 示例1: 发送消息通知

---

## 示例1: 发送消息通知

在工作流完成后发送飞书消息通知。

### 配置示例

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
    "content": "={{ JSON.stringify({text: '内容生成完成！\\n主题：' + $json.topic}) }}"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu Credentials account"
    }
  }
}
```

### 注意事项

1. **content参数格式**: 必须是JSON字符串，不是对象
2. **凭证配置**: 需要在credentials中指定feishuCredentialsApi
3. **receiveId**: 可以使用表达式动态获取用户ID

---

## 示例2: 保存大纲到多维表格

将生成的内容大纲保存到飞书多维表格。

### 步骤1: 解析多维表格URL

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "bitable",
    "operation": "bitable:parseUrl",
    "url": "https://example.feishu.cn/wiki/Rk1zwCGVfiLtA3kCachctbP5nDg?table=tblpGxqhn5BO62xz&view=vewYdM93ZT"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu Credentials account"
    }
  }
}
```

**输出**: 
```json
{
  "app_token": "bascnxxx",
  "table_id": "tblpGxqhn5BO62xz",
  "view_id": "vewYdM93ZT"
}
```

### 步骤2: 新增记录

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "bitable",
    "operation": "bitable:table:record:add",
    "app_toke": "={{ $('解析多维表格地址').item.json.app_token }}",
    "table_id": "={{ $('解析多维表格地址').item.json.table_id }}",
    "body": "={{ JSON.stringify({fields: {主题: $json.topic, 大纲: JSON.stringify($json.outline)}}) }}"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu Credentials account"
    }
  }
}
```

**注意事项**:
- `app_toke` 参数名（少一个n）
- `body` 必须是JSON字符串格式
- 字段名需要与表格中的字段名匹配

---

## 示例3: 读取电子表格数据

从知识库中的电子表格读取数据。

### 步骤1: 获取知识空间节点信息

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "wiki_spaces",
    "operation": "wiki:spaces:node:info",
    "token": "G1DtwKCE7iV3mrk6ThocuO5PnEh"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu Credentials account"
    }
  }
}
```

**输出**: 
```json
{
  "data": {
    "node": {
      "obj_token": "Iow7sNNEphp3WbtnbCscPqabcef"
    }
  }
}
```

### 步骤2: 获取电子表格信息

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "spreadsheet",
    "operation": "spreadsheet:getInfo",
    "spreadsheetToke": "={{ $json.data.node.obj_token }}"  // ✅ 参数名：spreadsheetToke
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu Credentials account"
    }
  }
}
```

### 步骤3: 读取数据

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "spreadsheet",
    "operation": "spreadsheet:valuesRead",
    "spreadsheetToke": "={{ $json.data.spreadsheet.token }}",
    "range": "={{ $json.data.updatedRange }}"
  },
  "credentials": {
    "feishuCredentialsApi": {
      "id": "凭证ID",
      "name": "Feishu Credentials account"
    }
  }
}
```

---

## 常见配置模式

### 模式1: 使用表达式引用上游节点

```javascript
// 从上游节点获取app_token
"app_toke": "={{ $('解析多维表格地址').item.json.app_token }}"

// 从当前输入获取数据
"table_id": "={{ $json.table_id }}"

// 组合多个字段
"body": "={{ JSON.stringify({fields: {名称: $json.topic, 时间: new Date().toISOString()}}) }}"
```

### 模式2: 错误处理

```javascript
{
  "continueOnFail": true,
  "onError": "continueErrorOutput",
  "retryOnFail": true,
  "maxTries": 3,
  "waitBetweenTries": 1000
}
```

### 模式3: 批量操作

```javascript
// Code节点中准备批量数据
const items = $input.all();
const records = items.map(item => ({
  json: {
    app_toke: item.json.app_token,
    table_id: item.json.table_id,
    body: JSON.stringify({
      fields: {
        主题: item.json.topic,
        大纲: JSON.stringify(item.json.outline)
      }
    })
  }
}));
return records;
```

---

## 参数格式说明

### content参数（消息操作）

**文本消息**:
```javascript
// ✅ 正确：JSON字符串
"content": "={{ JSON.stringify({text: '消息内容'}) }}"

// ❌ 错误：对象格式
"content": {
  "text": "消息内容"
}
```

### body参数（多维表格操作）

**新增记录**:
```javascript
// ✅ 正确：JSON字符串
"body": "={{ JSON.stringify({fields: {名称: '测试', 状态: '完成'}}) }}"

// ❌ 错误：对象格式
"body": {
  "fields": {
    "名称": "测试"
  }
}
```

### values参数（电子表格操作）

**写入数据**:
```javascript
// ✅ 正确：JSON字符串数组
"values": "={{ JSON.stringify([['表头1', '表头2'], ['数据1', '数据2']]) }}"

// ❌ 错误：数组格式
"values": [["表头1", "表头2"], ["数据1", "数据2"]]
```

---

**相关文档**: [SKILL.md](SKILL.md), [CONFIGURATION.md](CONFIGURATION.md)
