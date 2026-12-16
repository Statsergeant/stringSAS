#' Compress Multiple Consecutive Blanks Using SAS COMPBL Syntax
#'
#' Replaces every sequence of two or more consecutive ordinary spaces
#' with a single space. Leading and trailing single spaces, tabs, and
#' missing values are preserved.
#'
#' @param x A character vector.
#'
#' @return A character vector with multiple consecutive spaces reduced
#'   to a single space. Missing values remain missing.
#'
#' @examples
#' sas_compbl("A   B    C")
#' sas_compbl("  STUDY   001  ")
#' sas_compbl(c("A  B", NA_character_))
#'
#' @export
sas_compbl <- function(x) {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }

  gsub(" {2,}", " ", x, perl = TRUE)
}
