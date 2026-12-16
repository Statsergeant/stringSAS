test_that("sas_cats strips spaces and concatenates without a delimiter", {
  expect_identical(sas_cats(" STUDY01 ", " 001 "), "STUDY01001")
  expect_identical(sas_cats("ABC", "", "   ", "DEF"), "ABCDEF")
  expect_identical(sas_cats("ABC", NA_character_, "DEF"), "ABCDEF")
  expect_identical(sas_cats(NA_character_, "   "), "")
  expect_identical(sas_cats(), "")
})

test_that("sas_cats preserves tabs and handles vectors and recycling", {
  expect_identical(sas_cats(" \tA ", " B "), "\tAB")
  expect_identical(sas_cats(c("A ", "B "), c(" 1", " 2")), c("A1", "B2"))
  expect_identical(sas_cats(c("A", "B"), "001"), c("A001", "B001"))
  expect_identical(sas_cats(character(), "A"), character())
})

test_that("sas_cats validates arguments", {
  expect_error(sas_cats("A", 123), "character vectors")
  expect_error(sas_cats(c("A", "B"), c("1", "2", "3")), "common length")
})
