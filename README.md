# lazycat-adapter/.github

`lazycat-adapter` 组织的门面与总控配置仓库，遵循 **一应用一仓** 架构，集中承载：

- **组织首页看板**：[`profile/README.md`](profile/README.md)（GitHub 自动渲染在 [github.com/lazycat-adapter](https://github.com/lazycat-adapter) 首页）
- **结构化发布快照**：[`releases.json`](releases.json)
- **仓库分类与人工送审策略**：[`org-policy.json`](org-policy.json)
- **组织协作与 AI 规范**：[`AGENTS.md`](AGENTS.md)
- **统一接入入口（Issue 表单）**：[`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE/)
- **新仓标准脚手架模板**：[`templates/adapter-starter/`](templates/adapter-starter/)

## 自动巡检机制

[`.github/workflows/dashboard.yml`](.github/workflows/dashboard.yml) 每日两次（UTC `00:15` / `12:15`，即北京时间 `08:15` / `20:15`）调用 `lazycat-action@v1` 中的 `scripts/org-dashboard.py`：

1. 扫描组织下未归档的 `*-adapter` 仓库与商店公开元数据；
2. 刷新 `profile/README.md` 与 `releases.json`；
3. 自动同步置顶告警 Issue `[Dashboard] 待处理适配异常汇总`（无异常时自动关闭）。

> 若组织内存在私有 `*-adapter` 仓库，请在仓库或组织 Secrets 中配置仅含仓库只读权限的 `ORG_READ_TOKEN`；若全部为公开仓库，默认 `GITHUB_TOKEN` 即可运行。
