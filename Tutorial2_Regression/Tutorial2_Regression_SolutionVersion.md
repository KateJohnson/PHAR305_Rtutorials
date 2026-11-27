# Tutorial 2: Describing Data and Simple Regression (Solutions)
PHAR 305 Teaching Team
2027-01-18

# Welcome

In this tutorial you will:

1.  Turn a clinical question into a **PICO** research question and load
    a dataset to answer it.
2.  Calculate summary statistics for a **continuous** and a
    **categorical** variable.
3.  Fit a **linear regression** model with one exposure and no other
    variables.
4.  Interpret the effect estimate for the exposure.

# Part 1: The Research Question and the Data

## 1.1 Load the packages

``` r
library(tidyverse)
```

    ── Attaching core tidyverse packages ──────────────────────── tidyverse 2.0.0 ──
    ✔ dplyr     1.2.0     ✔ readr     2.2.0
    ✔ forcats   1.0.1     ✔ stringr   1.6.0
    ✔ ggplot2   4.0.2     ✔ tibble    3.3.1
    ✔ lubridate 1.9.5     ✔ tidyr     1.3.2
    ✔ purrr     1.2.1     
    ── Conflicts ────────────────────────────────────────── tidyverse_conflicts() ──
    ✖ dplyr::filter() masks stats::filter()
    ✖ dplyr::lag()    masks stats::lag()
    ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors

``` r
library(broom)
```

`broom` turns the output of a regression model into a tidy table, which
makes the results easier to read.

## 1.2 Formulating a Research Question (PICO)

Many people with type 2 diabetes start treatment with **metformin**, a
medication that helps lower blood sugar. If their blood sugar remains
too high, a second medication may be added. Two common options are
**SGLT2 inhibitors (SGLT2i)**, such as empagliflozin, which help the
kidneys remove excess glucose through urine, and **DPP-4 inhibitors
(DPP-4i)**, such as sitagliptin, which help regulate blood sugar levels
by prolonging the action of incretin hormones.

To evaluate how well these medications control blood sugar, researchers
often measure **HbA1c**, which reflects average blood sugar levels over
the previous 2–3 months. A lower HbA1c generally indicates better blood
sugar control, and a common treatment target for many adults is below
7%.

Imagine you are conducting a study comparing these two medication groups
among adults with type 2 diabetes who are adding a second medication to
metformin. You want to compare their HbA1c levels **12 months after
starting treatment**.

### Your Turn: Identify the PICO Components

Based on the information above, complete the following PICO table.

### Solution

| PICO | In this study |
|----|----|
| **P**opulation | Adults with type 2 diabetes adding a second medication to metformin |
| **I**ntervention | SGLT2 inhibitors (SGLT2i) |
| **C**omparison | DPP-4 inhibitors (DPP-4i) |
| **O**utcome | HbA1c (%) at 12 months after starting treatment |

**Research question:**

Among adults with type 2 diabetes adding a second medication to
metformin, is treatment with an SGLT2 inhibitor, compared with a DPP-4
inhibitor, associated with different mean HbA1c levels at 12 months?

## 1.3 About the data

The file `diabetes_cohort.csv` (in the `data` folder) contains
**simulated data** from an observational cohort of 500 patients with
type 2 diabetes. Patients were **not randomly assigned** to treatment;
their doctors selected which medication to prescribe.

| Column           | Description                                    |
|------------------|------------------------------------------------|
| `patient_id`     | Patient ID                                     |
| `drug`           | `SGLT2i` or `DPP-4i`                           |
| `age`            | Age in years                                   |
| `sex`            | `Female` or `Male`                             |
| `baseline_hba1c` | HbA1c (%) at baseline                          |
| `egfr`           | Kidney function at baseline                    |
| `prior_cvd`      | History of cardiovascular disease (`Yes`/`No`) |
| `hba1c_12m`      | HbA1c (%) at 12 months                         |

## 1.4 Read the data into R

