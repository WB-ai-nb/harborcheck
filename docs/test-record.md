# Test Record

Date: 2026-08-21

## Commands

```bash
moon check --deny-warn
moon build
moon test --deny-warn
moon fmt --check
moon run cmd/main
moon run examples/basic
```

## Latest Local Result

- `moon check --deny-warn`: passed.
- `moon test --deny-warn`: 18 passed, 0 failed.
- Effective MoonBit source lines: 4541.

## Covered Behavior

- Quantity conversion preserves measurement kind.
- Recipe scaling updates ingredients, cost and nutrition.
- Diet profile detects allergens before substitution.
- Substitution removes sesame and soy from the example plan.
- Planner creates shopping lines and substitution records.
- Markdown report includes shopping and substitutions.
- Recipe card and CSV exporters are deterministic.
- Base food catalog exposes practical ingredients.
- Extended food catalog exposes 1440 reusable records.
- Blocked allergen remains blocked without substitution.
- Ready pantry can produce zero missing lines.
- Expiry warnings surface in plan markdown.
- Rotation plan prioritizes opened and expiring stock.
- Rotation warnings flag expiring unused pantry items.
- Zero-waste meal prep ranks recipes by expiring stock impact.
- Meal-prep Markdown explains ranked options.
- Whitebox helpers cover name matching, text intersection and money formatting.

## CI Coverage

`.github/workflows/ci.yml` runs MoonBit installation, version display, `moon check --deny-warn`, `moon build`, `moon fmt --check`, `moon test --deny-warn`, `moon run examples/basic` and `moon run cmd/main`.
