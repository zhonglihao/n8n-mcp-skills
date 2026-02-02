# 操作参考手册

飞书节点所有可用操作的完整参考。

---

## 知识库（Wiki Spaces）

### 知识空间管理

| 操作 | 说明 |
|------|------|
| `wiki:spaces:list` | 获取知识空间列表 |
| `wiki:spaces:info` | 获取知识空间信息 |
| `wiki:spaces:update` | 更新知识空间设置 |
| `wiki:spaces:member:delete` | 删除知识空间成员 |
| `wiki:spaces:member:list` | 获取知识空间成员列表 |
| `wiki:spaces:member:add` | 添加知识空间成员 |

### 节点操作

| 操作 | 说明 |
|------|------|
| `wiki:spaces:node:updateTitle` | 更新知识空间节点标题 |
| `wiki:spaces:node:move` | 移动知识空间节点 |
| `wiki:spaces:node:info` | 获取知识空间节点信息 |
| `wiki:spaces:node:list` | 获取知识空间子节点列表 |
| `wiki:spaces:node:create` | 创建知识空间节点 |
| `wiki:spaces:node:copy` | 创建知识空间节点副本 |

---

## 通讯录（Contact）

| 操作 | 说明 |
|------|------|
| `contact:user:info` | 获取用户信息 |
| `contact:user:getId` | 通过手机号或邮箱获取用户ID |

---

## 任务（Task）

| 操作 | 说明 |
|------|------|
| `task:update` | 更新任务 |
| `task:get` | 获取任务详情 |
| `task:delete` | 删除任务 |
| `task:create` | 创建任务 |
| `task:member:remove` | 移除任务成员 |
| `task:member:add` | 添加任务成员 |

---

## 电子表格（Spreadsheet）

### 表格管理

| 操作 | 说明 |
|------|------|
| `spreadsheet:update` | 修改电子表格属性 |
| `spreadsheet:getInfo` | 获取电子表格信息 |
| `spreadsheet:create` | 创建电子表格 |

### 工作表操作

| 操作 | 说明 |
|------|------|
| `spreadsheet:getSheets` | 获取工作表 |
| `spreadsheet:deleteSheet` | 删除工作表 |
| `spreadsheet:copySheet` | 复制工作表 |
| `spreadsheet:addSheet` | 新增工作表 |
| `spreadsheet:querySheet` | 查询工作表 |

### 行列操作

| 操作 | 说明 |
|------|------|
| `spreadsheet:updateDimension` | 更新行列 |
| `spreadsheet:moveDimension` | 移动行列 |
| `spreadsheet:insertDimension` | 插入行列 |
| `spreadsheet:deleteDimension` | 删除行列 |
| `spreadsheet:addDimension` | 增加行列 |

### 单元格操作

| 操作 | 说明 |
|------|------|
| `spreadsheet:splitCell` | 拆分单元格 |
| `spreadsheet:setCellStyle` | 设置单元格样式 |
| `spreadsheet:replaceCell` | 替换单元格 |
| `spreadsheet:mergeCell` | 合并单元格 |
| `spreadsheet:findCell` | 查找单元格 |

### 数据操作

| 操作 | 说明 |
|------|------|
| `spreadsheet:valuesWrite` | 写入数据 |
| `spreadsheet:valuesRead` | 读取单个范围 |
| `spreadsheet:valuesInsert` | 插入数据 |
| `spreadsheet:valuesWriteImage` | 写入图片 |
| `spreadsheet:valuesAutoWrite` | 自动写入数据 |
| `spreadsheet:valuesAppend` | 追加数据 |

---

## 云空间（Drive）

| 操作 | 说明 |
|------|------|
| `drive:upload` | 上传素材 |
| `drive:uploadByUrl` | 上传素材通过Url |

---

## 消息（Message）

| 操作 | 说明 |
|------|------|
| `message:send` | 发送消息 |
| `message:reply` | 回复消息 |
| `message:recall` | 撤回消息 |
| `message:forward` | 转发消息 |
| `message:edit` | 编辑消息 |
| `message:batchSend` | 批量发送消息 |
| `message:batchRecall` | 批量撤回消息 |

