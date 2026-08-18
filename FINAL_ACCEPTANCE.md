# HarborCheck 最终验收说明

日期：2026-08-17

## 正式提交链接

- GitHub 仓库：<https://github.com/EJJ-ai-nb/harborcheck>
- Mooncakes 包：<https://mooncakes.io/docs/EJJ-ai-nb/harborcheck>
- Mooncakes manifest：<https://mooncakes.io/api/v0/manifest/EJJ-ai-nb/harborcheck>
- 最新 CI：<https://github.com/EJJ-ai-nb/harborcheck/actions>

## 为什么 GitHub Dashboard 里看不到

GitHub Dashboard 只显示当前登录账号自己的仓库。当前浏览器登录的账号如果是 `JM-ai-nb`，而项目仓库位于 `EJJ-ai-nb/harborcheck`，Dashboard 左侧就会显示 “Create your first project”，看起来像没有仓库。

这不代表仓库不存在。正式提交和验收时应使用上面的直接仓库链接：<https://github.com/EJJ-ai-nb/harborcheck>。

如果希望 Dashboard 里也显示该仓库，需要登录拥有 `EJJ-ai-nb/harborcheck` 的 GitHub 账号，或把当前账号加入该仓库协作者。不要直接新建一个空的 `JM-ai-nb/harborcheck` 替代提交，否则 moon.mod、README、Mooncakes 包名和发布记录都需要重新同步。

## 验收证据

- 仓库公开可访问：`https://github.com/EJJ-ai-nb/harborcheck`
- 远程默认分支：`main`
- Mooncakes 已发布：`EJJ-ai-nb/harborcheck`，版本 `0.1.2`
- Mooncakes 构建状态：`success`
- GitHub Actions CI：最近一次 `main` push 运行成功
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

当前本机未登录 Mooncakes，因此 `moon publish --dry-run` 会提示缺少 `C:\Users\11619\.moon\credentials.json`。这只影响后续发布新版本；当前 `0.1.2` 已经在线发布成功。
