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

Mooncakes 登录账号显示为 `WB-ai-nb`，因此 `moon.mod` 的包名必须是 `WB-ai-nb/docproof-harbor` 才能通过 `moon publish` 的账号校验。这只是 Mooncakes 平台用户名，不是参赛者身份，也不是他人信息。

如果 GitHub Dashboard 仍显示 “Create your first project”，请以直接仓库链接为准：<https://github.com/WB-ai-nb/harborcheck>。GitHub Dashboard 只显示当前登录账号自己的仓库或页面缓存状态。

## 当前本地证据

- 本地包名：`WB-ai-nb/docproof-harbor`
- 目标仓库地址：`https://github.com/WB-ai-nb/harborcheck.git`
- 本地测试结果：`Total tests: 22, passed: 22, failed: 0.`
- GitHub Actions CI：默认分支最新工作流已通过
- Mooncakes 发布结果：`moon publish` 返回 `Server status: 200 OK`
- Mooncakes manifest 状态：`has_package=true`，`build_status=success`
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
- 公开 GitHub 仓库 `https://github.com/WB-ai-nb/harborcheck` 可访问，默认分支 `main` 已同步最终提交。
- GitHub Actions CI 已在默认分支最新提交上运行成功。
- 已使用 Mooncakes 账号 `WB-ai-nb` 发布 `WB-ai-nb/docproof-harbor`，服务端返回 `200 OK`。
- 申报书、README、测试记录、设计说明、Issue 记录、更新日志、发布检查清单和许可证文件已在仓库内保留。

## 线上验证结果

- GitHub 仓库：<https://github.com/WB-ai-nb/harborcheck>
- GitHub Actions：<https://github.com/WB-ai-nb/harborcheck/actions>
- Mooncakes 文档：<https://mooncakes.io/docs/WB-ai-nb/docproof-harbor>
- Mooncakes manifest：<https://mooncakes.io/api/v0/manifest/WB-ai-nb/docproof-harbor>

当前本机已经通过 `moon login` 保存 Mooncakes 凭据；`moon publish` 已完成，manifest 当前为 `has_package=true`、`build_status=success`。
