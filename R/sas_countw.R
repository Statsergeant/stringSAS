#' Count Words Using SAS-Inspired COUNTW Syntax
#'
#' Counts the number of words in each character string using the same
#' delimiter rules as [sas_scan()]. Consecutive delimiters are treated
#' as a single separator.
#'
#' @param x A character vector.
#' @param delimiters A single string containing delimiter characters.
#'   If `NULL`, whitespace is used. If `""`, strings are not split.
#'
#' @return An integer vector of the same length as `x`. Empty and
#'   delimiter-only strings return `0L`. Missing inputs return
#'   `NA_integer_`.
#'
#' @examples
#' sas_countw("John Smith")
#' sas_countw("STUDY-001-002", "-")
#' sas_countw(c("A--B", "", NA_character_), "-")
#'
#' @export
sas_countw <- function(x, delimiters = NULL) {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }

  pattern <- .sas_delimiter_pattern(delimiters)

  vapply(x, function(value) {
    if (is.na(value)) {
      return(NA_integer_)
    }

    if (!nzchar(value)) {
      return(0L)
    }

    if (is.null(pattern)) {
      return(1L)
    }

    words <- strsplit(value, pattern, perl = TRUE)[[1L]]
    as.integer(sum(nzchar(words)))
  }, integer(1), USE.NAMES = FALSE)
}
