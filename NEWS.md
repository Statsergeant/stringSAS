# stringSAS (development version)

* Added `sas_round()` for rounding to a numeric increment with halfway
  values rounded away from zero.
* Added `sas_strip()`, `sas_trimn()`, and `sas_lengthn()` for working with
  space-padded character values.
* Added `sas_anydigit()` and `sas_notdigit()` to search for digits and other
  characters in either direction.
* Added `sas_translate()` for character-by-character replacement.
* Added `sas_cats()`, `sas_compbl()`, `sas_propcase()`, and `sas_countw()`
  for delimiter-free concatenation, collapsing repeated blanks, proper-case
  formatting, and word counting.

# stringSAS 0.1.0

* Initial release of `stringSAS`.
* Added six SAS-inspired character manipulation functions:
  `sas_compress()`, `sas_scan()`, `sas_substr()`, `sas_catx()`,
  `sas_find()`, and `sas_tranwrd()`.
* Added support for vectorized character operations in R.
* Added documentation, examples, and unit tests.
