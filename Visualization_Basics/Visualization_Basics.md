# Visualization Basics
Your Name

# Welcome

In this tutorial you will make simple plots with **ggplot2** (part of
the tidyverse):

1.  A **histogram** of a continuous variable.
2.  A **bar chart** of a categorical variable.
3.  A **boxplot** comparing a continuous outcome between groups.

We use the same simulated diabetes dataset as Tutorial 2. See Tutorial 2
for a description of the variables.

# Part 1: Load the Packages and Data

``` r
library(tidyverse)
```

    ── Attaching core tidyverse packages ──────────────────────── tidyverse 2.0.0 ──
    ✔ dplyr     1.2.0     ✔ readr     2.1.5
    ✔ forcats   1.0.0     ✔ stringr   1.5.1
    ✔ ggplot2   4.0.1     ✔ tibble    3.3.0
    ✔ lubridate 1.9.4     ✔ tidyr     1.3.2
    ✔ purrr     1.2.0     
    ── Conflicts ────────────────────────────────────────── tidyverse_conflicts() ──
    ✖ dplyr::filter() masks stats::filter()
    ✖ dplyr::lag()    masks stats::lag()
    ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors

``` r
diab <- read_csv("data/diabetes_cohort.csv") %>%
  mutate(drug = factor(drug, levels = c("DPP-4i", "SGLT2i")))
```

    Rows: 500 Columns: 8
    ── Column specification ────────────────────────────────────────────────────────
    Delimiter: ","
    chr (4): patient_id, drug, sex, prior_cvd
    dbl (4): age, baseline_hba1c, egfr, hba1c_12m

    ℹ Use `spec()` to retrieve the full column specification for this data.
    ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.

# Part 2: Visualize the Outcome and Exposure

We will use **ggplot2** (part of the tidyverse) to visualize our data.
The `ggplot()` function specifies the dataset, `aes()` selects the
variables for the axes, `geom_...()` determines the type of plot, and
`labs()` adds labels and titles.

## 2.1 Histogram of a Continuous Variable

A **histogram** shows the distribution of a continuous variable.

``` r
ggplot(diab, aes(x = hba1c_12m)) +
  geom_histogram(binwidth = 0.25, fill = "steelblue", colour = "white") +
  labs(
    x = "HbA1c at 12 months (%)",
    y = "Number of patients",
    title = "Distribution of HbA1c at 12 months"
  )
```

![](Visualization_Basics_files/figure-commonmark/unnamed-chunk-2-1.png)

## 2.2 Bar Chart of a Categorical Variable

A **bar chart** shows the number of observations in each category.

``` r
ggplot(diab, aes(x = drug)) +
  geom_bar(fill = "steelblue") +
  labs(
    x = "Drug started",
    y = "Number of patients",
    title = "Patients in Each Drug Group"
  )
```

![](Visualization_Basics_files/figure-commonmark/unnamed-chunk-3-1.png)

## 2.3 Comparing the Outcome by Treatment Group

A **boxplot** compares the distribution of a continuous outcome across
categorical groups. The line inside each box represents the median,
while the box represents the interquartile range (IQR).

``` r
ggplot(diab, aes(x = drug, y = hba1c_12m)) +
  geom_boxplot(fill = "steelblue") +
  labs(
    x = "Drug started",
    y = "HbA1c at 12 months (%)",
    title = "HbA1c at 12 Months by Drug Group"
  )
```

![](Visualization_Basics_files/figure-commonmark/unnamed-chunk-4-1.png)

The SGLT2i group appears to have a slightly lower HbA1c at 12 months. In
Tutorial 2, we use regression to estimate this difference.

# Wrap-Up

Before you leave, check that you can make a histogram, a bar chart and a
boxplot with `ggplot()`, and add axis labels and a title with `labs()`.
