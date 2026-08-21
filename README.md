# PantryCalc

PantryCalc 是一个 MoonBit 原生的食谱与家庭库存规划库。它把食谱份数缩放、单位换算、过敏原替代、库存缺口、购物清单、营养/成本估算和临期库存轮转放在同一个可测试模型里，适合做食谱 App、家庭备餐工具、餐饮小店配料表、教学示例或 MoonBit 生态中的领域库。

## 重要边界

本次申报项目为 PantryCalc，Mooncakes 包名为 `WB-ai-nb/pantrycalc`。它不是评审反馈解析工具，不生成初审补正证明，不做新颖性矩阵，不审查 README/CI，也不替代报名材料审核。

先前被驳回的评审补正方向已经废弃；PantryCalc 完全切换到“食谱/库存/购物规划”赛道，核心数据结构、算法、示例、测试和文档均围绕烹饪库存规划展开。仓库地址当前仍为 `https://github.com/WB-ai-nb/harborcheck`，用于保留比赛期间的提交记录和官方通知链路；正式申报名称、README、Mooncakes 包、API 和示例均以 PantryCalc 为准。

## 功能

- 食谱份数缩放：按目标份数缩放食材数量、营养和成本。
- 单位换算：支持 g/kg、ml/l、tsp/tbsp/cup、piece/slice/pinch，并阻止质量、体积、计数混算。
- 过敏原约束：根据 `DietProfile` 检测 sesame、soy、milk、egg、peanut 等过敏原。
- 替代食材：把芝麻酱替换为 sunflower butter，把酱油替换为 coconut aminos 等，保持口感意图并移除风险过敏原。
- 库存缺口：比较食谱需求和 `PantryItem` 库存，输出需要购买的数量和成本估算。
- 营养/成本汇总：输出 kcal、protein、cost 和可读摘要。
- 临期库存轮转：根据保质期、开封状态和偏好标记，给出优先使用和额外提醒。
- 零浪费周备餐：在多个候选食谱之间按临期库存利用率、购物成本、过敏原安全和蛋白质目标排序，推荐更少浪费的一餐。
- Markdown/CSV 导出：生成食谱卡片、计划报告和购物清单 CSV。
- 扩展食材库：内置 40 条人工样例和 1440 条结构化扩展食材记录，便于测试筛选和示例生成。

## 安装

```bash
moon add WB-ai-nb/pantrycalc
```

Mooncakes 目标包：

```text
WB-ai-nb/pantrycalc
```

## 最小示例

```moonbit
test {
  let plan = @pantrycalc.example_plan()
  inspect(plan.verdict, content="shopping-needed")
  inspect(plan.allergen_hit_count, content="0")
}
```

## 运行示例

```bash
moon run cmd/main
moon run examples/basic
```

`moon run cmd/main` 的输出会包含：

```text
PantryCalc ready
package=WB-ai-nb/pantrycalc
pantrycalc=shopping-needed
rotation-lines=
mealprep=zero-waste-priority
```

## 核心 API

- `Quantity` / `MeasureUnit` / `MeasureKind`：计量单位模型。
- `canonical_amount` / `convert_quantity` / `quantity_missing`：单位换算和缺口计算。
- `Nutrition` / `Ingredient` / `Recipe`：食谱、食材和营养模型。
- `scale_recipe` / `total_cost` / `total_nutrition`：份数缩放和汇总。
- `DietProfile` / `Substitution`：饮食约束和替代规则。
- `adapt_recipe` / `allergen_hit_count`：过敏原规避。
- `shopping_list` / `shopping_cost`：库存缺口和购物清单。
- `plan_recipe` / `PantryPlan::summary` / `PantryPlan::to_markdown`：一站式计划生成和报告。
- `rotation_plan` / `rotation_summary` / `expiring_not_in_recipe`：临期库存轮转。
- `zero_waste_meal_prep` / `meal_prep_rankings` / `MealPrepPlan::summary`：零浪费周备餐推荐。
- `food_catalog` / `extended_food_catalog`：可复用食材数据。
- `recipe_card` / `shopping_csv`：文档和 CSV 输出。

## 本地验证

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon info
moon run cmd/main
moon run examples/basic
moon package --list
```

当前本地验证结果：

- `moon check --deny-warn`：通过
- `moon test --deny-warn`：18 passed, 0 failed
- 有效 MoonBit 代码行数：4541
- MoonBit 为主要实现语言
- CI 配置：`.github/workflows/ci.yml`
- 开源许可证：MIT

## 项目结构

- `model.mbt`：核心数据结构。
- `quantity.mbt`：单位换算、缩放、营养和成本汇总。
- `planner.mbt`：过敏原检测、替代食材、购物清单和计划评分。
- `rotation.mbt`：临期库存轮转和未使用临期库存提醒。
- `mealprep.mbt`：零浪费周备餐排序和推荐。
- `report.mbt`：Markdown、CSV 和摘要导出。
- `sample.mbt`：样例食谱、库存、替代规则和基础食材库。
- `extended_catalog.mbt`：1440 条结构化扩展食材数据。
- `pantrycalc_test.mbt` / `pantrycalc_wbtest.mbt`：黑盒和白盒测试。
- `cmd/main`：CLI smoke 示例。
- `examples/basic`：完整运行示例。
- `docs/`：API、设计、测试、发布和非重合说明。

## 开源与第三方说明

PantryCalc 使用 MIT License。仓库未引入第三方源码文件、图片、音频、字体、私有数据或来源不明素材。食材样例和扩展食材数据为项目内原创的结构化测试数据，仅用于软件示例和算法验证，不构成医学、营养或食品安全建议。
