# Changelog

## 0.1.1 - 2026-08-21

- Added zero-waste meal-prep ranking across multiple candidate recipes.
- Added `MealPrepOption`, `MealPrepPlan`, `meal_prep_option`, `meal_prep_rankings`, `best_meal_prep_option` and `zero_waste_meal_prep`.
- Added Markdown and CLI summaries for `mealprep=zero-waste-priority`.
- Added `pantry_rice_bowl` as a comparison recipe for ranking tests and examples.
- Added tests proving the planner prefers recipes that consume urgent pantry stock.
- Increased effective MoonBit source lines to 4541.

## 0.1.0 - 2026-08-21

- Rebuilt the submission as PantryCalc, a MoonBit recipe, pantry and shopping planner library.
- Added measurement models for mass, volume and count units.
- Added quantity conversion, recipe scaling, nutrition totals and cost totals.
- Added allergen-aware diet profiles and deterministic ingredient substitutions.
- Added pantry shopping-list generation with missing quantity and estimated cost.
- Added plan verdicts, scoring, Markdown reports, recipe cards and CSV export.
- Added pantry rotation planning for opened, expiring and unavailable ingredients.
- Added base food catalog and 1440-entry structured extended food catalog.
- Added runnable `cmd/main` and `examples/basic` smoke examples.
- Added 16 blackbox/whitebox tests for conversion, scaling, allergens, shopping, reports, catalog and rotation.
- Updated README, submission proposal, API notes, design notes, test record, release checklist and non-overlap explanation.
- Unified applicant identity as `武步 / 19733880451 / wubu1234@qq.com / WB-ai-nb`.
- Verified 4221 effective MoonBit source lines locally.