``` r
diab <- read_csv("data/diabetes_cohort.csv")
```

    Rows: 500 Columns: 8
    ── Column specification ────────────────────────────────────────────────────────
    Delimiter: ","
    chr (4): patient_id, drug, sex, prior_cvd
    dbl (4): age, baseline_hba1c, egfr, hba1c_12m

    ℹ Use `spec()` to retrieve the full column specification for this data.
    ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.

``` r
glimpse(diab)
```

    Rows: 500
    Columns: 8
    $ patient_id     <chr> "D285", "D153", "D489", "D132", "D357", "D244", "D300",…
    $ drug           <chr> "DPP-4i", "SGLT2i", "DPP-4i", "SGLT2i", "DPP-4i", "SGLT…
    $ age            <dbl> 80, 63, 71, 72, 76, 42, 58, 59, 55, 70, 70, 64, 80, 46,…
    $ sex            <chr> "Male", "Female", "Female", "Male", "Male", "Male", "Ma…
    $ baseline_hba1c <dbl> 8.8, 8.9, 7.4, 9.1, 6.9, 7.5, 11.1, 7.1, 7.9, 8.1, 8.6,…
    $ egfr           <dbl> 94, 91, 48, 103, 54, 119, 51, 80, 80, 59, 62, 84, 81, 9…
    $ prior_cvd      <chr> "No", "Yes", "Yes", "Yes", "No", "No", "No", "No", "No"…
    $ hba1c_12m      <dbl> 7.4, 8.5, 6.5, 6.7, 7.6, 6.6, 9.5, 6.2, 6.6, 7.3, 7.6, …

`diab` now appears in the **Environment** pane. It has 500 rows
(patients) and 8 columns.

## 1.5 Set the reference group

Before running regression, we need to set `drug` as a **categorical
variable** (factor) and choose a **reference group**. The regression
will compare the other group against this one.

The choice of reference group is somewhat arbitrary. It does not change
the underlying comparison, only how you interpret it (for example,
“SGLT2i was lower than DPP-4i” versus “DPP-4i was higher than SGLT2i”).
It makes sense to use the **comparison (C) group from your PICO
question**, which here could be `DPP-4i`.

The code below uses `mutate()` to update the `drug` column. The `%>%`
symbol is called a **pipe**. It passes the dataset on to the next
function. You can type it with **Cmd + Shift + M** (Mac) or **Ctrl +
Shift + M** (Windows).

``` r
diab <- diab %>%
  mutate(drug = factor(drug, levels = c("DPP-4i", "SGLT2i")))

levels(diab$drug)
```

    [1] "DPP-4i" "SGLT2i"

`levels()` lists the groups in order. The **first level is the reference
group**, so `DPP-4i` is our comparator. If you do not set the levels
yourself, R puts them in alphabetical order.

# Part 2: Summary Statistics

## 2.1 Understanding Variable Types

Before analyzing data, we need to understand the different types of
variables as each type is summarized differently. **Continuous
variables** represent numerical measurements, while **categorical
variables** represent groups or categories.

Look back at the `glimpse()` output in 1.4. The label next to each
column shows how R stores it:

- `<dbl>` (double) is a number. These are usually **continuous**
  variables.
- `<chr>` (character) is text. These are usually **categorical**
  variables.
- `<fct>` (factor) is a categorical variable with set levels, like
  `drug` after 1.5.

**Note:** Always check that the type R uses matches the type you intend.
For example, a binary variable coded as `0`/`1` will show up as `<dbl>`,
but it is categorical, not continuous. You can convert it to a factor
with one line, just as we did for `drug` in 1.5: for example,
`diab <- diab %>% mutate(smoker = factor(smoker))`.

### Your Turn: Identify Variable Types

Based on the variables in `diab`, identify two examples of each variable
type.

### Solution

| Variable Type | Summarize With | Examples in Our Data |
|----|----|----|
| **Continuous** | Mean and standard deviation (SD), or median and interquartile range (IQR) | `age`, `hba1c_12m` |
| **Categorical** | Counts (n) and percentages (%) | `drug`, `prior_cvd` |

