# PantryCalc 验收自查说明

日期：2026-08-21

## 提交信息

- 项目名称：PantryCalc
- 参赛者：武步
- 联系方式：19733880451 / wubu1234@qq.com
- GitHub 账号：WB-ai-nb
- GitHub 仓库：<https://github.com/WB-ai-nb/harborcheck>
- Mooncakes 包：`WB-ai-nb/pantrycalc`
- 许可证：MIT

## 身份统一

报名、README、申报书、`moon.mod`、GitHub owner 和 Mooncakes owner 均以 `武步 / 19733880451 / wubu1234@qq.com / WB-ai-nb` 为准。

## 非重合边界

PantryCalc 是食谱单位换算、过敏原替代、库存缺口、购物清单和临期库存轮转库。它不做评审反馈解析、不生成初审补正材料、不做新颖性矩阵、不审查 README/CI、不替代验收自查工具。

## 本地验收证据

- MoonBit 项目：根目录存在 `moon.mod` 和 `moon.pkg`。
- 包名：`WB-ai-nb/pantrycalc`。
- 构建检查：`moon check --deny-warn` 通过。
- 测试：`moon test --deny-warn` 为 16 passed, 0 failed。
- 示例：`moon run cmd/main` 和 `moon run examples/basic` 可运行。
- 格式：`moon fmt --check` 作为 CI 步骤配置。
- CI：`.github/workflows/ci.yml` 覆盖 check、build、fmt、test、示例和 CLI smoke test；GitHub Actions 已成功。
- 有效 MoonBit 行数：4221。
- README：已说明用途、功能、安装、示例、验证命令和许可证。
- 申报书：`SUBMISSION.md`。
- 测试记录：`docs/test-record.md`。
- 设计说明：`docs/design.md`。
- 非重合说明：`docs/non-overlap.md`。
- 发布检查清单：`docs/release-checklist.md`。
- 开源许可证：根目录 `LICENSE`，MIT。
- Mooncakes：`WB-ai-nb/pantrycalc@0.1.0` 已发布，manifest 显示 `has_package=true` 且 `build_status=success`。
- GitHub：公开仓库默认分支为 `main`，最新 PantryCalc 代码已推送。

## 验证命令

```bash
moon version --all
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon info
moon run cmd/main
moon run examples/basic
moon package --list
```

## Mooncakes 发布目标

```text
https://mooncakes.io/docs/WB-ai-nb/pantrycalc
https://mooncakes.io/api/v0/manifest/WB-ai-nb/pantrycalc
```

当前已确认 manifest 中 `has_package=true` 且构建状态为 `success`。
