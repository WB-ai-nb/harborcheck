# PantryCalc Design

## Goal

PantryCalc models a practical cooking workflow: choose a recipe, scale it to the desired servings, remove avoidable allergens, compare it with pantry stock, decide what to buy and decide which opened or expiring items should be used first.

The core is deliberately pure MoonBit. It does not read files, call GitHub, call Mooncakes, scrape recipes or execute shell commands. External apps can collect user input and pass structured values into the library.

## Boundaries

PantryCalc owns:

- measurement categories and unit conversion;
- recipe scaling;
- allergen detection and safe substitution;
- pantry inventory gap calculation;
- shopping list cost estimation;
- expiry and diet warnings;
- pantry rotation summaries;
- zero-waste meal-prep ranking across candidate recipes;
- Markdown and CSV text export;
- deterministic sample data for tests and examples.

PantryCalc does not own:

- medical diagnosis or nutrition advice;
- live grocery prices;
- barcode scanning;
- online recipe scraping;
- user authentication;
- contest review, CI review or README audit workflows.

## Module Layout

- `model.mbt`: shared data types and small helpers.
- `quantity.mbt`: arithmetic for quantities, servings, nutrition and cost.
- `planner.mbt`: substitutions, shopping lines, warnings, verdicts and scores.
- `rotation.mbt`: expiry-aware pantry rotation.
- `mealprep.mbt`: candidate recipe ranking for low-waste meal prep.
- `report.mbt`: Markdown, CSV and compact CLI summaries.
- `sample.mbt`: practical fixtures and a 40 item food catalog.
- `extended_catalog.mbt`: 1440 structured ingredient records.
- `pantrycalc_test.mbt`: public API behavior tests.
- `pantrycalc_wbtest.mbt`: helper-level tests.

## Data Flow

1. `scale_recipe` adjusts quantities, nutrition and cost to target servings.
2. `used_substitutions` and `adapt_recipe` apply allergen-safe substitutions.
3. `shopping_list` compares adapted ingredients with pantry stock.
4. `plan_recipe` combines shopping, warnings, totals and verdict.
5. `rotation_plan` produces expiry-aware use-first recommendations.
6. `zero_waste_meal_prep` compares candidate recipes using expiring-stock usage, shopping cost, safety and nutrition signals.
7. Report functions export the results for CLI, README examples or apps.

## Design Choices

The package keeps units simple and explicit. Cross-kind conversion returns the original quantity instead of inventing unsafe assumptions such as converting grams to milliliters.

Substitution is deterministic. A substitution only applies when the source ingredient matches and the target does not contain blocked allergens.

Rotation is separate from shopping. A user may have enough stock but still need to use an opened or expiring ingredient first; keeping this as a separate module makes the feature reusable.

Meal-prep ranking is separate from single-recipe planning. This gives PantryCalc a stronger independent boundary: the library can answer not only "what should I buy for this recipe" but also "which recipe should I cook first to reduce pantry waste."
