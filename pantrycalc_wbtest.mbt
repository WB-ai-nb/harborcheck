///|
test "name matching is case insensitive" {
  @test.assert_eq(same_name("Rice", "rice"), true)
  @test.assert_eq(same_name(" rice ", "RICE"), true)
  @test.assert_eq(same_name("rice", "quinoa"), false)
}

///|
test "intersection counts diet tags" {
  @test.assert_eq(count_intersection(["soy", "sesame"], ["SESAME"]), 1)
  @test.assert_eq(count_intersection(["milk"], ["soy"]), 0)
}

///|
test "money formatter pads cents" {
  @test.assert_eq(money_text(5), "0.05")
  @test.assert_eq(money_text(120), "1.20")
  @test.assert_eq(money_text(1234), "12.34")
}
