---
name: n8n-feishu-node
description: Expert guide for using n8n-nodes-feishu-lite community node. Use when configuring Feishu node, working with messages, documents, sheets, bitable, calendar, tasks, or other Feishu resources in n8n workflows. Use when sending Feishu messages, reading/writing spreadsheets, managing bitable records, creating calendar events, or integrating Feishu API. Provides node configuration patterns, operation format reference, parameter format requirements, and error prevention guidance.
---

# 飞书节点

Expert guidance for configuring and using Feishu community node in n8n workflows.

---

## Quick Start

Configure Feishu node with this basic template:

```javascript
{
  "type": "n8n-nodes-feishu-lite.feishuNode",
  "typeVersion": 1,
  "parameters": {
    "resource": "message",
    "operation": "message:send",  // ⚠️ Format: "resource:operation"
    "receiveId": "={{ $json.userId }}",
    "receiveIdType": "user_id",
    "msgType": "text",
    "content": "={{ JSON.stringify({text: $json.message}) }}"  // ⚠️ Must be JSON string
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

**Essential rules:**
1. Operation format: `资源:操作` (e.g., `message:send`, `spreadsheet:valuesRead`)
2. JSON parameters must be strings: Use `JSON.stringify()` for `content`, `body`, `values`
3. Parameter names: `spreadsheetToke` (not `spreadsheet_token`), `app_toke` (not `app_token`)
4. Credentials: Use `feishuCredentialsApi` with `app_id` and `app_secret`
5. Permissions: Add app to documents/tables before using app tokens

### Installation & Setup

**Install node**:
1. Settings → Community Nodes → Install
2. Enter `n8n-nodes-feishu-lite` → Install
3. Restart n8n service

**Configure credentials**:
1. Create app in Feishu Open Platform (https://open.feishu.cn/)
2. Get `app_id` and `app_secret`
3. Configure app permissions (e.g., `im:message` for messages, `bitable:app` for tables)
4. In n8n: Credentials → New → Search "Feishu API"
5. Enter `app_id` and `app_secret`

**Important**: For document/table operations, add app to document:
- Document → `···` → `更多` → `添加文档应用` → Search your app

**Credential type**: `feishuCredentialsApi` (requires `app_id`, `app_secret`)

---

## Common Patterns

### Send Notification Message

Send messages with dynamic content:

```javascript
{
  "resource": "message",
  "operation": "message:send",
  "receiveId": "={{ $json.userId }}",
  "receiveIdType": "user_id",
  "msgType": "text",
  "content": "={{ JSON.stringify({text: '通知：' + $json.message}) }}"
}
```

### Read Spreadsheet Data

Read data using dynamic sheet ID:

```javascript
// Get sheets first
{
  "resource": "spreadsheet",
  "operation": "spreadsheet:getSheets",
  "spreadsheetToke": "={{ $json.spreadsheetToken }}"
}

// Read using sheet ID from previous node
{
  "resource": "spreadsheet",
  "operation": "spreadsheet:valuesRead",
  "spreadsheetToke": "={{ $json.spreadsheetToken }}",
  "range": "={{ $json.data.sheets[0].sheet_id }}!A:C"
}
```

### Save to Bitable

Store workflow results in Bitable:

```javascript
// Parse URL to get app_token and table_id
{
  "resource": "bitable",
  "operation": "bitable:parseUrl",
  "url": "https://example.feishu.cn/wiki/xxx?table=tblxxx"
}

// Add record
{
  "resource": "bitable",
  "operation": "bitable:table:record:add",
  "app_toke": "={{ $json.app_token }}",  // ⚠️ "app_toke" not "app_token"
  "table_id": "={{ $json.table_id }}",
  "body": "={{ JSON.stringify({fields: {名称: $json.topic}}) }}"  // ⚠️ Must be JSON string
}
```

---

## Error Prevention

### JSON Parameters Not Stringified

```javascript
// ❌ WRONG - Direct object
{
  "content": {text: "Hello"}
  "body": {fields: {名称: "测试"}}
  "values": [["A", "B"]]
}

// ✅ CORRECT - JSON string
{
  "content": "={{ JSON.stringify({text: 'Hello'}) }}"
  "body": "={{ JSON.stringify({fields: {名称: '测试'}}) }}"
  "values": "={{ JSON.stringify([['A', 'B']]) }}"
}
```

### Wrong Parameter Names

```javascript
// ❌ WRONG
{
  "spreadsheet_token": "...",  // Should be spreadsheetToke
  "app_token": "..."           // Should be app_toke
}

// ✅ CORRECT
{
  "spreadsheetToke": "...",    // Note capitalization
  "app_toke": "..."            // Note missing 'n'
}
```

### Wrong Operation Format

```javascript
// ❌ WRONG - Missing resource prefix
{
  "resource": "message",
  "operation": "send"
}

// ✅ CORRECT - resource:operation format
{
  "resource": "message",
  "operation": "message:send"
}
```

### Missing App Permissions

Before using app tokens:
1. Add app to document/table: Document → `···` → `更多` → `添加文档应用`
2. Configure permissions in Feishu Open Platform
3. Verify app has required scopes

### Hardcoded IDs

```javascript
// ❌ WRONG
{
  "receiveId": "oc_123456789",
  "spreadsheetToke": "Iow7sNNEphp3WbtnbCscPqabcef"
}

