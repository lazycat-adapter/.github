# lazycat-adapter 组织协作规范（AGENTS.md）

本规范适用于 `lazycat-adapter` 组织下的所有仓库与 AI Agent 协作流程。

## 1. 仓库分类

- **公用仓库**：`lazycat-action`（统一打包、校验、发布与看板引擎，所有 `*-adapter` 仓统一复用 `@v1`）。
- **测试仓库**：`cloner-builder`（仅用于构建与链路测试，不作为正式应用适配仓统计）。
- **应用适配仓库（`*-adapter`）**：坚持**一应用一仓**，相互隔离，不混入 Monorepo。
- **不开启自动提交的仓库**（详见 [org-policy.json](org-policy.json)）：
  - `xiaohongshu-mcp-adapter`：内部业务约定，不开启自动提交
  - `zhinianboke-adapter`：内部业务约定，不开启自动提交
  - `vue-torrent-adapter`：由其他同事维护，已关闭自动提交

> 严禁在未获明确确认的情况下，为上述仓库开启 `stores.official.enabled: true` 或添加定时自动送审 `schedule`。

### 仓库命名规范

所有新建 `*-adapter` 仓库必须使用**全小写 + 连字符（kebab-case）**并以 `-adapter` 结尾，严格匹配正则：

```text
^[a-z0-9]+(?:-[a-z0-9]+)*-adapter$
```

- 禁止大写字母、下划线 `_`、连续连字符 `--` 或多余空格。
- 驼峰或多词应用名按单词边界拆分转小写加连字符：
  - `VueTorrent` → `vue-torrent-adapter`
  - `Home Assistant` → `home-assistant-adapter`
  - `BiliNote` → `bilinote-adapter`（既有仓库维持不变，新开仓统一严格遵循）
- 组织巡检脚本 `org-dashboard.py` 会自动检查所有 `*-adapter` 仓库名，违规会标记 `invalid-repo-name` 并进入异常告警。

## 2. Git 协作规范

- **推送前必须先拉取远程同名分支**：在任何 `*-adapter` 仓库执行 `git push` 前，必须先运行 `git fetch origin && git pull --rebase origin <branch>`，避免覆盖 CI 自动提交的 `.lazycat-action.lock.yml`、`package.yml` 或审核回执。
- **禁止直接改写锁文件伪造成功状态**：`.lazycat-action.lock.yml` 由 `lazycat-action` 维护。

## 3. 商店发布与认证规范

- **优先使用 SDK 通道**：所有自动化发布统一使用组织级 `LZC_API_TOKEN`（PAT），底层走 `lzc-appstore` `/sdk/v3/developer/*` 接口。
- **包名查重与防抢占**：
  - 启用 `create_if_missing: true` 前，先核对懒猫商店是否已有同名包（含未发布/审核中记录）。
  - 若遇 `403` / `40900`（包名已被他人占用），禁止强行加入协作者，应更换新包名（如 `peter.lazycat.app.<name>`）。
- **尊重人工送审策略**：保留测试与 LPK 打包产出即可，不要擅自向应用商店服务端提交审核。

## 4. 容器与打包规范

- **非 root 权限配对**：当 `lzc-manifest.yml` 指定了 `user: 'uid:gid'` 时，必须在 `setup_script` 中对挂载到 `/lzcapp/var/*` 的可写目录执行 `chown -R uid:gid <target>`，避免首次安装启动报 `Permission denied`。
- **工作流对齐标准**：常规自动跟进仓统一使用 `lazycat-adapter/lazycat-action/.github/workflows/lazycat.yml@v1`，并包含 `concurrency`、错峰双 cron、`dry-run`、`retry-rejected`、`force-rebuild`（标准模板见 [templates/adapter-starter](templates/adapter-starter/)）。
- **质量防线**：
  - 默认开启 `stores.official.retry`（仅重试 `5xx` / `429` / 网络错误，显式 `enabled: false` 可关闭）。
  - 默认开启 `build.compat_check: warn`（核心标杆仓推荐 `strict`），对比上一 `v*` tag 检查 `package`、`subdomain`、`multi_instance`、`binds`、`deploy_params`、`user`/`run_as`。
  - 推荐为关键应用配置 `build.smoke`（`scripts/smoke.sh`）验证启动与健康检查。
