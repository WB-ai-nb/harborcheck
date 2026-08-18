# HarborCheck 最终验收说明

日期：2026-08-17

## 目标提交链接

- GitHub 仓库：<https://github.com/JM-ai-nb/harborcheck>
- Mooncakes 包：<https://mooncakes.io/docs/JM-ai-nb/harborcheck>
- Mooncakes manifest：<https://mooncakes.io/api/v0/manifest/JM-ai-nb/harborcheck>
- 最新 CI：<https://github.com/JM-ai-nb/harborcheck/actions>

## 为什么 GitHub Dashboard 里还没有

GitHub Dashboard 只显示当前登录账号自己的仓库。当前浏览器登录账号是 `JM-ai-nb`，如果 Dashboard 仍显示 “Create your first project”，说明 `JM-ai-nb/harborcheck` 这个公开仓库还没有在该账号下创建，或本地代码还没有推送上去。

本地项目已经统一为 `JM-ai-nb/harborcheck`。下一步需要在 GitHub 网页或 GitHub Desktop 中创建同名公开仓库，然后把当前本地 `main` 分支推送到该仓库。

创建仓库时不要添加 README、LICENSE 或 `.gitignore`，避免和本地已有文件冲突。

## 当前本地证据

- 本地包名：`JM-ai-nb/harborcheck`
- 本地仓库地址配置：`https://github.com/JM-ai-nb/harborcheck.git`
- 本地测试结果：`Total tests: 22, passed: 22, failed: 0.`
- 根目录许可证：`LICENSE`，MIT
- 申报书：`SUBMISSION.md`
- 测试记录：`docs/test-record.md`
- 设计说明：`docs/design.md`
- 选题调研与差异化：`docs/research.md`
- Issue 记录：`docs/issues.md`
- 发布检查清单：`docs/release-checklist.md`

## 本地复核命令

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon info
moon run examples/basic
moon run cmd/main
```

## 验收前必须完成

- 在 `JM-ai-nb` 下创建公开 GitHub 仓库 `harborcheck`。
- 推送当前本地 `main` 分支到 `https://github.com/JM-ai-nb/harborcheck.git`。
- 等 GitHub Actions CI 在 `JM-ai-nb/harborcheck` 下运行成功。
- 执行 `moon login`，然后运行 `moon publish --dry-run` 和 `moon publish`，发布 `JM-ai-nb/harborcheck` 到 mooncakes.io。
- 发布后确认 `https://mooncakes.io/docs/JM-ai-nb/harborcheck` 和 manifest 可以访问。

当前本机未登录 Mooncakes，因此 `moon publish --dry-run` 会提示缺少 `C:\Users\11619\.moon\credentials.json`。这不是代码问题，但在最终验收前必须用参赛者账号登录并完成发布。
