#' Convert Strings to Proper Case Using SAS PROPCASE Syntax
#'
#' Converts the first character of each word to uppercase and all
#' remaining characters in the word to lowercase. Words are separated
#' by any character listed in `delimiters`.
#'
#' @param x A character vector.
#' @param delimiters A single non-missing string of delimiter characters.
#'   Defaults to `" /-(.\t"` (space, forward slash, hyphen, open
#'   parenthesis, period, and tab), matching SAS `PROPCASE()`.
#'   Supplying a custom string replaces all default delimiters.
#'
#' @return A character vector of the same length as `x`.
#'   Missing values remain missing.
#'
#' @examples
#' sas_propcase("ADVERSE EVENT (MILD)")
#' sas_propcase("STUDY-001/SITE.A")
#' sas_propcase("O'REILLY")
#' sas_propcase("HELLO-WORLD AGAIN", delimiters = "-")
#'
#' @export
sas_propcase <- function(x, delimiters = " /-(.\t") {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }

  if (!is.character(delimiters) ||
      length(delimiters) != 1L ||
      is.na(delimiters)) {
    stop(
      "`delimiters` must be one non-missing string.",
      call. = FALSE
    )
  }

  delim_chars <- strsplit(delimiters, "", fixed = TRUE)[[1L]]

  vapply(x, function(value) {
    if (is.na(value)) {
      return(NA_character_)
    }

    if (!nzchar(value)) {
      return("")
    }

    chars <- strsplit(value, "", fixed = TRUE)[[1L]]
    is_delim <- chars %in% delim_chars
    word_start <- !is_delim & c(TRUE, is_delim[-length(is_delim)])
    inside_word <- !is_delim & !word_start
    chars[inside_word] <- tolower(chars[inside_word])
    chars[word_start] <- toupper(chars[word_start])
    paste0(chars, collapse = "")
  }, character(1), USE.NAMES = FALSE)
}