## 2.2 A continuous variable: the outcome (HbA1c at 12 months)

For a continuous variable, we use descriptive statistics to summarize
its values and variability. The `summary()` function provides the
minimum, quartiles, median, mean, and maximum.

``` r
summary(diab$hba1c_12m)
```

       Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
      4.700   6.700   7.300   7.341   7.900  10.100 

The `summarise()` function calculates multiple descriptive statistics
and organizes them into one table.

Run the following code to summarize HbA1c at 12 months:

``` r
diab %>%
  summarise(
    n = n(),
    mean = mean(hba1c_12m),
    sd = sd(hba1c_12m),
    median = median(hba1c_12m),
    q1 = quantile(hba1c_12m, 0.25),
    q3 = quantile(hba1c_12m, 0.75)
  )
```

    # A tibble: 1 × 6
          n  mean    sd median    q1    q3
      <int> <dbl> <dbl>  <dbl> <dbl> <dbl>
    1   500  7.34 0.879    7.3   6.7   7.9

## 2.3 Summarizing Data by Treatment Group

For a categorical variable, we count how many patients are in each
group. The `count()` function gives the counts, and `mutate()`
calculates the percentages. `count()` stores the counts in a new column
called `n`, so `n / sum(n) * 100` divides each group’s count by the
total number of patients.

``` r
diab %>%
  count(drug) %>%
  mutate(percent = n / sum(n) * 100)
```

    # A tibble: 2 × 3
      drug       n percent
      <fct>  <int>   <dbl>
    1 DPP-4i   230      46
    2 SGLT2i   270      54

We can also summarize the outcome separately for each treatment group.
The `group_by()` function divides the data into groups before
`summarise()` calculates the statistics.

``` r
diab %>%
  group_by(drug) %>%
  summarise(
    n = n(),
    mean = mean(hba1c_12m),
    sd = sd(hba1c_12m)
  )
```

    # A tibble: 2 × 4
      drug       n  mean    sd
      <fct>  <int> <dbl> <dbl>
    1 DPP-4i   230  7.48 0.871
    2 SGLT2i   270  7.22 0.869

## 2.4 Your Turn

**a)** Calculate the mean, SD, median and IQR of `age` (a continuous
variable).

### Solution (a)

``` r
# Summary statistics for age
diab %>%
  summarise(
    n = n(),
    mean = mean(age),
    sd = sd(age),
    median = median(age),
    q1 = quantile(age, 0.25),
    q3 = quantile(age, 0.75),
    iqr = quantile(age, 0.75) - quantile(age, 0.25)
  )
```

    # A tibble: 1 × 7
          n  mean    sd median    q1    q3   iqr
      <int> <dbl> <dbl>  <dbl> <dbl> <dbl> <dbl>
    1   500  62.3  10.7     62    55    70    15

**b)** Calculate the number and percentage of patients with a history of
cardiovascular disease, `prior_cvd` (a categorical variable).

### Solution (b)

``` r
# Number and percentage of patients by CVD history
diab %>%
  count(prior_cvd) %>%
  mutate(percent = n / sum(n) * 100)
```

    # A tibble: 2 × 3
      prior_cvd     n percent
      <chr>     <int>   <dbl>
    1 No          390      78
    2 Yes         110      22

# Part 3: Fit and Interpret a Linear Regression Model

## 3.1 Introduction to Linear Regression

**Linear regression** is used to examine the relationship between an
exposure and a **continuous outcome**.

In this tutorial, we will examine whether the drug started (`drug`) is
associated with HbA1c at 12 months (`hba1c_12m`).

Since our model includes only one exposure, it provides a **crude
(unadjusted) estimate** without accounting for other variables.

## 3.2 Fit the Model

In R, the `lm()` function fits a linear regression model. The formula is
written as `outcome ~ exposure`.

Run the following code:

``` r
model_lm <- lm(hba1c_12m ~ drug, data = diab)
```

Use `summary()` to view the regression results:

