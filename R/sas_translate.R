#' Replace Characters by Position in a Mapping
#'
#' Each character in `from` maps to the corresponding character in
#' `to`. If `to` is shorter, unmatched mapping positions use a space.
#' Extra characters in `to` are ignored. If a character in `from`
#' appears more than once, its first mapping is used.
#'
#' @param x A character vector.
#' @param to A single non-missing string of replacement characters.
#' @param from A single non-missing string of characters to replace.
#' @return A character vector with missing values preserved.
#' @examples
#' sas_translate("A/B-C", "__", "/-")
#' sas_translate("ABBA", "BA", "AB")
#' @export
sas_translate <- function(x, to, from) {
  if (!is.character(x)) {
    stop("`x` must be a character vector.", call. = FALSE)
  }
  if (!is.character(to) || length(to) != 1L || is.na(to)) {
    stop("`to` must be one non-missing string.", call. = FALSE)
  }
  if (!is.character(from) || length(from) != 1L || is.na(from)) {
    stop("`from` must be one non-missing string.", call. = FALSE)
  }

  from_chars <- strsplit(from, "", fixed = TRUE)[[1L]]
  to_chars <- strsplit(to, "", fixed = TRUE)[[1L]]
  length(to_chars) <- length(from_chars)
  to_chars[is.na(to_chars)] <- " "

  vapply(strsplit(x, "", fixed = TRUE), function(chars) {
    if (anyNA(chars)) {
      return(NA_character_)
    }

    mapping <- match(chars, from_chars)
    replace <- !is.na(mapping)
    chars[replace] <- to_chars[mapping[replace]]
    paste0(chars, collapse = "")
  }, character(1), USE.NAMES = FALSE)
}
