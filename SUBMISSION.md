# PantryCalc 项目申报书

## 基本信息

- 项目名称：PantryCalc：MoonBit 食谱单位换算、过敏原替代与库存购物规划库
- 参赛者：武步
- 联系方式：19733880451 / wubu1234@qq.com
- GitHub 账号：WB-ai-nb
- GitHub 仓库链接：https://github.com/WB-ai-nb/harborcheck
- Mooncakes 包名：WB-ai-nb/pantrycalc
- 项目方向：MoonBit 领域库 / 食谱计算 / 库存规划 / 购物清单
- 是否为移植项目：否，原创 MoonBit 项目
- 开源许可证：MIT

## 项目简介

PantryCalc 面向家庭备餐、食谱 App、小型餐饮配料表和 MoonBit 教学示例，提供一套可复用的食谱库存规划核心。用户输入食谱、目标份数、饮食约束、替代食材和现有库存后，库会输出过敏原规避后的食谱、需要购买的食材、成本与营养汇总、临期库存优先使用建议，以及 Markdown/CSV 格式的结果。

## 立意与非重合说明

本项目完全放弃先前被驳回的评审补正工具方向，不再实现评审反馈解析、初审补正证明、新颖性矩阵、README/CI 审核或项目验收审查。PantryCalc 的核心问题域是“做饭前如何把食谱、过敏原、库存、临期和购物清单一次算清楚”，与已知的评审材料工具、CI 审计工具、路由/事务/证明类项目均不是同一功能边界。

仓库地址仍保留 `WB-ai-nb/harborcheck`，原因是保留比赛期间连续提交记录和官方通知链路；正式申报名称、Mooncakes 包名、README、示例、测试和源码已经统一为 PantryCalc / `WB-ai-nb/pantrycalc`。

## 主要功能

- 份数缩放：把 2 人份食谱缩放到任意目标份数，自动缩放食材、成本和营养。
- 单位换算：支持质量、体积、计数三类单位，并避免跨类型误算。
- 过敏原约束：检测用户需要避开的 sesame、soy、milk、egg、peanut 等风险。
- 替代食材：根据替代规则生成无过敏原版本，例如 sunflower butter 和 coconut aminos。
- 库存缺口：对比食谱需求和现有库存，生成实际购买数量。
- 成本/营养汇总：输出总成本、总热量和蛋白质。
- 临期轮转：优先提示已开封、临期或过期库存，并提示不在本次食谱中的临期食材。
- 零浪费备餐排序：在多个候选食谱中优先选择能消耗临期库存、过敏原安全、购物成本可控且蛋白质更充足的方案。
- 报告导出：输出计划 Markdown、食谱卡片和购物清单 CSV。
- 食材数据：提供基础 40 条样例食材和 1440 条扩展结构化食材记录。

## 技术方案

项目使用 MoonBit 作为主要实现语言，运行时不依赖外部服务。核心由纯函数组成：`Recipe`、`Ingredient`、`DietProfile`、`PantryItem`、`Substitution` 和 `PantryPlan` 描述输入与输出；`quantity.mbt` 负责单位换算和份数缩放；`planner.mbt` 负责过敏原替代、购物清单和计划评分；`rotation.mbt` 负责临期库存轮转；`report.mbt` 负责 Markdown/CSV 导出。

这种设计便于测试、CI、Mooncakes 发布和后续嵌入图形界面或命令行工具。

## 可运行示例与测试

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon run cmd/main
moon run examples/basic
moon package --list
```

当前本地证据：`moon test --deny-warn` 为 18 passed, 0 failed；有效 MoonBit 代码行数为 4541；`cmd/main` 和 `examples/basic` 均可运行。

## 开源合规

本项目采用 MIT License。项目内未使用第三方源码、私有代码、商业素材、图片、音频、字体或外部数据集。扩展食材库为项目原创结构化测试数据，主要用于覆盖算法路径和示例输出。

## 后续维护价值

后续可以继续扩展单位体系、食材别名、更多饮食约束、周菜单规划、预算优化、库存批次管理、JSON 导出和前端示例。项目边界清晰，适合作为 MoonBit 生态里的实际领域库长期维护。
