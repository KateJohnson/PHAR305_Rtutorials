# Tutorial 3: Confounding
Your Name
2027-01-25

# Welcome

In Tutorial 2, we found that patients starting an SGLT2 inhibitor had
lower HbA1c at 12 months than those starting a DPP-4 inhibitor. However,
because this was an observational study, the groups may have differed
before treatment.

In this tutorial, we will explore whether these differences could
explain some of the observed association.

By the end of this tutorial, you will be able to:

1.  Learn what a **confounder** is, and draw the causal picture (a
    **DAG**) for our research question.
2.  **Visualize** how a confounder is related to the exposure and to the
    outcome.
3.  **Adjust** for confounders in a linear regression, and see how the
    effect estimate changes.
4.  Show confounding with numbers using **stratified 2×2 tables** and
    the **Mantel–Haenszel** odds ratio.
5.  Use **confidence intervals** and **p-values** to interpret every
    estimate along the way.

# Part 1: Load the packages

## 1.1 Load the packages and data

We will continue using the same simulated diabetes dataset from Tutorial
2, comparing patients who started an SGLT2 inhibitor (SGLT2i) or a DPP-4
inhibitor (DPP-4i).

As before, we use DPP-4i as the reference group.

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
library(broom)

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

## 1.2 Recap: The crude model from Tutorial 2

In Tutorial 2, we used simple linear regression to compare HbA1c at 12
months between the two treatment groups.

``` r
model1 <- lm(hba1c_12m ~ drug, data = diab)

print(tidy(model1, conf.int = TRUE))
```

    # A tibble: 2 × 7
      term        estimate std.error statistic  p.value conf.low conf.high
      <chr>          <dbl>     <dbl>     <dbl>    <dbl>    <dbl>     <dbl>
    1 (Intercept)    7.48     0.0573    131.   0           7.37      7.60 
    2 drugSGLT2i    -0.265    0.0780     -3.40 0.000735   -0.418    -0.112

The results showed that patients who started an SGLT2i had a mean HbA1c
0.27 percentage points lower than those who started a DPP-4i (95% CI
−0.42 to −0.11; p \< 0.001).

# Part 2: Identifying Potential Confounders

## 2.1 Confounding

A **confounder** is a common cause of both the exposure and the outcome.

In our observational diabetes study, patient characteristics may
influence both which drug is prescribed and HbA1c at 12 months.

We can use a **directed acyclic graph (DAG)** to visualize these
relationships.

![DAG for our research question. Baseline HbA1c, age, eGFR and prior CVD
each have arrows to both the drug started and HbA1c at 12 months. A
thick arrow from drug started to HbA1c at 12 months is the effect of
interest.](../Images/Tutorial3_DAG.png)

## 2.2 Identifying Potential Confounders

In our diabetes study, several patient characteristics may influence
both treatment choice and HbA1c at 12 months.

**Question 1:** Using the baseline HbA1c example, complete the table
below. Explain how each variable might influence both drug choice and
HbA1c at 12 months, and consider why ignoring these differences could
lead to a misleading treatment comparison.

| Variable                         | Influence on drug choice                                         | Influence on HbA1c at 12 months                                                  |
|----------------------------------|------------------------------------------------------------------|----------------------------------------------------------------------------------|
| **Baseline HbA1c (Example)**     | Doctors may consider baseline HbA1c when selecting a medication. | Patients with higher baseline HbA1c may still have higher HbA1c after treatment. |
| **Age**                          |                                                                  |                                                                                  |
| **eGFR (kidney function)**       |                                                                  |                                                                                  |
| **Prior cardiovascular disease** |                                                                  |                                                                                  |

## 2.3 Beyond the Dataset

**Question 2:** Identify one other potential confounder not measured in
our dataset. Explain how it might influence both drug choice and HbA1c
at 12 months.

*Write your answer here.*

# Part 3: Visualize the Confounders

Based on the potential confounders identified in Part 2, let’s explore
how they relate to the **exposure (drug choice)** and **outcome (HbA1c
at 12 months)** using summary tables and plots.

