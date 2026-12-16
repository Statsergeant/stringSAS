#' Round to the Nearest Multiple of a Unit
#'
#' Rounds halfway values away from zero. A small tolerance on the
#' scaled value lets decimal inputs such as `1.005` round as expected.
#'
#' @param x A numeric vector.
#' @param unit A single positive, finite number giving the rounding
#'   increment. Defaults to 1. Unlike SAS, `unit = 0` raises an error.
#' @return A numeric vector. Missing and infinite inputs are preserved,
#'   and values rounding to zero return positive `0`.
#'   Results use R's double-precision arithmetic.
#' @examples
#' sas_round(c(2.5, -2.5))
#' sas_round(c(1.005, -1.005), unit = 0.01)
#' sas_round(127, unit = 5)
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
