test_that("sas_compbl collapses consecutive spaces only", {
  expect_identical(sas_compbl("A   B    C"), "A B C")
  expect_identical(sas_compbl("  STUDY   001  "), " STUDY 001 ")
  expect_identical(sas_compbl("   "), " ")
  expect_identical(sas_compbl(" "), " ")
  expect_identical(sas_compbl(""), "")
})

test_that("sas_compbl preserves tabs, missing values, multibyte text, and empty vectors", {
  expect_identical(sas_compbl("A  \t\t  B"), "A \t\t B")
  expect_identical(sas_compbl(c("A  B", NA_character_, "C   D")), c("A B", NA_character_, "C D"))
  expect_identical(sas_compbl("caf\u00e9   latte"), "caf\u00e9 latte")
  expect_identical(sas_compbl(character()), character())
})

test_that("sas_compbl validates arguments", {
  expect_error(sas_compbl(123), "`x`")
})