## 3.1 Compare Patient Characteristics

A common first step in observational studies is to compare patient
characteristics between exposure groups.

# Continuous variables are commonly summarized using the **mean and standard deviation (SD)**:

- **Mean:** The average value of a variable.
- **Standard deviation (SD):** Describes how spread out the values are
  around the mean. (A larger SD indicates greater variability.)

``` r
diab %>%
  group_by(drug) %>%
  summarise(
    n = n(),
    mean_baseline_hba1c = mean(baseline_hba1c, na.rm = TRUE),
    sd_baseline_hba1c = sd(baseline_hba1c, na.rm = TRUE),
    mean_age = mean(age, na.rm = TRUE),
    sd_age = sd(age, na.rm = TRUE),
    mean_egfr = mean(egfr, na.rm = TRUE),
    sd_egfr = sd(egfr, na.rm = TRUE),
    percent_prior_cvd = mean(prior_cvd == "Yes", na.rm = TRUE) * 100
  )
```

    # A tibble: 2 × 9
      drug       n mean_baseline_hba1c sd_baseline_hba1c mean_age sd_age mean_egfr
      <fct>  <int>               <dbl>             <dbl>    <dbl>  <dbl>     <dbl>
    1 DPP-4i   230                8.18             0.843     64.2   10.7      77.7
    2 SGLT2i   270                8.35             0.831     60.6   10.4      81.7
    # ℹ 2 more variables: sd_egfr <dbl>, percent_prior_cvd <dbl>

# Categorical variables can be summarized using counts (n) and percentages (%).

- For example, `prior_cvd` indicates whether a patient has a history of
  cardiovascular disease (“Yes” or “No”).

``` r
diab %>%
  group_by(drug) %>%
  summarise(
    n_prior_cvd = sum(prior_cvd == "Yes", na.rm = TRUE),
    percent_prior_cvd = mean(prior_cvd == "Yes", na.rm = TRUE) * 100
  )
```

    # A tibble: 2 × 3
      drug   n_prior_cvd percent_prior_cvd
      <fct>        <int>             <dbl>
    1 DPP-4i          36              15.7
    2 SGLT2i          74              27.4

**Question 1:** Based on the table, which patient characteristics differ
between the SGLT2i and DPP-4i groups? Briefly describe the differences
using the mean values and percentages.

*Your answer*

**Question 2:** Compare the standard deviations of baseline HbA1c, age,
and eGFR between the two drug groups. What do these values tell you
about the variability of patient characteristics within each group?

*Your answer*

## 3.2 Visualizing Potential Confounders

Let’s explore how **baseline HbA1c (continuous)** and **prior
cardiovascular disease (categorical)** relate to drug choice and HbA1c
at 12 months.

### A. Baseline HbA1c vs. Drug Choice (Exposure)

A **boxplot** compares the distribution of baseline HbA1c between the
two drug groups.

``` r
ggplot(diab, aes(x = drug, y = baseline_hba1c)) +
  geom_boxplot(fill = "orange") +
  labs(
    x = "Drug started",
    y = "Baseline HbA1c (%)",
    title = "Baseline HbA1c by Drug Group"
  ) +
  theme_minimal()
```

![](Tutorial3_Confounding_files/figure-commonmark/unnamed-chunk-5-1.png)

**Interpretation:** Patients who started an SGLT2i generally had higher
baseline HbA1c than those who started a DPP-4i (8.35% vs. 8.18%),
suggesting an association between baseline HbA1c and drug choice.

### B. Prior CVD vs. Drug Choice (Exposure)

A **proportional stacked bar chart** compares the proportion of patients
with and without prior CVD across drug groups.

``` r
ggplot(diab, aes(x = drug, fill = prior_cvd)) +
  geom_bar(position = "fill") +
  labs(
    x = "Drug started",
    y = "Proportion of Patients",
    fill = "Prior CVD",
    title = "Prior CVD by Drug Group"
  ) +
  theme_minimal()
```

![](Tutorial3_Confounding_files/figure-commonmark/unnamed-chunk-6-1.png)

