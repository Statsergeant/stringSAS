#' Concatenate Strings Without a Delimiter Using SAS CATS Syntax
#'
#' Strips leading and trailing ordinary spaces from each argument,
#' skips blank and missing values, and concatenates the remaining
#' strings with no delimiter.
#'
#' @param ... Character vectors to concatenate.
#'   Each argument must have length 1 or the common output length.
#'
#' @return A character vector containing concatenated strings.
#'   Blank and missing elements are skipped.
#'
#' @examples
#' sas_cats(" STUDY01 ", " 001 ")
#' sas_cats("ABC", NA_character_, "DEF")
#' sas_cats(c("A ", "B "), c(" 1", " 2"))
#'
#' @export
sas_cats <- function(...) {
  sas_catx("", ...)
}
