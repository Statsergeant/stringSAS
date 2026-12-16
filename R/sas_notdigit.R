#' Find the First Character Outside ASCII Digits
#'
#' @param x A character vector.
#' @param start A single integer giving the 1-based starting position.
#'   Positive values search forward. Negative values search backward
#'   from the absolute position, capped at the string length.
#'   Zero returns zero for non-missing strings.
#' @return A vector of integer character positions. Returns zero for
#'   no match and NA for missing strings.
#' @examples
#' sas_notdigit("012-A")
#' @export
sas_notdigit <- function(x, start = 1L) {
  .sas_digit_position(x, start, "[^0-9]")
}
