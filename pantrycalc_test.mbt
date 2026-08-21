///|
test "quantity conversion keeps measure kind" {
  @test.assert_eq(
    @pantrycalc.canonical_amount(
      @pantrycalc.Quantity(amount=1, unit=@pantrycalc.Kilogram),
    ),
    1000,
  )
  @test.assert_eq(
    @pantrycalc.convert_quantity(
      @pantrycalc.Quantity(amount=1000, unit=@pantrycalc.Gram),
      @pantrycalc.Kilogram,
    ).amount,
    1,
  )
  @test.assert_eq(
    @pantrycalc.convert_quantity(
      @pantrycalc.Quantity(amount=1, unit=@pantrycalc.Liter),
      @pantrycalc.Milliliter,
    ).amount,
    1000,
  )
  @test.assert_eq(
    @pantrycalc.same_measure_kind(
      @pantrycalc.Quantity(amount=1, unit=@pantrycalc.Gram),
      @pantrycalc.Quantity(amount=1, unit=@pantrycalc.Liter),
    ),
    false,
  )
}

///|
test "recipe scaling updates ingredients cost and nutrition" {
  let recipe = @pantrycalc.example_recipe()
  let scaled = @pantrycalc.scale_recipe(recipe, 4)
  @test.assert_eq(scaled.servings, 4)
  @test.assert_eq(scaled.ingredients[0].quantity.amount, 600)
  @test.assert_eq(
    @pantrycalc.total_cost(scaled) > @pantrycalc.total_cost(recipe),
    true,
  )
  @test.assert_eq(
    @pantrycalc.total_nutrition(scaled).protein_g >
    @pantrycalc.total_nutrition(recipe).protein_g,
    true,
  )
}

///|
test "diet profile detects allergens before substitution" {
  let recipe = @pantrycalc.scale_recipe(@pantrycalc.example_recipe(), 4)
  let profile = @pantrycalc.example_profile()
  @test.assert_eq(@pantrycalc.allergen_hit_count(recipe, profile), 2)
  let adapted = @pantrycalc.adapt_recipe(
    recipe,
    profile,
    @pantrycalc.default_substitutions(),
  )
  @test.assert_eq(@pantrycalc.allergen_hit_count(adapted, profile), 0)
}

///|
test "planning creates shopping lines and substitutions" {
  let plan = @pantrycalc.example_plan()
  @test.assert_eq(plan.verdict, "shopping-needed")
  @test.assert_eq(plan.allergen_hit_count, 0)
  @test.assert_eq(plan.substitution_count, 2)
  @test.assert_eq(plan.missing_count >= 2, true)
  @test.assert_eq(plan.total_protein_g >= 80, true)
  @test.assert_eq(plan.summary().contains("pantrycalc=shopping-needed"), true)
}

///|
test "plan markdown explains shopping and substitutions" {
  let markdown = @pantrycalc.example_plan().to_markdown()
  @test.assert_eq(markdown.contains("# PantryCalc Plan"), true)
  @test.assert_eq(markdown.contains("sesame paste -> sunflower butter"), true)
  @test.assert_eq(markdown.contains("soy sauce -> coconut aminos"), true)
  @test.assert_eq(markdown.contains("buy"), true)
}

///|
test "recipe card and csv exporters are deterministic" {
  let recipe = @pantrycalc.example_recipe()
  let card = @pantrycalc.recipe_card(recipe)
  @test.assert_eq(card.contains("Sesame Chicken Lunch Bowl"), true)
  @test.assert_eq(card.contains("## Ingredients"), true)
  let csv = @pantrycalc.shopping_csv(
    @pantrycalc.shopping_list(
      @pantrycalc.scale_recipe(recipe, 4),
      @pantrycalc.example_pantry(),
    ),
  )
  @test.assert_eq(csv.has_prefix("name,needed,available,buy,cost"), true)
  @test.assert_eq(csv.contains("chicken breast"), true)
}

///|
test "food catalog contains practical reusable ingredients" {
  let catalog = @pantrycalc.food_catalog()
  @test.assert_eq(catalog.length() >= 40, true)
  @test.assert_eq(catalog[0].name, "oats")
  @test.assert_eq(catalog[catalog.length() - 1].name, "salt")
}

///|
test "extended food catalog exposes reusable generated pantry data" {
  let catalog = @pantrycalc.extended_food_catalog()
  @test.assert_eq(catalog.length(), 1440)
  @test.assert_eq(catalog[0].name, "whole grain 0001")
  @test.assert_eq(catalog[11].group, "seasoning")
  @test.assert_eq(catalog[1439].quantity.amount > 0, true)
}

///|
test "blocked allergen remains blocked without substitution" {
  let plan = @pantrycalc.plan_recipe(
    @pantrycalc.example_recipe(),
    2,
    @pantrycalc.example_profile(),
    @pantrycalc.example_pantry(),
    [],
  )
  @test.assert_eq(plan.verdict, "blocked-allergen")
  @test.assert_eq(plan.allergen_hit_count, 2)
}

