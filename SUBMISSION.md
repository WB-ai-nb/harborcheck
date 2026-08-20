# ReviewProof 项目申报书

## 基本信息

- 项目名称：ReviewProof：MoonBit 初审反馈复核与补正证明工具包
- 参赛者：武步
- 联系方式：19733880451 / wubu1234@qq.com
- GitHub 仓库链接：https://github.com/WB-ai-nb/harborcheck
- Mooncakes 包名：WB-ai-nb/reviewproof-kit
- 项目方向：MoonBit 原生复审材料生成 / 查重反馈说明 / 开源关系证明
- 是否为移植项目：否；本项目为原创 MoonBit 工具包，但明确记录相关先行项目和重叠范围
- 开源许可证：MIT

## 初审反馈与补正说明

本项目 0.1.x 曾以 HarborCheck 名义提交，官方初审反馈指出其与已有 Mooncakes 项目 `EJJ-ai-nb/harborcheck@0.1.2` 高度重叠，且申报书未说明扩展关系。

因此 0.2.0 起，本项目不再以“通用 README 示例验证与开源来源证明工具”作为唯一申报重点，而是调整为“初审反馈复核与补正证明工具包”。`EJJ-ai-nb/harborcheck` 被明确列为相关先行项目和对比对象，重叠的基础检查能力仅作为辅助输入和兼容能力，不作为本次新增创新点。

仓库路径仍保留为 `https://github.com/WB-ai-nb/harborcheck`，原因是保留比赛期间连续提交记录、CI 记录和历史链接，避免重新建仓导致开发过程不可追踪。正式申报名称、Mooncakes 包名、README、API 和说明文档均以 ReviewProof / `WB-ai-nb/reviewproof-kit` 为准。

## 项目简介

ReviewProof 面向 MoonBit 黑客松参赛者和开源包维护者，解决项目被指出“与已有包重叠、关系说明不足、补正材料不清楚”时的复审准备问题。它用 MoonBit 数据模型记录驳回通知、相似项目、许可证、重叠范围、新增功能、证明文件、复审截止时间、证据档案、补正时间线和风险关闭情况，并输出可提交的 Markdown 补正说明。

## 本次新增内容

- `PriorWork`：记录相似 Mooncakes 包、版本、仓库、许可证、重叠范围和关系；
- `ExtensionEvidence`：记录新增功能、实现文件、证明材料、价值和完成状态；
- `ReviewFeedback`：建模初审反馈、申报包、仓库、相关先行项目和复审截止时间；
- `ReviewResponse`：生成复审状态、得分、重叠风险、检查项和补正动作；
- `review_feedback_response` / `review_feedback_markdown`：生成可复查、可粘贴的复审补正报告；
- `DossierProfile` / `DossierEvidence` / `DossierRisk`：记录申报身份、证据矩阵、时间线和风险关闭情况；
- `resubmission_dossier` / `resubmission_dossier_markdown`：生成可提交的复审证据档案；
- `BoundaryMatrix` / `BoundaryReport`：把先行项目重叠、辅助兼容能力、ReviewProof 新贡献和明确不做的能力分开记录；
- `boundary_matrix_markdown`：导出非重复边界证明，说明仓库名保留原因和本项目独立边界；
- `example_review_feedback`：内置针对本次 `EJJ-ai-nb/harborcheck` 重叠反馈的补正样例；
- 新增测试覆盖“缺少先行项目说明会失败”“补齐差异证据后可复审”“缺少 dossier 证据会失败”和“高风险未关闭会失败”；
- 有效 MoonBit 代码规模：当前本地统计 5,024 行，达到黑客松 4k+ 参考规模；
- 新增 `docs/review-response.md`，直接说明与相似项目关系及本次独立贡献。

## 与 EJJ-ai-nb/harborcheck 的关系

相关先行项目：`EJJ-ai-nb/harborcheck`  
Mooncakes 版本：官方反馈提到 `0.1.2`，当前线上可查到后续版本  
许可证：MIT  
关系说明：本项目承认旧 HarborCheck 范围与该项目存在高度重叠。补正后的 ReviewProof 不再重复申报通用项目清单审计能力，而是新增“评审反馈结构化、重叠项目披露、扩展证据矩阵、复审补正报告生成、复审证据档案生成、非重复边界证明”的 MoonBit 实现。

## 技术路线

项目以 MoonBit 为主要实现语言，运行时仅依赖 MoonBit 标准核心库。核心逻辑是纯函数：外部工具或人工把评审反馈、Mooncakes 包信息和项目证据整理为 `ReviewFeedback`，ReviewProof 输出 `ReviewResponse` 和 Markdown 复审说明。这样既能在测试中复现，也能嵌入 CI、报名材料生成器或教学示例中。

## 可运行示例与测试

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon run examples/basic
moon run cmd/main
moon package --list
```

`moon run cmd/main` 应输出 `review-proof=resubmit-ready`、`dossier=dossier-ready` 和 `boundary=distinct`。当前测试覆盖基础验收清单、README 示例证明、来源证明、身份一致性、复审反馈补正模型、复审证据档案模型和非重复边界矩阵。

## 开源与合规说明

本仓库使用 MIT License，不包含私有代码、闭源代码、商业代码、外部图片、音频、字体或来源不明素材。`EJJ-ai-nb/harborcheck` 作为相关先行项目记录在 README、申报书和 `docs/review-response.md` 中；本项目不把与其重叠的通用能力作为新增贡献。

## 后续维护价值

后续可以扩展更多初审反馈类型、Mooncakes 包对比字段、复审材料模板、机器可读 JSON 导出和 CI 报告输出。项目边界清晰，能服务 MoonBit 黑客松参赛项目的复审补正、开源关系披露和长期维护证据管理。
