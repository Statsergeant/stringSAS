#' Round to the Nearest Multiple of a Unit
#'
#' Rounds values to the nearest multiple of `unit`. Halfway values round
#' away from zero, following the convention of SAS `ROUND()`.
#'
#' @param x A numeric vector.
#' @param unit A single positive, finite number giving the rounding
#'   increment. Defaults to 1. Unlike SAS, `unit = 0` raises an error.
#' @return A numeric vector. Missing and infinite inputs are preserved,
#'   and values rounding to zero return positive `0`.
#' @details
#' The second argument specifies the distance between successive multiples.
#' For hundredths, use `sas_round(x, unit = 0.01)`. In [base::round()],
#' the corresponding precision is specified with `digits = 2`.
#'
#' At an exact tie, base R normally chooses the even multiple. For example,
#' `round(2.5)` gives 2 and `round(3.5)` gives 4. Here, `sas_round(2.5)`
#' gives 3 and `sas_round(-2.5)` gives -3.
#'
#' Binary floating-point arithmetic can place a decimal value such as
#' 1.005 just below a halfway point. Like SAS `ROUND()`, this function
#' treats some near ties as ties (often called *fuzzing*). The tolerance
#' applies after scaling by the rounding unit. A value slightly below
#' halfway in magnitude can therefore round away from zero.
#' The tolerance can differ from SAS, so results near a rounding boundary
#' may differ. When exact agreement matters, check those values in SAS.
#'
#' @references
#' [SAS ROUND function](https://support.sas.com/documentation/cdl/en/lefunctionsref/63354/HTML/default/p0tj6cmga7p8qln1ejh6ebevm0c9.htm)
#' @examples
#' x <- c(2.5, 3.5, -2.5)
#' round(x)       # 2, 4, -2
#' sas_round(x)   # 3, 4, -3
#' sas_round(c(1.005, -1.005), unit = 0.01)  # 1.01, -1.01
#' sas_round(127, unit = 5)                  # 125
#' @export
sas_round <- function(x, unit = 1) {
  if (!is.numeric(x) || is.complex(x) || !is.null(dim(x))) {
    stop("`x` must be a numeric vector.", call. = FALSE)
  }
  if (!is.numeric(unit) || is.complex(unit) || !is.null(dim(unit)) ||
      length(unit) != 1L || !is.finite(unit) || unit <= 0) {
    stop("`unit` must be a single positive, finite number.", call. = FALSE)
  }

  result <- as.double(x)
  names(result) <- names(x)

  reciprocal <- round(1 / unit)
  use_reciprocal <- is.finite(reciprocal) && reciprocal >= 1 &&
    1 / reciprocal == unit

  scaled <- if (use_reciprocal) abs(result) * reciprocal else abs(result) / unit
  # Beyond the range of consecutive integer multiples, keep the input.
  adjustable <- is.finite(scaled) & scaled < 2^53
  magnitude <- scaled[adjustable]
  lower <- floor(magnitude)
  tolerance <- pmin(1e-6, pmax(2e-12, magnitude * 1e-14))
  multiples <- lower + (magnitude - lower >= 0.5 - tolerance)

  rounded <- if (use_reciprocal) multiples / reciprocal else multiples * unit
  signed <- sign(result[adjustable]) * rounded
  signed[rounded == 0] <- 0

  result[adjustable] <- signed
  result
}