///|
test "ready pantry has zero missing lines" {
  let recipe = @pantrycalc.Recipe(title="Simple Carrot Rice", servings=1, ingredients=[
    @pantrycalc.ingredient(
      "rice",
      "grain",
      100,
      @pantrycalc.Gram,
      360,
      7,
      1,
      79,
      120,
    ),
    @pantrycalc.ingredient(
      "carrot",
      "vegetable",
      50,
      @pantrycalc.Gram,
      21,
      1,
      0,
      5,
      50,
    ),
  ])
  let pantry = [
    @pantrycalc.PantryItem(
      name="rice",
      quantity=@pantrycalc.Quantity(amount=200, unit=@pantrycalc.Gram),
    ),
    @pantrycalc.PantryItem(
      name="carrot",
      quantity=@pantrycalc.Quantity(amount=70, unit=@pantrycalc.Gram),
    ),
  ]
  let plan = @pantrycalc.plan_recipe(
    recipe,
    1,
    @pantrycalc.DietProfile(),
    pantry,
    [],
  )
  @test.assert_eq(plan.missing_count, 0)
  @test.assert_eq(
    plan.verdict == "ready" || plan.verdict == "ready-with-notes",
    true,
  )
}

///|
test "expiry warnings are surfaced" {
  let pantry = [
    @pantrycalc.PantryItem(
      name="rice",
      quantity=@pantrycalc.Quantity(amount=200, unit=@pantrycalc.Gram),
      expires_in_days=0,
    ),
  ]
  let recipe = @pantrycalc.Recipe(title="Rice", servings=1, ingredients=[
    @pantrycalc.ingredient(
      "rice",
      "grain",
      100,
      @pantrycalc.Gram,
      360,
      7,
      1,
      79,
      120,
    ),
  ])
  let plan = @pantrycalc.plan_recipe(
    recipe,
    1,
    @pantrycalc.DietProfile(),
    pantry,
    [],
  )
  @test.assert_eq(plan.warnings.length() >= 1, true)
  @test.assert_eq(plan.to_markdown().contains("expired"), true)
}

///|
test "rotation plan prioritizes opened and expiring stock" {
  let recipe = @pantrycalc.scale_recipe(@pantrycalc.example_recipe(), 4)
  let lines = @pantrycalc.rotation_plan(recipe, @pantrycalc.example_pantry())
  @test.assert_eq(lines.length(), recipe.ingredients.length())
  @test.assert_eq(@pantrycalc.urgent_rotation_count(lines) >= 1, true)
  @test.assert_eq(@pantrycalc.rotation_score(lines) > 0, true)
  let summary = @pantrycalc.rotation_summary(lines)
  @test.assert_eq(summary.contains("rotation-lines="), true)
  @test.assert_eq(summary.contains("chicken breast"), true)
}

///|
test "rotation warnings flag expiring unused items" {
  let recipe = @pantrycalc.Recipe(title="Rice", servings=1, ingredients=[
    @pantrycalc.ingredient(
      "rice",
      "grain",
      100,
      @pantrycalc.Gram,
      360,
      7,
      1,
      79,
      120,
    ),
  ])
  let pantry = [
    @pantrycalc.PantryItem(
      name="rice",
      quantity=@pantrycalc.Quantity(amount=200, unit=@pantrycalc.Gram),
      expires_in_days=30,
    ),
    @pantrycalc.PantryItem(
      name="spinach",
      quantity=@pantrycalc.Quantity(amount=80, unit=@pantrycalc.Gram),
      expires_in_days=1,
      opened=true,
    ),
  ]
  let warnings = @pantrycalc.expiring_not_in_recipe(recipe, pantry, 2)
  @test.assert_eq(warnings.length(), 1)
  @test.assert_eq(warnings[0].message.contains("spinach"), true)
}

///|
test "zero waste meal prep ranks recipes by expiring stock impact" {
  let plan = @pantrycalc.example_zero_waste_meal_prep()
  @test.assert_eq(plan.verdict, "zero-waste-priority")
  @test.assert_eq(plan.best.recipe_title, "Sesame Chicken Lunch Bowl")
  @test.assert_eq(plan.best.expiring_used_count >= 2, true)
  @test.assert_eq(plan.summary().contains("mealprep=zero-waste-priority"), true)
}

///|
test "meal prep markdown explains ranked options" {
  let markdown = @pantrycalc.example_zero_waste_meal_prep().to_markdown()
  @test.assert_eq(markdown.contains("# PantryCalc Zero-Waste Meal Prep"), true)
  @test.assert_eq(markdown.contains("Pantry Rice Bowl"), true)
  @test.assert_eq(markdown.contains("shopping"), true)
}
