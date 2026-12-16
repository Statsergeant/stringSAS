test_that("padding functions handle blanks, tabs, and missing values", {
  values <- c("  AB  ", "   ", "", NA_character_, " \t ", " A B ")

  expect_identical(sas_strip(values), c("AB", "", "", NA_character_, "\t", "A B"))
  expect_identical(sas_trimn(values), c("  AB", "", "", NA_character_, " \t", " A B"))
  expect_identical(sas_lengthn(values), c(4L, 0L, 0L, NA_integer_, 2L, 4L))
})

test_that("padding functions handle empty vectors and count multibyte characters", {
  expect_identical(sas_lengthn("\u00e9 "), 1L)
  expect_identical(sas_strip(character()), character())
  expect_identical(sas_trimn(character()), character())
  expect_identical(sas_lengthn(character()), integer())
})
