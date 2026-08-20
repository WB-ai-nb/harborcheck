# ReviewProof

ReviewProof 是一个 MoonBit 原生的初审反馈复核与补正证明工具包。它把“驳回通知、相似 Mooncakes 包、关系说明、新增差异功能、补正证据和复审材料”建模成可测试的数据结构，帮助参赛者把复审材料写清楚、测得动、查得到。

## 初审反馈处理说明

本项目 0.1.x 曾以 HarborCheck 名义提交，官方初审反馈指出其与已有 Mooncakes 项目 `EJJ-ai-nb/harborcheck@0.1.2` 高度重叠，且申报书未说明扩展关系。

0.2.0 起，本项目按反馈完成补正；0.3.0 加入可提交的复审证据档案 dossier；0.3.1 进一步加入非重复边界矩阵：

- 公开承认并记录相关先行项目：`EJJ-ai-nb/harborcheck`，许可证 MIT；
- 不再把通用 README 示例检查、来源证明和发布清单检查作为唯一创新点；
- 新增 `ReviewFeedback`、`PriorWork`、`ExtensionEvidence` 和 `ReviewResponse`；
- 新增复审补正报告生成：`review_feedback_response` / `review_feedback_markdown`；
- 新增复审证据档案生成：`resubmission_dossier` / `resubmission_dossier_markdown`；
- 新增非重复边界矩阵：`BoundaryMatrix` / `boundary_matrix_markdown`，明确区分先行项目重叠、辅助兼容能力和 ReviewProof 新贡献；
- 新增测试覆盖“缺少关系说明会失败”和“补齐差异证据后可复审”两条核心路径；
- 有效 MoonBit 代码规模已达到 5,000+ 行，当前本地统计为 5,024 行；
- 申报书、研究说明和复审说明已明确写出与相似项目的关系和差异。

仓库路径仍保留为 `WB-ai-nb/harborcheck`，只是为了保留比赛期间的提交记录、CI 记录和历史链接；本次申报项目名称、Mooncakes 包名、README、API 和申报书均以 ReviewProof 为准。

## 解决什么问题

黑客松项目被驳回时，常见问题不是代码完全不能跑，而是材料没有解释清楚：项目是否与已有包重复、参考了谁、许可证是否合规、新增工作到底在哪里、复审时应该提交哪些证据。ReviewProof 的边界就是把这些复审证据变成 MoonBit 可检查、可导出的报告。

## 安装方式

```bash
moon add WB-ai-nb/reviewproof-kit
```

Mooncakes 包名：`WB-ai-nb/reviewproof-kit`

## 最小使用示例

```moonbit
test {
  let feedback = @reviewproof.example_review_feedback()
  let response = @reviewproof.review_feedback_response(feedback)
  inspect(response.verdict, content="resubmit-ready")
}
```

完整示例位于 `examples/basic`：

```bash
moon run examples/basic
```

CLI smoke 入口位于 `cmd/main`：

```bash
moon run cmd/main
```

正常输出包含：

```text
review-proof=resubmit-ready
dossier=dossier-ready
boundary=distinct
```

## 核心 API

- `PriorWork(...)`：记录相似或先行 Mooncakes 项目、版本、仓库、许可证、重叠范围和关系说明；
- `ExtensionEvidence(...)`：记录本项目新增功能、实现文件、证明材料、用户价值和完成状态；
- `ReviewFeedback(...)`：汇总驳回通知、申报包、仓库、先行项目、关系说明和补正截止时间；
- `review_feedback_response(feedback)`：生成复审状态、得分、重叠风险和检查项；
- `review_feedback_markdown(feedback)`：导出复审补正说明，可粘贴到申报材料；
- `example_review_feedback()`：内置本项目针对 `EJJ-ai-nb/harborcheck` 初审反馈的补正样例；
- `DossierProfile(...)`：记录申报人、联系方式、包名、仓库、反馈摘要、证据、时间线和风险；
- `resubmission_dossier(profile)`：检查复审证据是否足以支撑再次提交；
- `resubmission_dossier_markdown(profile)`：导出可提交的复审证据档案；
- `dossier_summary_line(report)`：输出 CLI/CI 友好的简短状态行；
- `BoundaryMatrix(...)`：把“先行项目重叠、辅助兼容、新增贡献、明确不做”拆成可检查记录；
- `boundary_matrix_report(matrix)`：检查项目是否具备足够清晰的非重复边界；
- `boundary_matrix_markdown(matrix)`：导出非重复边界证明，减少再次被误判为同范围项目的风险；
- `doc_proof(...)`、`acceptance_identity_report(...)`、`audit(...)`：保留为辅助证据能力，用于证明 README 示例、来源、身份和基础验收材料。

## 支持范围

- 初审或复审反馈文本建模；
- 相似 Mooncakes 包和许可证关系记录；
- 项目差异化功能证据矩阵；
- 复审补正 Markdown 报告生成；
- 复审证据档案、时间线和风险关闭情况生成；
- 非重复边界矩阵和仓库名保留说明；
- 申报身份、仓库、Mooncakes 包名一致性检查；
- README 示例和来源证明作为辅助证据；
- CI、测试、示例、发布状态作为辅助验收清单。

## 暂不支持范围

- 不自动联网搜索所有 Mooncakes 包；
- 不替代人工判断项目是否重复；
- 不自动修改报名问卷；
- 不执行任意 README 命令；
- 不把已有项目的通用功能包装成新项目创新点。

## 本地验证

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon run examples/basic
moon run cmd/main
moon package --list
```

## 开源许可证和第三方说明

ReviewProof 使用 MIT License。仓库未引入第三方源码文件、图片、音频、字体或私有素材。`EJJ-ai-nb/harborcheck` 被记录为评审反馈指出的相关先行项目和对比对象；本项目不把与其重叠的通用检查能力作为新增创新点，0.3.1 的新增边界是复审反馈复核、关系披露、差异证据矩阵、补正报告生成、复审证据档案生成和非重复边界证明。

## Mooncakes 发布

```text
https://mooncakes.io/docs/WB-ai-nb/reviewproof-kit
https://mooncakes.io/api/v0/manifest/WB-ai-nb/reviewproof-kit
```

## 维护资料

- `SUBMISSION.md`：补正后的项目申报书；
- `docs/review-response.md`：可用于回复初审驳回的复审补正说明；
- `docs/API.md`：API 说明；
- `docs/design.md`：设计说明；
- `docs/research.md`：查重和差异化说明；
- `docs/issues.md`：Issue 记录；
- `docs/test-record.md`：测试记录；
- `docs/release-checklist.md`：发布检查清单；
- `CHANGELOG.md`：版本发布记录；
- `FINAL_ACCEPTANCE.md`：最终验收链接和证据。