**Interpretation:** A higher proportion of patients in the SGLT2i group
had prior CVD compared with the DPP-4i group (27% vs. 16%), suggesting
an association between prior CVD and drug choice.

### C. Baseline HbA1c vs. HbA1c at 12 Months (Outcome)

A **scatterplot** shows the relationship between two continuous
variables.

``` r
ggplot(diab, aes(x = baseline_hba1c, y = hba1c_12m)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    x = "Baseline HbA1c (%)",
    y = "HbA1c at 12 Months (%)",
    title = "Baseline HbA1c vs. HbA1c at 12 Months"
  ) +
  theme_minimal()
```

    `geom_smooth()` using formula = 'y ~ x'

![](Tutorial3_Confounding_files/figure-commonmark/unnamed-chunk-7-1.png)

**Interpretation:** The scatterplot shows a positive relationship
between baseline HbA1c and HbA1c at 12 months. Patients with higher
baseline HbA1c tended to have higher HbA1c at 12 months.

## 3.3 Interpreting the Findings

From our plots, we observed that:

- Patients who started an SGLT2i generally had **higher baseline HbA1c**
  than those who started a DPP-4i.
- Higher baseline HbA1c was associated with **higher HbA1c at 12
  months**.

Because baseline HbA1c may influence both drug choice and HbA1c at 12
months, it is a **potential confounder**. Differences in baseline HbA1c
between the treatment groups could therefore distort the crude
association.

## 3.4 Your turn

**a)** Create a boxplot of `age` by drug group. Which group tends to be
older?

``` r
# Write your code here
```

*Write your answer here.*

**b)** Create a scatterplot of `age` (x-axis) versus `hba1c_12m`
(y-axis), adding a straight regression line. Based on both plots,
explain how age could be a potential confounder. (2–3 sentences)

``` r
# Write your code here
```

*Write your answer here.*

# Part 4: Adjusting for Confounders Using Regression

In Tutorial 2, we used **simple linear regression** to estimate the
crude association between drug choice and HbA1c at 12 months.

Now, we will use **multiple linear regression** to adjust for potential
confounders and compare the results.

## 4.1 Adjusted (Multiple) Linear Regression

To adjust for potential confounders, we add them to the regression
formula using `+`:

``` r
lm(outcome ~ exposure + confounder1 + confounder2, data = ...)
```

We can adjust for **age, baseline HbA1c, eGFR, and prior CVD**, which we
identified as potential confounders in Part 2.

``` r
model_adjusted <- lm(
  hba1c_12m ~ drug + age + baseline_hba1c + egfr + prior_cvd,
  data = diab
)

tidy(model_adjusted, conf.int = TRUE)
```

    # A tibble: 6 × 7
      term           estimate std.error statistic  p.value conf.low conf.high
      <chr>             <dbl>     <dbl>     <dbl>    <dbl>    <dbl>     <dbl>
    1 (Intercept)     1.79      0.390       4.59  5.63e- 6  1.02      2.56   
    2 drugSGLT2i     -0.357     0.0607     -5.87  7.78e- 9 -0.476    -0.237  
    3 age             0.00306   0.00310     0.987 3.24e- 1 -0.00303   0.00914
    4 baseline_hba1c  0.689     0.0351     19.7   5.56e-64  0.620     0.758  
    5 egfr           -0.00164   0.00195    -0.839 4.02e- 1 -0.00548   0.00220
    6 prior_cvdYes   -0.0708    0.0736     -0.963 3.36e- 1 -0.215     0.0737 

The coefficient for `drugSGLT2i` represents the **adjusted mean
difference in HbA1c at 12 months** between patients starting an SGLT2i
and those starting a DPP-4i, holding the other variables constant.

**Interpretation of the Adjusted Exposure Effect:**

After adjusting for age, baseline HbA1c, eGFR, and prior CVD, patients
who started an SGLT2i had a mean HbA1c at 12 months that was **0.36
percentage points lower** than those who started a DPP-4i (95% CI −0.48
to −0.24; p \< 0.001).

The association remained statistically significant because the 95%
confidence interval excludes 0 and the p-value is below 0.05.

