#' Count Characters Excluding Trailing Blanks
#'
#' @param x A character vector.
#' @return An integer vector counting characters after trailing spaces are removed.
#'   Empty and all-space strings return zero. Missing values return `NA_integer_`.
#'   Lengths are measured in R characters, so a multibyte character counts as one.
#' @examples
#' sas_lengthn(c("  ABC  ", "   ", NA_character_))
#' @export
sas_lengthn <- function(x) {
  nchar(sas_trimn(x), type = "chars", keepNA = TRUE)
}
