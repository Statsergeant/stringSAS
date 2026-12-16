
<!-- README.md is generated from README.Rmd. Please edit README.Rmd only. -->

# stringSAS

<img src="man/figures/logo.png" align="right" height="180" alt="stringSAS logo"/>

**SAS-Inspired Character Functions for R**

`stringSAS` provides familiar SAS character manipulation functions for R
users, particularly SAS programmers transitioning to R and tidyverse
workflows.

The package focuses on SAS-inspired syntax, vectorized operations, and
straightforward integration with `dplyr`.

## Motivation

In pharmaceutical statistical programming, SAS and R are frequently used
side by side. Switching between these languages can be inconvenient
because similar character manipulation tasks require different function
names and argument conventions.

`stringSAS` was developed to reduce this cognitive overhead by providing
familiar SAS-inspired character functions in R.

The goal is not to replace existing R string manipulation packages, but
to provide a convenient interface for programmers who regularly work
with both languages.

## Installation

Install the development version from GitHub:

``` r
# install.packages("remotes")
remotes::install_github("Statsergeant/stringSAS")
```

Install the released version from CRAN:

``` r
install.packages("stringSAS")
```

## Available Functions

| Function          | Description                                              |
|-------------------|----------------------------------------------------------|
| `sas_compress()`  | Remove or retain selected characters                     |
| `sas_scan()`      | Extract words by position                                |
| `sas_substr()`    | Extract substrings by position and length                |
| `sas_catx()`      | Concatenate strings with a delimiter                     |
| `sas_find()`      | Find a substring’s position                              |
| `sas_tranwrd()`   | Replace substrings                                       |
| `sas_strip()`     | Remove leading and trailing spaces                       |
| `sas_trimn()`     | Remove trailing spaces                                   |
| `sas_lengthn()`   | Count characters excluding trailing spaces               |
| `sas_anydigit()`  | Find the first digit                                     |
| `sas_notdigit()`  | Find the first character outside digits                  |
| `sas_translate()` | Replace individual characters using a mapping            |
| `sas_cats()`      | Concatenate trimmed strings without a delimiter          |
| `sas_compbl()`    | Collapse multiple consecutive spaces into a single space |
| `sas_propcase()`  | Convert words to proper case using SAS delimiters        |
| `sas_countw()`    | Count words using delimiters                             |
| `sas_round()`     | Round numbers to an increment, with ties away from zero  |

## Quick Examples

``` r
library(stringSAS)

sas_compress("AB-123", "-")
```

    ## [1] "AB123"

``` r
sas_scan("STUDY-001-002", 2, "-")
```

    ## [1] "001"

``` r
sas_countw("STUDY-001-002", "-")
```

    ## [1] 3

``` r
sas_substr("STUDY001", 1, 5)
```

    ## [1] "STUDY"

``` r
sas_catx("-", "STUDY", "001", "002")
```

    ## [1] "STUDY-001-002"

``` r
sas_cats(" STUDY ", " 001 ")
```

    ## [1] "STUDY001"

``` r
sas_find("Hello World", "World")
```

    ## [1] 7

``` r
sas_tranwrd("A-B-C", "-", "_")
```

    ## [1] "A_B_C"

``` r
sas_compbl("A   B    C")
```

    ## [1] "A B C"

``` r
sas_propcase("ADVERSE EVENT (MILD)")
```

    ## [1] "Adverse Event (Mild)"

``` r
sas_strip("  STUDY01  ")
```

    ## [1] "STUDY01"

``` r
sas_anydigit("SITE-012")
```

    ## [1] 6

``` r
sas_translate("A/B-C", "__", "/-")
```

    ## [1] "A_B_C"

``` r
sas_round(c(2.5, -2.5))
```

    ## [1]  3 -3

``` r
sas_round(c(1.005, -1.005), unit = 0.01)
```

    ## [1]  1.01 -1.01

## Using stringSAS with dplyr

`stringSAS` functions are vectorized and can be used directly inside
`mutate()`.

``` r
library(dplyr)
```

``` r
dm <- tibble(
  usubjid = c(
    "ABC-001-0001",
    "ABC-002-0002",
    "XYZ-003-0003"
  ),
  aedecod = c(
    "  HEADACHE   (MILD) ",
    "NAUSEA  /  VOMITING",
    "INJECTION-SITE   PAIN"
  ),
  aval = c(1.005, 2.345, -0.001)
)

dm %>%
  mutate(
    study = sas_scan(usubjid, 1, "-"),
    n_parts = sas_countw(usubjid, "-"),
    clean_id = sas_compress(usubjid, "-"),
    term = sas_propcase(sas_compbl(sas_strip(aedecod))),
    aval_r = sas_round(aval, unit = 0.01)
  ) %>%
  select(study, n_parts, clean_id, term, aval_r)
```

    ## # A tibble: 3 × 5
    ##   study n_parts clean_id   term                aval_r
    ##   <chr>   <int> <chr>      <chr>                <dbl>
    ## 1 ABC         3 ABC0010001 Headache (Mild)       1.01
    ## 2 ABC         3 ABC0020002 Nausea / Vomiting     2.35
    ## 3 XYZ         3 XYZ0030003 Injection-Site Pain   0

## Design Philosophy

`stringSAS` is designed to make SAS character manipulation familiar in
R.

The package:

-   Uses recognizable SAS-style function names.
-   Supports vectorized character inputs.
-   Works naturally with tidyverse pipelines.
-   Preserves R missing values where appropriate.
-   Documents intentional differences from SAS behavior.

Unlike SAS program translation tools, `stringSAS` focuses specifically
on character manipulation.

## Contributing

Contributions, bug reports, and feature requests are welcome through
GitHub Issues.

## License

MIT License

## Author

Geonhyeok Jeong
