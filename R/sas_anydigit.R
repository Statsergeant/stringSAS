#' Find the First ASCII Digit
#'
#' @param x A character vector.
#' @param start A single integer giving the 1-based starting position.
#'   Positive values search forward. Negative values search backward
#'   from the absolute position, capped at the string length.
#'   Zero returns zero for non-missing strings.
#' @return A vector of integer character positions. Returns zero for
#'   no match and NA for missing strings.
#' @examples
#' sas_anydigit("SITE-012")
#' @export
sas_anydigit <- function(x, start = 1L) {
  .sas_digit_position(x, start, "[0-9]")
}

.sas_digit_position <- function(x, start, pattern) {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }

  if (!is.numeric(start) || length(start) != 1L ||
      !is.finite(start) || start != trunc(start)) {
    stop("`start` must be a single finite integer.", call. = FALSE)
  }

  matches <- gregexpr(pattern, x, perl = TRUE)
  vapply(matches, function(positions) {
    if (is.na(positions[[1L]])) {
      return(NA_integer_)
    }

    positions <- positions[positions > 0L]
    if (start > 0) {
      positions <- positions[positions >= start]
      return(c(positions, 0L)[[1L]])
    }
    if (start < 0) {
      positions <- positions[positions <= -start]
      return(c(0L, positions)[[length(positions) + 1L]])
    }
    0L
  }, integer(1), USE.NAMES = FALSE)
}