// ✅ CORRECT
{
  "receiveId": "={{ $json.userId }}",
  "spreadsheetToke": "={{ $json.spreadsheetToken }}"
}
```

---

## Parameter Format Requirements

**JSON string parameters** (must use `JSON.stringify()`):
- `content` (message operations)
- `body` (bitable operations)
- `values` (spreadsheet operations)

**Special parameter names**:
- `spreadsheetToke` (not `spreadsheet_token` or `spreadsheetToken`)
- `app_toke` (not `app_token` - missing 'n')

**Operation format**: `资源:操作` (e.g., `message:send`, `spreadsheet:valuesRead`)

---

## Resource Quick Reference

| Resource | Common Operations | Use When |
|----------|------------------|----------|
| `message` | `message:send`, `message:batchSend` | Send notifications, alerts |
| `spreadsheet` | `spreadsheet:getSheets`, `spreadsheet:valuesRead`, `spreadsheet:valuesWrite` | Read/write spreadsheet data |
| `bitable` | `bitable:parseUrl`, `bitable:table:record:add` | Store structured data |
| `calendar` | `calendar:event:create`, `calendar:event:update` | Manage calendar events |
| `task` | `task:create`, `task:update` | Create and manage tasks |

For complete operation list, see [OPERATIONS_REFERENCE.md](OPERATIONS_REFERENCE.md).

For detailed operation guides, see:
- [MESSAGE_OPERATIONS.md](MESSAGE_OPERATIONS.md) - Message operations
- [EXAMPLES.md](EXAMPLES.md) - Workflow examples with actual configurations

---

## Best Practices

### 1. JSON Stringification

Always stringify JSON parameters:
```javascript
// ✅ CORRECT
"content": "={{ JSON.stringify({text: $json.message}) }}"
"body": "={{ JSON.stringify({fields: {名称: $json.name}}) }}"

// ❌ WRONG
"content": {text: $json.message}
```

### 2. Operation Format

Use correct operation format (`resource:operation`):
```javascript
// ✅ CORRECT
"operation": "message:send"
"operation": "spreadsheet:valuesRead"

// ❌ WRONG
"operation": "send"
"operation": "valuesRead"
```

### 3. Parameter Names

Use exact parameter names:
- `spreadsheetToke` (not `spreadsheet_token` or `spreadsheetToken`)
- `app_toke` (not `app_token` - missing 'n')

### 4. App Permissions

Configure permissions before using:
- Messages: `im:message` scope
- Spreadsheets: Add app to document
- Bitable: `bitable:app` scope + add app to table

### 5. Error Handling

Enable retry for API calls:
```javascript
{
  "retryOnFail": true,
  "maxTries": 3
}
```

### 6. Dynamic Values

Use expressions for all dynamic values:
```javascript
// ✅ GOOD
"receiveId": "={{ $json.userId }}"
"range": "={{ $json.sheetId }}!A:C"

// ❌ BAD
"receiveId": "oc_123456789"
```

---

## Integration with Other Skills

### n8n Expression Syntax

Use expressions for dynamic parameters:
- `={{ $json.field }}` for accessing current node data
- `={{ $node["Node Name"].json.field }}` for cross-node references
- `={{ JSON.stringify({...}) }}` for JSON string parameters

### n8n Code JavaScript

Process Feishu responses in Code nodes:
```javascript
const sheets = $input.first().json.data.sheets;
const sheetIds = sheets.map(sheet => sheet.sheet_id);
return [{json: {sheetIds}}];
```

### n8n MCP Tools Expert

Use MCP tools to discover and configure Feishu nodes:
- `search_nodes({query: "feishu"})` - Find Feishu node
- `get_node({nodeType: "nodes-base.feishuNode"})` - Get node details
- `validate_node({...})` - Validate configuration

### n8n Workflow Patterns

Common patterns with Feishu:
- **Webhook → Feishu Message**: Notification workflows
- **Schedule → Spreadsheet Read → Process**: Data sync workflows
- **HTTP Request → Bitable Write**: Data collection workflows

### n8n Node Configuration

Understand Feishu node properties:
- Operation format: `resource:operation` (e.g., `message:send`)
- JSON parameters must be strings
- Parameter names are case-sensitive (`spreadsheetToke` not `spreadsheetToken`)

### n8n Validation Expert

Validate Feishu node configurations:
- Check operation format correctness
- Verify JSON string parameters
- Validate parameter names

---

## Configuration Checklist

Before deploying Feishu nodes:

- [ ] Node installed (`n8n-nodes-feishu-lite`)
- [ ] Credentials configured (`feishuCredentialsApi` with `app_id`, `app_secret`)
- [ ] App permissions configured (scopes set in Feishu Open Platform)
- [ ] App added to documents/tables (if using document/table operations)
- [ ] Operation format correct (`资源:操作` format)
- [ ] JSON parameters stringified (`JSON.stringify()` for `content`, `body`, `values`)
- [ ] Parameter names correct (`spreadsheetToke`, `app_toke`)
- [ ] Expressions used for dynamic values (`={{ $json.field }}`)
- [ ] Retry enabled (`retryOnFail: true`)

---

## Additional Resources

- **Examples**: [EXAMPLES.md](EXAMPLES.md) - Workflow examples with actual configurations
- **Message Operations**: [MESSAGE_OPERATIONS.md](MESSAGE_OPERATIONS.md) - Detailed message guide
- **Operations Reference**: [OPERATIONS_REFERENCE.md](OPERATIONS_REFERENCE.md) - Complete operation list
- **GitHub**: https://github.com/other-blowsnow/n8n-nodes-feishu-lite
- **Feishu Open Platform**: https://open.feishu.cn/