``` r
summary(model_lm)
```


    Call:
    lm(formula = hba1c_12m ~ drug, data = diab)

    Residuals:
         Min       1Q   Median       3Q      Max 
    -2.51926 -0.68435 -0.01926  0.58074  2.88074 

    Coefficients:
                Estimate Std. Error t value Pr(>|t|)    
    (Intercept)  7.48435    0.05734 130.527  < 2e-16 ***
    drugSGLT2i  -0.26509    0.07803  -3.397 0.000735 ***
    ---
    Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1

    Residual standard error: 0.8696 on 498 degrees of freedom
    Multiple R-squared:  0.02265,   Adjusted R-squared:  0.02069 
    F-statistic: 11.54 on 1 and 498 DF,  p-value: 0.000735

The **Coefficients** table contains the main results. Each row is one
term in the model, and the **Estimate** column gives its regression
coefficient:

- **(Intercept):** The mean HbA1c in the reference group (`DPP-4i`).
- **drugSGLT2i:** The estimated difference in mean HbA1c between the
  SGLT2i and DPP-4i groups.

The **Pr(\>\|t\|)** column gives the p-value used to assess statistical
significance.

The `tidy()` function from the **broom** package organizes the
coefficients, p-values, and 95% confidence intervals (CI) into one
table.

``` r
tidy(model_lm, conf.int = TRUE)
```

    # A tibble: 2 × 7
      term        estimate std.error statistic  p.value conf.low conf.high
      <chr>          <dbl>     <dbl>     <dbl>    <dbl>    <dbl>     <dbl>
    1 (Intercept)    7.48     0.0573    131.   0           7.37      7.60 
    2 drugSGLT2i    -0.265    0.0780     -3.40 0.000735   -0.418    -0.112

## 3.3 Interpret the Results

In linear regression, the **coefficient** for an exposure is the
estimated difference in the **mean outcome**, measured in the outcome’s
original units (here, HbA1c in percentage points):

- For a **continuous** exposure, such as `age`, it is the difference in
  the mean outcome for each **one-unit increase** in the exposure (for
  example, per 1 year older).
- For a **categorical** exposure, such as `drug`, it is the difference
  in the mean outcome between that **level** and the **reference group**
  (for example, SGLT2i compared with DPP-4i).

The **95% confidence interval (CI)** indicates the precision of the
estimate, while the **p-value** helps assess statistical significance. A
95% CI that does not include 0 indicates a statistically significant
difference at the 0.05 level.

### Your Turn: Interpret the Results

Using the `tidy()` results above, write **1–2 sentences** interpreting
the association between drug treatment and HbA1c at 12 months. Include
the **direction and size of the estimate**, the **reference group**, and
whether the association is **statistically significant**.

*Hint: Consider the coefficient, 95% confidence interval, and p-value.*

### Solution

Compared with patients receiving DPP-4 inhibitors, patients receiving
SGLT2 inhibitors had, on average, a **0.27 percentage point lower HbA1c
at 12 months** (β = −0.27, 95% CI: −0.42 to −0.11).

This association was **statistically significant** (p \< 0.001), and the
95% confidence interval did not include 0.

**Important:** This is a crude (unadjusted) estimate from an
observational study. Other factors, such as age and baseline HbA1c, may
confound the association between drug treatment and HbA1c at 12 months.

### Interpreting Other Categorical Exposures

For any categorical exposure, we interpret the coefficient relative to
the **reference group**. For example, suppose we compare HbA1c between
male and female patients, with **Female** as the reference group. If the
coefficient for `sexMale` is **0.20**, we would interpret it as:

> Male patients had a mean HbA1c at 12 months that was **0.20 percentage
> points higher** than female patients.

# Wrap-Up

Before you leave, check that you can:

- Write a research question in PICO form and identify the exposure and
  outcome
- Summarize a continuous variable (mean, SD, median, IQR) and a
  categorical variable (n, %)
- Fit a linear regression with `lm()` and view the results with `tidy()`
- Interpret the effect estimate, its 95% confidence interval and its
  p-value
