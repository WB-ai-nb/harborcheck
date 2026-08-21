///|
fn main {
  let recipe = @pantrycalc.scale_recipe(@pantrycalc.example_recipe(), 4)
  let plan = @pantrycalc.example_plan()
  let rotation = @pantrycalc.rotation_plan(recipe, @pantrycalc.example_pantry())
  println("PantryCalc ready")
  println("package=WB-ai-nb/pantrycalc")
  println(plan.summary())
  println(@pantrycalc.rotation_summary(rotation))
  println("recipe=" + plan.recipe_title)
  println("shopping-lines=" + plan.shopping.length().to_string())
  println("allergen-hits=" + plan.allergen_hit_count.to_string())
}