---

## 云文档（Document）

| 操作 | 说明 |
|------|------|
| `document:getPlainText` | 获取文档纯文本内容 |
| `document:getInfo` | 获取文档基本信息 |
| `document:getBlocks` | 获取文档所有块 |
| `document:create` | 创建文档 |
| `document:block:update` | 更新块的内容 |
| `document:block:delete` | 删除块 |
| `document:block:create` | 创建块 |
| `document:block:createNested` | 创建嵌套块 |

---

## 日历（Calendar）

### 日历管理

| 操作 | 说明 |
|------|------|
| `calendar:search` | 搜索日历 |
| `calendar:getInfo` | 查询日历信息 |
| `calendar:getPrimary` | 查询主日历信息 |
| `calendar:delete` | 删除共享日历 |
| `calendar:create` | 创建共享日历 |

### 日程操作

| 操作 | 说明 |
|------|------|
| `calendar:event:update` | 更新日程 |
| `calendar:event:search` | 搜索日程 |
| `calendar:event:list` | 获取日程列表 |
| `calendar:event:get` | 获取日程 |
| `calendar:event:delete` | 删除日程 |
| `calendar:event:create` | 创建日程 |

### 参与人管理

| 操作 | 说明 |
|------|------|
| `calendar:event:attendee:list` | 获取日程参与人列表 |
| `calendar:event:attendee:delete` | 删除日程参与人 |
| `calendar:event:attendee:add` | 添加日程参与人 |

### 会议群

| 操作 | 说明 |
|------|------|
| `calendar:event:meetingChat:unbind` | 解绑会议群 |
| `calendar:event:meetingChat:create` | 创建会议群 |

---

## 多维表格（Bitable）

### 表格管理

| 操作 | 说明 |
|------|------|
| `bitable:parseUrl` | 解析多维表格地址 |
| `bitable:updateMeta` | 更新多维表格元数据 |
| `bitable:getMeta` | 获取多维表格元数据 |
| `bitable:create` | 创建多维表格 |
| `bitable:copy` | 复制多维表格 |

### 数据表操作

| 操作 | 说明 |
|------|------|
| `bitable:table:update` | 更新数据表 |
| `bitable:table:list` | 列出数据表 |
| `bitable:table:delete` | 删除数据表 |
| `bitable:table:add` | 新增数据表 |

### 视图管理

| 操作 | 说明 |
|------|------|
| `bitable:view:update` | 更新视图 |
| `bitable:view:list` | 列出视图 |
| `bitable:view:get` | 获取视图 |
| `bitable:view:delete` | 删除视图 |
| `bitable:view:add` | 新增视图 |

### 记录操作

| 操作 | 说明 |
|------|------|
| `bitable:table:record:update` | 更新记录 |
| `bitable:table:record:query` | 查询记录 |
| `bitable:table:record:get` | 查询记录-通过记录ID |
| `bitable:table:record:delete` | 删除记录 |
| `bitable:table:record:batchUpdate` | 批量更新记录 |
| `bitable:table:record:batchDelete` | 批量删除记录 |
| `bitable:table:record:batchAdd` | 批量新增记录 |
| `bitable:table:record:add` | 新增记录 |

### 字段管理

| 操作 | 说明 |
|------|------|
| `bitable:table:field:add` | 新增字段 |
| `bitable:table:field:save` | 保存字段 |
| `bitable:table:field:list` | 列出字段 |
| `bitable:table:field:delete` | 删除字段 |
| `bitable:table:field:batchSave` | 批量保存字段 |

---

## 授权（Auth）

| 操作 | 说明 |
|------|------|
| `auth:getAccessToken` | 获取当前应用AccessToken |

---

## 其他操作

| 操作 | 说明 |
|------|------|
| `other:aggregate:copyDataTableToBitable` | 导出多维表格（从n8n DataTable） |

---

**相关文档**: [SKILL.md](SKILL.md)
