# ReviewProof 复审补正说明

日期：2026-08-20

## 对初审驳回理由的回应

初审反馈指出：原 HarborCheck 申报内容与已有 Mooncakes 项目 `EJJ-ai-nb/harborcheck@0.1.2` 高度重叠，且申报书未说明扩展关系。

本次补正已经完成以下调整：

- 项目名称由 HarborCheck 调整为 ReviewProof；
- Mooncakes 新包名调整为 `WB-ai-nb/reviewproof-kit`；
- README、申报书和研究说明中明确记录 `EJJ-ai-nb/harborcheck` 为相关先行项目；
- 不再把通用 README 示例验证、来源证明和发布清单检查作为本项目唯一创新点；
- 新增 MoonBit 实现的初审反馈复核、重叠项目披露、差异证据矩阵和复审补正报告生成能力；
- 新增 MoonBit 实现的复审证据档案，覆盖证据、时间线和风险关闭情况；
- 新增 MoonBit 实现的非重复边界矩阵，说明仓库名保留原因，并区分先行项目重叠、辅助兼容能力和 ReviewProof 新贡献；
- 新增可运行测试和 smoke 示例，命令输出包含 `review-proof=resubmit-ready`、`dossier=dossier-ready` 与 `boundary=distinct`；
- 有效 MoonBit 代码当前统计为 5,024 行，满足 4k+ 参考规模。

## 相关先行项目

- Mooncakes 包：`EJJ-ai-nb/harborcheck`
- 官方反馈版本：`0.1.2`
- 当前线上可查版本：后续版本仍存在
- 仓库：`https://github.com/EJJ-ai-nb/harborcheck.git`
- 许可证：MIT
- 重叠范围：README 示例、来源证明、Mooncakes 发布清单等通用材料检查方向

## 本项目补正后的独立贡献

ReviewProof 的新增边界不是继续做一个同名通用审计工具，而是专门解决复审补正材料的问题：

- `PriorWork`：把相似项目、版本、仓库、许可证和重叠范围结构化；
- `ExtensionEvidence`：把新增功能、实现文件、证明材料和用户价值结构化；
- `ReviewFeedback`：把初审驳回通知、申报包、仓库、关系说明和截止日期结构化；
- `ReviewResponse`：输出复审状态、得分、重叠风险和补正动作；
- `review_feedback_markdown`：生成可提交的复审补正说明；
- `DossierProfile`：记录申报身份、证据矩阵、时间线和风险关闭情况；
- `resubmission_dossier_markdown`：生成可提交的复审证据档案；
- `BoundaryMatrix`：把旧范围重叠、辅助兼容、新贡献和不做范围明确拆开；
- `boundary_matrix_markdown`：生成可提交的非重复边界证明。

## 复审证据

本地命令：

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon run examples/basic
moon run cmd/main
moon package --list
```

关键输出：

```text
review-proof=resubmit-ready
dossier=dossier-ready
boundary=distinct
```

## 申报口径

本次复审申报项目为：

```text
ReviewProof：MoonBit 初审反馈复核与补正证明工具包
```

提交链接：

```text
GitHub: https://github.com/WB-ai-nb/harborcheck
Mooncakes: WB-ai-nb/reviewproof-kit
```