## 4.2 Compare Crude and Adjusted Estimates

Next, let’s compare the **crude model (Model 1)** from Tutorial 2 with
our **adjusted model**.

### A. Numeric Comparison

The code below combines the exposure estimates from both models into one
table.

``` r
comparison <- bind_rows(
  "Crude" = tidy(model1, conf.int = TRUE),
  "Adjusted" = tidy(model_adjusted, conf.int = TRUE),
  .id = "model"
) %>%
  filter(term == "drugSGLT2i") %>%
  select(model, estimate, conf.low, conf.high, p.value)

comparison
```

    # A tibble: 2 × 5
      model    estimate conf.low conf.high       p.value
      <chr>       <dbl>    <dbl>     <dbl>         <dbl>
    1 Crude      -0.265   -0.418    -0.112 0.000735     
    2 Adjusted   -0.357   -0.476    -0.237 0.00000000778

### B. Visual Comparison

A **coefficient plot** displays each estimate as a point and its 95%
confidence interval as a horizontal line.

The dashed line at 0 represents **no difference** between the drug
groups.

``` r
ggplot(comparison, aes(x = estimate, y = model)) +
  geom_pointrange(aes(xmin = conf.low, xmax = conf.high)) +
  geom_vline(xintercept = 0, linetype = "dashed") +
  labs(
    x = "Mean Difference in HbA1c at 12 Months (%)",
    y = "Model",
    title = "Crude vs. Adjusted Association"
  ) +
  theme_minimal()
```

![](Tutorial3_Confounding_files/figure-commonmark/unnamed-chunk-13-1.png)

# Part 5: Interpreting the Results

Now that we have fitted crude and adjusted regression models, let’s
compare the results and consider what they mean.

## 5.1 Comparing Crude and Adjusted Estimates

**Question 1:** Compare the crude and adjusted estimates for SGLT2i
versus DPP-4i. Explain how adjustment changed the magnitude and
direction of the estimated association (toward or away from 0), and
whether the conclusion about statistical significance changed. Interpret
the 95% confidence intervals and p-values. (4–5 sentences)

*Write your answer here.*

## 5.2 Understanding Confounding

**Question 2:** Why is the adjusted model generally more appropriate
than the crude model for estimating the effect of drug choice on HbA1c
at 12 months in this observational study? (2–3 sentences)

*Write your answer here.*

# Part 6: Communicating Regression Results

In Part 4, we fitted an adjusted linear regression model to examine the
association between drug choice and HbA1c at 12 months.

In research, regression results are often presented in a
**publication-ready table** containing variable names, effect estimates,
95% confidence intervals, and p-values.

## 6.1 Extract Regression Results

We can use `tidy()` from the `broom` package to extract the regression
results, including 95% confidence intervals.

``` r
# Extract adjusted regression results
pub_table <- tidy(model_adjusted, conf.int = TRUE)

pub_table
```

    # A tibble: 6 × 7
      term           estimate std.error statistic  p.value conf.low conf.high
      <chr>             <dbl>     <dbl>     <dbl>    <dbl>    <dbl>     <dbl>
    1 (Intercept)     1.79      0.390       4.59  5.63e- 6  1.02      2.56   
    2 drugSGLT2i     -0.357     0.0607     -5.87  7.78e- 9 -0.476    -0.237  
    3 age             0.00306   0.00310     0.987 3.24e- 1 -0.00303   0.00914
    4 baseline_hba1c  0.689     0.0351     19.7   5.56e-64  0.620     0.758  
    5 egfr           -0.00164   0.00195    -0.839 4.02e- 1 -0.00548   0.00220
    6 prior_cvdYes   -0.0708    0.0736     -0.963 3.36e- 1 -0.215     0.0737 

## 6.2 Create a Publication-Ready Table

Next, we will make the table easier to read by adding descriptive
variable names, formatting confidence intervals, and rounding the
results.

