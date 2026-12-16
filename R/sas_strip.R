#' Remove Leading and Trailing Blanks
#'
#' @param x A character vector.
#' @return A character vector with leading and trailing spaces removed.
#'   Blank strings become empty strings. Missing values remain missing.
#' @examples
#' sas_strip(c("  STUDY01  ", "   ", NA_character_))
#' @export
sas_strip <- function(x) {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }

  trimws(x, whitespace = "[ ]")
}
