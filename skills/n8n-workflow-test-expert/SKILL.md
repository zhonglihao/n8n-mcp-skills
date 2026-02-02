---
name: n8n-workflow-test-expert
description: 工作流检查与测试专家。在检查 n8n 工作流、验证节点配置、执行工作流测试、诊断工作流问题时使用。整合 n8n-mcp-tools-expert、n8n-validation-expert、n8n-workflow-patterns 等 SKILL 的检查知识，提供系统化检查清单和迭代维护指导。
---

# n8n 工作流检查专家

整合各 SKILL 知识，对 n8n 工作流进行系统化检查与测试的专家指南。

---

## 使用的 SKILL 整合

本 SKILL 整合以下 SKILL 的检查要点：

| SKILL | 检查维度 |
|-------|----------|
| **n8n-mcp-tools-expert** | validate_workflow、validate_node、n8n_test_workflow 工具使用 |
| **n8n-validation-expert** | 验证错误类型、验证循环、auto-sanitization |
| **n8n-workflow-patterns** | 工作流架构模式、5 大核心模式对照 |
| **n8n-node-configuration** | Resource/Operation 模式、属性依赖 |
| **n8n-expression-syntax** | 表达式语法、$json.body 等 |
| **n8n-feishu-node** | 飞书节点参数规范 |
| **n8n-qiniu-node** | 七牛 AI 节点配置规范 |

---

## 快速开始

### 检查流程（有 n8n API 时）

```
1. n8n_list_workflows() → 定位目标工作流
2. n8n_get_workflow(id) → 获取完整配置
3. validate_workflow(workflow) → 结构验证
4. validate_node(各节点) → 节点配置验证
5. n8n_test_workflow(id) → 执行测试（可选）
```

### 检查流程（无 API 时）

```
1. 获取工作流 JSON 或配置文档
2. 按 [WORKFLOW_CHECKLIST.md](references/WORKFLOW_CHECKLIST.md) 逐项检查
3. 对照对应节点 SKILL（如 n8n-feishu-node）验证配置
4. 记录问题并迭代修复
```

---

## 检查维度

### 1. 结构检查（n8n-workflow-patterns）

- 触发器类型与模式匹配（Webhook/Schedule/Manual）
- 节点连接完整性（无断连、无悬空）
- 数据流逻辑（输入→处理→输出）
- 错误处理（Error Trigger、Continue On Fail）

### 2. 配置验证（n8n-validation-expert + n8n-node-configuration）

- 各节点 resource/operation 正确
- 必填参数完整
- 表达式语法正确（`={{ }}`）
- 凭证引用有效

### 3. 节点规范（按节点类型）

- **飞书节点**：见 n8n-feishu-node（spreadsheetToke、app_toke、JSON.stringify）
- **七牛 AI 节点**：见 n8n-qiniu-node（completion 非 complete、webSearch 非 search）
- **Code 节点**：见 n8n-code-javascript（return 格式、$input.all()）
- **表达式**：见 n8n-expression-syntax（$json.body、$node 引用）

### 4. 最佳实践

- retryOnFail + maxTries 配置
- 动态值使用表达式
- 硬编码 ID 改为表达式
- 长时间任务使用异步模式

---

## 参考资源

- **[WORKFLOW_CHECKLIST.md](references/WORKFLOW_CHECKLIST.md)** - 完整检查清单，含 nodeTest 参考检查项

---

## nodeTest 工作流检查报告（参考）

**使用的 SKILL**：n8n-feishu-node、n8n-workflow-patterns、n8n-expression-syntax、n8n-validation-expert

**来源**：n8n-feishu-node EXAMPLES.md（已验证可执行）

**结构**：Schedule Trigger → Spreadsheet:getSheets → Spreadsheet:valuesRead

**检查结论**：
- ✅ 结构符合 Scheduled Tasks 模式（n8n-workflow-patterns）
- ✅ 飞书节点配置符合 n8n-feishu-node 规范（spreadsheetToke、operation 格式）
- ✅ 表达式正确：`$json.data.sheets[0].sheet_id`（n8n-expression-syntax）
- ⚠️ 建议：spreadsheetToke 硬编码，若 spreadsheet 可能变化建议改为表达式

详见 [WORKFLOW_CHECKLIST.md](references/WORKFLOW_CHECKLIST.md) 完整检查项。

---

## 迭代维护

检查后发现问题时：

1. **记录**：问题类型、节点名、具体配置
2. **对照**：查阅对应节点 SKILL 的 Error Prevention 章节
3. **修复**：按 SKILL 指导修改配置
4. **复验**：validate_node/validate_workflow 再次验证
5. **更新**：若发现 SKILL 未覆盖的问题，补充到本 SKILL 或对应 SKILL
