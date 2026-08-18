# HarborCheck 最终验收说明

日期：2026-08-18

## 目标提交链接

- GitHub 仓库：<https://github.com/JM-ai-nb/harborcheck>
- Mooncakes 包：<https://mooncakes.io/docs/NBB2006/docproof-harbor>
- Mooncakes manifest：<https://mooncakes.io/api/v0/manifest/NBB2006/docproof-harbor>
- 最新 CI：<https://github.com/JM-ai-nb/harborcheck/actions>

## 账号与链接说明

参赛者身份信息统一为：周丽，15256912424，2269318371@qq.com。

GitHub 仓库归属 `JM-ai-nb`，公开仓库地址是 `https://github.com/JM-ai-nb/harborcheck`。

Mooncakes 登录账号显示为 `NBB2006`，因此 `moon.mod` 的包名必须是 `NBB2006/docproof-harbor` 才能通过 `moon publish` 的账号校验。这只是 Mooncakes 平台用户名，不是参赛者身份，也不是他人信息。

如果 GitHub Dashboard 仍显示 “Create your first project”，请以直接仓库链接为准：<https://github.com/JM-ai-nb/harborcheck>。GitHub Dashboard 只显示当前登录账号自己的仓库或页面缓存状态。

## 当前本地证据

- 本地包名：`NBB2006/docproof-harbor`
- 目标仓库地址：`https://github.com/JM-ai-nb/harborcheck.git`
- 本地测试结果：`Total tests: 22, passed: 22, failed: 0.`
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
- 已使用 Mooncakes 账号 `NBB2006` 发布 `NBB2006/docproof-harbor`，服务端返回 `200 OK`。
- 申报书、README、测试记录、设计说明、Issue 记录、更新日志、发布检查清单和许可证文件已在仓库内保留。

## 验收前仍需确认

- 确认公开 GitHub 仓库 `https://github.com/JM-ai-nb/harborcheck` 可以访问。
- 推送当前本地 `main` 分支的最终提交到 `https://github.com/JM-ai-nb/harborcheck.git`。
- 等 GitHub Actions CI 在 `JM-ai-nb/harborcheck` 下针对最终提交运行成功。
- 发布后确认 `https://mooncakes.io/docs/NBB2006/docproof-harbor` 和 manifest 可以访问，且 manifest 保持 `has_package=true`、`build_status=success`。

当前本机已经通过 `moon login` 保存 Mooncakes 凭据；`moon publish` 已完成，后续以 manifest 和 docs 页面实际访问结果为准。
