# 工作流检查清单

系统化检查 n8n 工作流的完整清单。

---

## 通用检查项

### 结构

- [ ] 触发器已配置且类型正确
- [ ] 节点连接完整（无断连、无悬空节点）
- [ ] 数据流逻辑清晰（输入→处理→输出）
- [ ] 错误处理已配置（Error Trigger 或 Continue On Fail）

### 配置

- [ ] 各节点 resource/operation 正确
- [ ] 必填参数已填写
- [ ] 凭证引用有效
- [ ] retryOnFail + maxTries 已启用（生产环境）

### 表达式

- [ ] 动态值使用 `={{ }}` 包裹
- [ ] Webhook 数据使用 `$json.body`
- [ ] 跨节点引用使用 `$node["节点名"].json.field`
- [ ] 节点名含空格时使用引号

---

## nodeTest 工作流检查（参考）

**来源**：n8n-feishu-node EXAMPLES.md（已验证可执行）

**结构**：Schedule Trigger → Spreadsheet:getSheets → Spreadsheet:valuesRead

### 节点 1：获取工作表列表（getSheets）

| 检查项 | 状态 | 说明 |
|--------|------|------|
| resource | ✅ | `spreadsheet` |
| operation | ✅ | `spreadsheet:getSheets` |
| spreadsheetToke | ⚠️ | 当前硬编码，建议改为表达式或工作流变量 |
| credentials | ✅ | feishuCredentialsApi |
| retryOnFail | ✅ | true |
| maxTries | ✅ | 5 |

### 节点 2：读取数据（valuesRead）

| 检查项 | 状态 | 说明 |
|--------|------|------|
| resource | ✅ | `spreadsheet` |
| operation | ✅ | `spreadsheet:valuesRead` |
| spreadsheetToke | ⚠️ | 与节点 1 一致，若 spreadsheet 固定可接受 |
| range | ✅ | `={{ $json.data.sheets[0].sheet_id }}!A:C` 表达式正确 |
| credentials | ✅ | feishuCredentialsApi |
| retryOnFail | ✅ | true |

### 飞书节点规范对照（n8n-feishu-node）

- [x] 操作格式：`spreadsheet:getSheets`、`spreadsheet:valuesRead`（resource:operation）
- [x] 参数名：`spreadsheetToke`（非 spreadsheet_token）
- [x] range 格式：`工作表ID!列范围`（如 `shtcnxxx!A:C`）
- [x] 表达式引用上游：`$json.data.sheets[0].sheet_id`

### 建议改进（迭代维护项）

1. **spreadsheetToke**：若 spreadsheet 可能变化，建议用工作流静态数据或表达式
2. **节点 2 spreadsheetToke**：可改为 `={{ $('节点1名称').item.json.spreadsheetToken }}` 实现动态传递（需确认 getSheets 输出结构）

**迭代维护**：检查新工作流时，将检查结果追加到本文档对应节点类型章节。

---

## 按节点类型的专项检查

### 飞书节点（n8n-feishu-node）

- [ ] operation 格式：`resource:operation`（如 `message:send`）
- [ ] content/body/values 使用 `JSON.stringify()`
- [ ] 参数名：`spreadsheetToke`、`app_toke`（少 n）

### 七牛 AI 节点（n8n-qiniu-node）

- [ ] operation：`completion`（非 complete）、`webSearch`（非 search）
- [ ] 动态值使用表达式
- [ ] 长时间视频使用 waitForCompletion: false + queryStatus

### Code 节点（n8n-code-javascript）

- [ ] 返回格式：`[{json: {...}}]`
- [ ] Webhook 数据：`$json.body`
- [ ] 使用 `$input.all()` 或 `$input.first()`

### 表达式（n8n-expression-syntax）

- [ ] 使用 `{{ }}` 包裹
- [ ] Webhook：`$json.body.field`
- [ ] 节点引用：`$node["节点名"].json.field`