``` r
# Remove the intercept
pub_table <- pub_table %>%
  filter(term != "(Intercept)")

# Create readable variable names
pub_table$Variable <- pub_table$term

pub_table$Variable[pub_table$term == "drugSGLT2i"] <- "SGLT2i (vs. DPP-4i)"
pub_table$Variable[pub_table$term == "age"] <- "Age (years)"
pub_table$Variable[pub_table$term == "baseline_hba1c"] <- "Baseline HbA1c (%)"
pub_table$Variable[pub_table$term == "egfr"] <- "eGFR"
pub_table$Variable[pub_table$term == "prior_cvdYes"] <- "Prior CVD (Yes vs. No)"

# Format regression estimates
pub_table$Estimate <- round(pub_table$estimate, 3)

# Format 95% confidence intervals
pub_table$CI <- paste0(
  "(", round(pub_table$conf.low, 3),
  ", ", round(pub_table$conf.high, 3), ")"
)

# Format p-values
pub_table$P_value <- ifelse(
  pub_table$p.value < 0.001,
  "< 0.001",
  sprintf("%.3f", pub_table$p.value)
)

# Select and rename columns
pub_table <- pub_table[, c("Variable", "Estimate", "CI", "P_value")]

colnames(pub_table) <- c("Variable", "Estimate", "95% CI", "P-value")

# Display the formatted table
knitr::kable(
  pub_table,
  caption = "Adjusted Linear Regression Results for HbA1c at 12 Months"
)
```

| Variable               | Estimate | 95% CI           | P-value  |
|:-----------------------|---------:|:-----------------|:---------|
| SGLT2i (vs. DPP-4i)    |   -0.357 | (-0.476, -0.237) | \< 0.001 |
| Age (years)            |    0.003 | (-0.003, 0.009)  | 0.324    |
| Baseline HbA1c (%)     |    0.689 | (0.62, 0.758)    | \< 0.001 |
| eGFR                   |   -0.002 | (-0.005, 0.002)  | 0.402    |
| Prior CVD (Yes vs. No) |   -0.071 | (-0.215, 0.074)  | 0.336    |

Adjusted Linear Regression Results for HbA1c at 12 Months

The final table presents the adjusted regression coefficients, 95%
confidence intervals, and p-values in a format suitable for a research
report.

**Note:** For linear regression, the coefficients represent mean
differences, with a null value of 0. For logistic regression, use
`tidy(model, conf.int = TRUE, exponentiate = TRUE)` to obtain odds
ratios, with a null value of 1.

# Part 7: Solutions to Practice Exercises

**2.2 Identifying Potential Confounders**

| Variable                               | Influence on drug choice                                                                                                     | Influence on HbA1c at 12 months                                                                                                  |
|----------------------------------------|------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------|
| **Baseline HbA1c**                     | Doctors may consider baseline HbA1c when selecting a medication.                                                             | Patients with higher baseline HbA1c may still have higher HbA1c after treatment.                                                 |
| **Age**                                | Age may influence drug selection due to differences in treatment risks and tolerability.                                     | Age may influence glycemic control and treatment response.                                                                       |
| **eGFR (kidney function)**             | Kidney function may influence drug selection due to differences in medication effectiveness and prescribing recommendations. | Kidney function may influence glucose regulation and HbA1c measurements.                                                         |
| **Prior cardiovascular disease (CVD)** | Patients with CVD may be more likely to receive an SGLT2 inhibitor because of its cardiovascular benefits.                   | Prior CVD may be associated with factors that influence glycemic control, such as diabetes severity and other health conditions. |

**Interpretation:** If these characteristics differ between treatment
groups, the crude association may partly reflect pre-existing patient
differences rather than the effect of the drug itself.

*Note: These are potential confounders. Whether each variable is a true
confounder depends on the underlying causal relationships.*

**2.3 Beyond the Dataset**

**Example: Diabetes duration**

- **Influence on drug choice:** Doctors may consider how long a patient
  has had diabetes when selecting additional treatment.
- **Influence on HbA1c:** Patients with longer diabetes duration may
  have more difficulty maintaining glycemic control.

Therefore, diabetes duration could be a **potential confounder** because
it may influence both treatment choice and HbA1c at 12 months.

