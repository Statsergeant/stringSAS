test_that("propcase matches letter delimiters exactly and preserves them", {
  expect_identical(
    sas_propcase(c("aBXC", "aBxc", "XXhelloX", "aXXb"), "X"),
    c("AbXC", "Abxc", "XXHelloX", "AXXB")
  )
  expect_identical(sas_propcase("aBxHELLO", "x"), "AbxHello")
})

test_that("names on empty delimiters do not affect scanning or counting", {
  sep <- c(separator = "")
  x <- c("a b", "", NA_character_)
  expect_identical(sas_countw(x, sep), c(1L, 0L, NA_integer_))
  expect_identical(sas_scan(x, 1, sep), c("a b", NA_character_, NA_character_))
  expect_identical(sas_scan(x, -1, sep), sas_scan(x, -1, ""))
})
