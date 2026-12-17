## Update to stringSAS 0.2.0

This update adds 11 functions and fixes custom delimiter handling in
word scanning, counting, and capitalization. See NEWS.md for details.

## Check results

Windows 11 x64, R 4.6.2, C locale
`R CMD check --as-cran --no-manual`

0 errors | 0 warnings | 0 notes

All 195 test expectations passed. The PDF manual was excluded from this
run because the local MiKTeX process stalled during the full check.

Additional delimiter checks passed on Windows with R 4.2.1.
