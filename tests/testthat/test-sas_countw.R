test_that("sas_countw counts words with default whitespace delimiters", {
  expect_identical(sas_countw("John Smith"), 2L)
  expect_identical(sas_countw("  John   Smith \t Jr.  "), 3L)
  expect_identical(sas_countw("   "), 0L)
  expect_identical(sas_countw(""), 0L)
})

test_that("sas_countw handles custom, regex-special, and empty delimiters", {
  expect_identical(sas_countw("STUDY-001-002", "-"), 3L)
  expect_identical(sas_countw("A--B", "-"), 2L)
  expect_identical(sas_countw("---", "-"), 0L)
  expect_identical(sas_countw("A.B|C+D", ".|+"), 4L)
  expect_identical(sas_countw("A[B]C\\D^E-F", "[]\\^-"), 6L)
  expect_identical(sas_countw(c("ABC", ""), ""), c(1L, 0L))
})

test_that("sas_countw matches sas_scan and preserves missing values", {
  x <- c("A-B-C", "ONLY", "", NA_character_)
  counts <- sas_countw(x, "-")
  expect_identical(counts, c(3L, 1L, 0L, NA_integer_))
  expect_identical(sas_scan(x[[1L]], counts[[1L]], "-"), "C")
  expect_identical(sas_scan(x[[1L]], counts[[1L]] + 1L, "-"), NA_character_)
  expect_identical(sas_countw(character()), integer())
})

test_that("sas_countw validates arguments", {
  expect_error(sas_countw(123), "`x`")
  expect_error(sas_countw("ABC", NA_character_), "`delimiters`")
  expect_error(sas_countw("ABC", c("-", "/")), "`delimiters`")
})
