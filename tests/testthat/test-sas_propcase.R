test_that("sas_propcase applies SAS default delimiters", {
  expect_identical(sas_propcase("ADVERSE EVENT (MILD)"), "Adverse Event (Mild)")
  expect_identical(sas_propcase("STUDY-001/SITE.A\tARM"), "Study-001/Site.A\tArm")
  expect_identical(sas_propcase("O'REILLY"), "O'reilly")
  expect_identical(sas_propcase("2ND DOSE"), "2nd Dose")
  expect_identical(sas_propcase("  a--b  "), "  A--B  ")
})

test_that("sas_propcase supports custom and empty delimiters", {
  expect_identical(sas_propcase("HELLO-WORLD AGAIN", delimiters = "-"), "Hello-World again")
  expect_identical(sas_propcase("HELLO WORLD", delimiters = ""), "Hello world")
})

test_that("sas_propcase handles vectors, missing values, empty strings, and Unicode", {
  expect_identical(
    sas_propcase(c("headache", "", " ", NA_character_, "CAF\u00c9 LATTE")),
    c("Headache", "", " ", NA_character_, "Caf\u00e9 Latte")
  )
  expect_identical(sas_propcase(character()), character())
})

test_that("sas_propcase validates arguments", {
  expect_error(sas_propcase(123), "`x`")
  expect_error(sas_propcase("ABC", NA_character_), "`delimiters`")
  expect_error(sas_propcase("ABC", c(" ", "-")), "`delimiters`")
})
