# HarborCheck 最终验收说明

日期：2026-08-19

## 目标提交链接

- GitHub 仓库：<https://github.com/WB-ai-nb/harborcheck>
- Mooncakes 包：<https://mooncakes.io/docs/WB-ai-nb/docproof-harbor>
- Mooncakes manifest：<https://mooncakes.io/api/v0/manifest/WB-ai-nb/docproof-harbor>
- 最新 CI：<https://github.com/WB-ai-nb/harborcheck/actions>

## 账号与链接说明

参赛者身份信息统一为：武步，19733880451，wubu1234@qq.com。

GitHub 仓库归属 `WB-ai-nb`，公开仓库地址是 `https://github.com/WB-ai-nb/harborcheck`。

Mooncakes 已使用 `WB-ai-nb` 身份发布，`moon.mod` 的包名保持为 `WB-ai-nb/docproof-harbor`。

如果 GitHub Dashboard 仍显示 “Create your first project”，请以直接仓库链接为准：<https://github.com/WB-ai-nb/harborcheck>。GitHub Dashboard 只显示当前登录账号自己的仓库或页面缓存状态。

## 当前本地证据

- 本地包名：`WB-ai-nb/docproof-harbor`
- 目标仓库地址：`https://github.com/WB-ai-nb/harborcheck.git`
- 本地测试结果：`Total tests: 24, passed: 24, failed: 0.`
- 身份一致性示例：`identity-proof=consistent`
- GitHub Actions CI：远程 `main` 分支最近一次 CI 已完成且结果为 `success`
- Mooncakes 发布状态：已发布成功，manifest 返回 `WB-ai-nb/docproof-harbor`，版本 `0.1.2`
- Mooncakes 构建状态：`has_package=true`，`build_status=success`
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

## 当前已完成

- MoonBit 作为主要实现语言，根目录为有效 MoonBit 项目。
- `moon check --deny-warn`、`moon build`、`moon test --deny-warn`、`moon fmt --check`、`moon info` 均已通过。
- `moon run examples/basic` 和 `moon run cmd/main` 均可运行。
- 当前 `main` 分支提交作者和提交者均为 `WB-ai-nb <wubu1234@qq.com>`。
- 项目新增身份一致性证明能力，用于检查申报书、GitHub 仓库、git config、`moon.mod` 和 Mooncakes 包名是否一致。
- 申报书、README、测试记录、设计说明、Issue 记录、更新日志、发布检查清单和许可证文件已在仓库内保留。

## 线上验证链接

- GitHub 仓库：<https://github.com/WB-ai-nb/harborcheck>
- GitHub Actions：<https://github.com/WB-ai-nb/harborcheck/actions>
- Mooncakes 文档：<https://mooncakes.io/docs/WB-ai-nb/docproof-harbor>
- Mooncakes manifest：<https://mooncakes.io/api/v0/manifest/WB-ai-nb/docproof-harbor>

GitHub 侧已经满足公开仓库、默认分支、提交记录和 CI 要求。Mooncakes 侧已经完成 `moon publish --dry-run`、`moon publish` 和 manifest 成功验证。
