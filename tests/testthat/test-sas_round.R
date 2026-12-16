test_that("SAS rounding handles increments and halfway values", {
  expect_identical(sas_round(c(-2.5, -1.5, 1.5, 2.5)), c(-3, -2, 2, 3))
  expect_identical(sas_round(c(1.005, -1.005, 1.0049), 0.01),
                   c(1.01, -1.01, 1))
  expect_identical(sas_round(c(0.25, 0.35), 0.1), c(0.3, 0.4))
  expect_identical(sas_round(c(122, 127, -127), 5), c(120, 125, -125))
  expect_identical(sas_round(c(2.5 - 1e-12, 2.5 - 1e-10)), c(3, 2))
  expect_identical(sas_round(1000000.499999, 1), 1000000)
  expect_identical(sas_round(0.000035, 1e-5), 4e-5)
  expect_identical(sprintf("%.2f", sas_round(-0.001, 0.01)), "0.00")
})

test_that("SAS rounding handles missing values and extreme inputs", {
  expect_identical(sas_round(c(NA_real_, NaN, Inf, -Inf)),
                   c(NA_real_, NaN, Inf, -Inf))
  expect_identical(sas_round(numeric()), numeric())
  expect_identical(sas_round(c(rate = 1.5)), c(rate = 2))
  expect_identical(sas_round(1e308, 0.01), 1e308)
  expect_error(sas_round("2.5"), "numeric vector")
  expect_error(sas_round(2.5, 0), "positive")
  expect_error(sas_round(2.5, c(1, 2)), "single")
  expect_error(sas_round(2.5, matrix(1)), "single")
})
