# PantryCalc API Notes

## Core Models

- `MeasureKind`: `Mass`, `Volume`, `Count`.
- `MeasureUnit`: `Gram`, `Kilogram`, `Milliliter`, `Liter`, `Teaspoon`, `Tablespoon`, `Cup`, `Piece`, `Slice`, `Pinch`.
- `Quantity`: amount plus unit.
- `Nutrition`: kcal, protein, fat, carbs, fiber and sodium.
- `Ingredient`: name, group, quantity, nutrition, cost, allergens and tags.
- `Recipe`: title, servings, ingredients, steps and notes.
- `PantryItem`: name, quantity, expiry days, opened flag and preferred flag.
- `DietProfile`: avoided allergens, preferred tags, disliked tags and nutrition/cost targets.
- `Substitution`: source ingredient, target ingredient, ratio and reason.
- `ShoppingLine`: needed, available, buy and estimated cost.
- `PantryPlan`: final verdict, totals, substitutions, shopping lines and warnings.
- `RotationLine`: pantry rotation decision for one recipe ingredient.
- `MealPrepOption`: one candidate recipe ranked for zero-waste meal prep.
- `MealPrepPlan`: ranked options plus the best recommendation.

## Quantity And Scaling

- `unit_kind(unit)` returns the measurement category.
- `unit_text(unit)` returns display text such as `g` or `ml`.
- `canonical_amount(quantity)` converts a quantity into the package canonical base.
- `convert_quantity(quantity, unit)` converts within the same measurement kind.
- `same_measure_kind(left, right)` prevents cross-kind arithmetic.
- `add_quantity`, `subtract_quantity`, `quantity_missing` and `has_enough` support inventory math.
- `scale_quantity`, `scale_nutrition`, `scale_ingredient` and `scale_recipe` support target servings.
- `total_nutrition(recipe)` and `total_cost(recipe)` summarize a recipe.

## Planning

- `ingredient_has_allergen(ingredient, profile)` checks one ingredient.
- `allergen_hit_count(recipe, profile)` counts unsafe ingredients.
- `disliked_tag_count(recipe, profile)` counts disliked tags.
- `adapt_recipe(recipe, profile, substitutions)` applies safe substitutions.
- `used_substitutions(recipe, profile, substitutions)` returns substitution records used by the plan.
- `shopping_list(recipe, pantry)` computes required purchases.
- `missing_count(lines)` and `shopping_cost(lines)` summarize shopping lines.
- `plan_recipe(recipe, servings, profile, pantry, substitutions)` returns a full `PantryPlan`.
- `plan_score(plan)` gives a compact readiness score.

## Rotation

- `rotation_plan(recipe, pantry)` selects pantry stock to use first for each ingredient.
- `rotation_score(lines)` summarizes urgency.
- `urgent_rotation_count(lines)` counts urgent opened or expiring lines.
- `expiring_not_in_recipe(recipe, pantry, window_days)` warns about expiring stock absent from the current recipe.
- `rotation_summary(lines)` returns CLI-friendly text.

## Reports And Samples

- `PantryPlan::summary()` returns one-line status.
- `PantryPlan::to_markdown()` renders a complete plan.
- `recipe_card(recipe)` renders a recipe document.
- `shopping_csv(lines)` exports shopping lines.
- `ingredient(...)` is a convenience constructor for examples and tests.
- `example_recipe`, `example_profile`, `example_pantry`, `default_substitutions` and `example_plan` provide runnable fixtures.
- `food_catalog()` returns 40 practical ingredients.
- `extended_food_catalog()` returns 1440 structured ingredients for larger examples and tests.
- `meal_prep_option(...)` evaluates one recipe for expiring-stock use, shopping cost and safety.
- `meal_prep_rankings(...)` evaluates several recipes.
- `zero_waste_meal_prep(...)` returns a recommendation for a small meal-prep window.
- `MealPrepPlan::summary()` and `MealPrepPlan::to_markdown()` export the recommendation.
- `example_zero_waste_meal_prep()` demonstrates the differentiating workflow.

## Semantics

`plan_recipe` returns one of four verdicts:

- `blocked-allergen`: allergen hits remain after substitution.
- `shopping-needed`: no allergen blockers remain, but some ingredients must be bought.
- `ready-with-notes`: no shopping gap, but warnings exist.
- `ready`: no blocker, no shopping gap and no warning.

PantryCalc is deterministic and local. It does not call network services, does not execute shell commands and does not provide medical or nutrition advice.
