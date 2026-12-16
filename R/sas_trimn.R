#' Remove Trailing Blanks
#'
#' @param x A character vector.
#' @return A character vector with trailing spaces removed.
#'   Blank strings become empty strings. Leading spaces and missing values are preserved.
#' @examples
#' sas_trimn(c("  STUDY01  ", "   ", NA_character_))
#' @export
sas_trimn <- function(x) {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }

  trimws(x, which = "right", whitespace = "[ ]")
}