Since diabetes duration is not measured in our dataset, we cannot
directly adjust for it. This illustrates the possibility of **unmeasured
confounding**.

**3.1 Compare Patient Characteristics**

Question 1 Compared with the DPP-4i group, patients who started an
SGLT2i had a **higher** baseline HbA1c (8.35% vs 8.18%), were
**younger** (60.6 vs 64.2 years), had **better** kidney function (eGFR
81.7 vs 77.7), and were **more likely** to have prior CVD (27% vs 16%).
The two groups were **not comparable** before they started the drug.

Question 2

The standard deviations of baseline HbA1c, age, and eGFR indicate how
much patient characteristics vary within each drug group. A larger SD
indicates greater variability, meaning patients have more widely spread
values around the mean. A smaller SD indicates that values are more
closely clustered around the mean. By comparing the SDs between the
SGLT2i and DPP-4i groups, we can identify which group has greater
variability in each characteristic.

**3.4 Your Turn**

**a) Age by Drug Group**

``` r
ggplot(diab, aes(x = drug, y = age)) +
  geom_boxplot(fill = "orange") +
  labs(
    x = "Drug started",
    y = "Age (years)",
    title = "Age by Drug Group"
  ) +
  theme_minimal()
```

![](Tutorial3_Confounding_files/figure-commonmark/unnamed-chunk-16-1.png)

**Answer:** Patients in the DPP-4i group tended to be older than those
in the SGLT2i group (mean age 64.2 vs. 60.6 years).

**b) Age vs. HbA1c at 12 Months**

``` r
ggplot(diab, aes(x = age, y = hba1c_12m)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    x = "Age (years)",
    y = "HbA1c at 12 Months (%)",
    title = "Age vs. HbA1c at 12 Months"
  ) +
  theme_minimal()
```

    `geom_smooth()` using formula = 'y ~ x'

![](Tutorial3_Confounding_files/figure-commonmark/unnamed-chunk-17-1.png)

**Answer:** Patients in the DPP-4i group tended to be older, indicating
an association between age and drug choice. If the scatterplot also
shows an association between age and HbA1c at 12 months, this would
support the possibility that age is a confounder. Differences in age
between treatment groups could therefore influence the crude association
between drug choice and HbA1c outcomes.

**5.1 Comparing Crude and Adjusted Estimates**

**Question 1:** The crude estimate was −0.27 percentage points (95% CI
−0.42 to −0.11), while the adjusted estimate was −0.36 percentage points
(95% CI −0.48 to −0.24). After adjustment, the estimate moved further
away from zero, suggesting that the crude model may have underestimated
the negative association between SGLT2i use and HbA1c at 12 months. Both
associations were statistically significant (p \< 0.001), as their 95%
confidence intervals excluded zero. Therefore, adjustment changed the
magnitude of the association but not the conclusion about statistical
significance.

**5.2 Understanding Confounding**

**Question 2** The adjusted model accounts for potential confounders,
including age, baseline HbA1c, eGFR, and prior CVD, which may influence
both drug choice and HbA1c outcomes. This helps reduce confounding and
provides a more appropriate estimate of the association between
treatment and HbA1c at 12 months. However, unmeasured confounding may
still affect the results.

**6.3 Suggested Answer**

The tables suggest that patients aged 65 or older were more likely to
receive a DPP-4i, while younger patients were more likely to receive an
SGLT2i. This indicates that age may influence drug choice, supporting
one of the relationships needed for age to be a potential confounder.

# Wrap-Up

Key messages:

- **A confounder is a common cause of the exposure and the outcome.** We
  identify confounders with causal reasoning (a DAG), not by whether an
  estimate changes or by a p-value.
- **Adjusting** for confounders (in regression, or by stratifying and
  pooling with Mantel–Haenszel) **closes** the confounding paths. The
  difference between the crude and adjusted estimates **shows** how much
  confounding there was in that dataset.
- Confounding can push an estimate **toward or away from** the null. In
  our data, age pushed it one way and baseline HbA1c the other.
- **CIs and p-values describe chance, not bias.** A statistically
  significant crude estimate can still be confounded.
