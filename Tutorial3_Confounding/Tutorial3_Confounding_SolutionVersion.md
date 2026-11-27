# Tutorial 3: Regression Modeling: Adjusting for Confounding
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

1.  Define a confounder and use a DAG to identify potential confounders
    for the research question.
2.  Compare potential confounders between treatment groups using summary
    tables and plots.
3.  Adjust for confounders using multiple linear regression, and compare
    the crude and adjusted estimates.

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
at 12 months that was 0.27 percentage points lower than patients who
started a DPP-4i (95% CI −0.42 to −0.11; p \< 0.001).

# Part 2: Identifying Potential Confounders

## 2.1 Confounding

A confounder is a common cause of both the exposure and the outcome.

In our observational diabetes study, there are many variables that may
influence both which drug is prescribed and HbA1c at 12 months.

We can use a directed acyclic graph (DAG) to visualize these
relationships.

DAG for our research question. Baseline HbA1c, age, eGFR and prior CVD
each have arrows to both the drug started and HbA1c at 12 months. A
thick arrow from drug started to HbA1c at 12 months is the effect of
interest.

## 2.2 Identifying Potential Confounders

In our diabetes study, several patient characteristics may influence
both treatment choice and HbA1c at 12 months.

**Question 1:** Using the prior cardiovascular disease example, complete
the table below. Explain how each variable might influence both drug
choice and HbA1c at 12 months, and consider why ignoring these
differences could lead to a misleading treatment comparison.

| Variable | Influence on drug choice | Influence on HbA1c at 12 months |
|----|----|----|
| Prior cardiovascular disease (Example) | Doctors may prefer an SGLT2i for patients with prior CVD because of its cardiovascular benefits. | Prior CVD may reflect more advanced disease and other health conditions that affect glycemic control. |
| Age | Doctors may consider a patient’s age, frailty, and risk of adverse effects when selecting a drug. | Age may influence glycemic control through differences in insulin sensitivity, disease progression, and other health conditions. |
| eGFR (kidney function) | Doctors may consider kidney function when selecting a drug because renal function influences drug eligibility, dosing, and effectiveness. | Kidney function may influence glycemic control through changes in glucose metabolism and medication effectiveness. |
| Baseline HbA1c | Doctors may select a drug based on the patient’s initial HbA1c and the amount of glucose lowering required. | Patients with higher baseline HbA1c may be more likely to have higher HbA1c at 12 months. |

## 2.3 Beyond the Dataset

**Question 2:** Identify one other potential confounder not measured in
our dataset. Explain how it might influence both drug choice and HbA1c
at 12 months.

**Answer:** Duration of diabetes is another potential confounder.
Patients with a longer duration of diabetes may receive different
medications because of disease progression or previous treatment
history. A longer duration of diabetes may also be associated with
poorer glycemic control due to declining pancreatic beta-cell function,
potentially influencing HbA1c at 12 months.

# Part 3: Explore the Potential Confounders

Based on the potential confounders identified in Part 2, let’s explore
how they relate to the exposure (drug choice) and outcome (HbA1c at 12
months) using summary tables and plots.

## 3.1 Compare Patient Characteristics

A common first step in observational studies is to compare patient
characteristics between exposure groups. As in Tutorial 2, we summarize
continuous variables with the mean and SD:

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
    sd_egfr = sd(egfr, na.rm = TRUE)
  )
```

    # A tibble: 2 × 8
      drug       n mean_baseline_hba1c sd_baseline_hba1c mean_age sd_age mean_egfr
      <fct>  <int>               <dbl>             <dbl>    <dbl>  <dbl>     <dbl>
    1 DPP-4i   230                8.18             0.843     64.2   10.7      77.7
    2 SGLT2i   270                8.35             0.831     60.6   10.4      81.7
    # ℹ 1 more variable: sd_egfr <dbl>

and categorical variables, such as prior_cvd, with counts (n) and
percentages (%):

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

**Question:** Based on the tables, which patient characteristics differ
between the SGLT2i and DPP-4i groups? Briefly describe the differences
using the mean values and percentages.

**Hint:** This comparison is useful for evaluating the magnitude of
differences between groups, but it can also be misleading, especially if
relying on p-values. Each comparison looks at a single univariate
association, and p-values are dependent on sample size. Whether a
variable should be treated as a confounder should be justified
conceptually, based on the wider body of evidence (as in our DAG),
rather than on differences observed in a single dataset.

**Answer:** Compared with patients who started a DPP-4i, patients who
started an SGLT2i:

- Had a slightly higher mean baseline HbA1c (8.35% vs. 8.18%).
- Were younger on average (60.6 vs. 64.2 years).
- Had a higher mean eGFR (81.7 vs. 77.7 mL/min/1.73 m²).
- Had a higher proportion of prior cardiovascular disease (27.4%
  vs. 15.7%).

These differences suggest that the two treatment groups had different
baseline characteristics, which may contribute to confounding in the
crude comparison.

## 3.2 Visualizing Potential Confounders

Let’s explore how **age (continuous)** and **prior cardiovascular
disease (categorical)** relate to drug choice and HbA1c at 12 months.

Before creating our plots, let’s create a folder called `plot` to store
our visualizations.

``` r
dir.create("plot", showWarnings = FALSE)
```

We will use `ggsave()` to save each plot as an image file.

### A. Age vs. Drug Choice (Exposure)

A **boxplot** compares the distribution of age between the two drug
groups.

``` r
plot_age_drug <- ggplot(diab, aes(x = drug, y = age)) +
  geom_boxplot(fill = "orange") +
  labs(
    x = "Drug started",
    y = "Age (years)",
    title = "Age by Drug Group"
  ) +
  theme_minimal()

plot_age_drug
```

![](Tutorial3_Confounding_SolutionVersion_files/figure-commonmark/unnamed-chunk-6-1.png)

``` r
ggsave(
  filename = "plot/age_by_drug.png",
  plot = plot_age_drug,
  width = 7,
  height = 5,
  dpi = 300
)
```

**Practice Exercise:**

Based on the boxplot, compare the distribution of age between the two
drug groups. What does this suggest about the relationship between age
and drug choice?

**Answer:** Patients who initiated an SGLT2i were generally younger than
those who initiated a DPP-4i, although the age distributions overlapped
substantially. The mean age was 60.6 years in the SGLT2i group and 64.2
years in the DPP-4i group, as reported in Section 3.1. These findings
suggest that age was associated with treatment choice.

### B. Prior CVD vs. Drug Choice (Exposure)

A **proportional stacked bar chart** compares the proportion of patients
with and without prior CVD across drug groups.

``` r
plot_cvd_drug <- ggplot(diab, aes(x = drug, fill = prior_cvd)) +
  geom_bar(position = "fill") +
  labs(
    x = "Drug started",
    y = "Proportion of Patients",
    fill = "Prior CVD",
    title = "Prior CVD by Drug Group"
  ) +
  theme_minimal()

plot_cvd_drug
```

![](Tutorial3_Confounding_SolutionVersion_files/figure-commonmark/unnamed-chunk-7-1.png)

``` r
ggsave(
  filename = "plot/prior_cvd_by_drug.png",
  plot = plot_cvd_drug,
  width = 7,
  height = 5,
  dpi = 300
)
```

**Practice Exercise:**

Which drug group has a higher proportion of patients with prior CVD?
What does this suggest about the relationship between prior CVD and drug
choice?

**Answer:** The proportion of patients with prior CVD was higher among
SGLT2i initiators than among DPP-4i initiators (27.4% vs. 15.7%). This
difference suggests an association between a history of CVD and
treatment choice.

### C. Age vs. HbA1c at 12 Months (Outcome)

A **scatterplot** shows the relationship between two continuous
variables.

``` r
plot_age_hba1c <- ggplot(diab, aes(x = age, y = hba1c_12m)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    x = "Age (years)",
    y = "HbA1c at 12 Months (%)",
    title = "Age vs. HbA1c at 12 Months"
  ) +
  theme_minimal()

plot_age_hba1c
```

    `geom_smooth()` using formula = 'y ~ x'

![](Tutorial3_Confounding_SolutionVersion_files/figure-commonmark/unnamed-chunk-8-1.png)

``` r
ggsave(
  filename = "plot/age_vs_hba1c.png",
  plot = plot_age_hba1c,
  width = 7,
  height = 5,
  dpi = 300
)
```

    `geom_smooth()` using formula = 'y ~ x'

**Practice Exercise:**

Describe the direction and strength of the relationship between age and
HbA1c at 12 months. What does the fitted regression line suggest?

**Answer:** The scatterplot suggests a weak positive association between
age and HbA1c at 12 months. The positive slope of the fitted regression
line indicates that older age was associated with higher HbA1c at 12
months. However, substantial variability in HbA1c was observed across
ages.

### D. Prior CVD vs. HbA1c at 12 Months (Outcome)

A **boxplot** compares HbA1c at 12 months between patients with and
without prior CVD.

``` r
plot_cvd_hba1c <- ggplot(diab, aes(x = prior_cvd, y = hba1c_12m)) +
  geom_boxplot(fill = "orange") +
  labs(
    x = "Prior CVD",
    y = "HbA1c at 12 Months (%)",
    title = "HbA1c at 12 Months by Prior CVD"
  ) +
  theme_minimal()

plot_cvd_hba1c
```

![](Tutorial3_Confounding_SolutionVersion_files/figure-commonmark/unnamed-chunk-9-1.png)

``` r
ggsave(
  filename = "plot/hba1c_by_prior_cvd.png",
  plot = plot_cvd_hba1c,
  width = 7,
  height = 5,
  dpi = 300
)
```

**Practice Exercise:**

Compare HbA1c at 12 months between patients with and without prior CVD.
What does this suggest about the relationship between prior CVD and the
outcome?

**Answer:** Patients with prior CVD had a lower median HbA1c at 12
months than those without prior CVD (approximately 7.1% vs. 7.3%).
Although the distributions overlapped substantially, the observed
difference suggests that prior CVD was associated with lower HbA1c at 12
months.

## 3.3 Interpreting the Findings

We have now visualized the relationships between two potential
confounders, the exposure, and the outcome.

Recall that a potential confounder:

- Is associated with the exposure.
- Influences or is associated with the outcome.
- Is not an intermediate variable on the causal pathway between the
  exposure and the outcome.

**Practice Exercise:**

Based on the four plots above, explain why age and prior CVD may be
potential confounders of the association between drug choice and HbA1c
at 12 months. (3–4 sentences)

**Answer:** Age was associated with both treatment choice and HbA1c at
12 months, with SGLT2i initiators being generally younger and older age
being associated with higher HbA1c. Similarly, prior CVD was more
prevalent among SGLT2i initiators and was associated with lower HbA1c at
12 months. Both characteristics preceded treatment initiation and, based
on the hypothesized causal relationships in our DAG, were not
intermediates on the causal pathway between the exposure and outcome.
These findings, together with causal reasoning, support the
consideration of age and prior CVD as potential confounders.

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

We can adjust for **age, eGFR, and prior CVD**, which we identified as
potential confounders in Part 2.

``` r
model_adjusted <- lm(
  hba1c_12m ~ drug + age + egfr + prior_cvd,
  data = diab
)

tidy(model_adjusted, conf.int = TRUE)
```

    # A tibble: 5 × 7
      term          estimate std.error statistic  p.value conf.low conf.high
      <chr>            <dbl>     <dbl>     <dbl>    <dbl>    <dbl>     <dbl>
    1 (Intercept)   6.87       0.390      17.6   2.12e-54  6.11      7.64   
    2 drugSGLT2i   -0.211      0.0804     -2.63  8.80e- 3 -0.369    -0.0535 
    3 age           0.00921    0.00411     2.24  2.54e- 2  0.00114   0.0173 
    4 egfr          0.000674   0.00260     0.259 7.96e- 1 -0.00444   0.00579
    5 prior_cvdYes -0.198      0.0977     -2.03  4.28e- 2 -0.390    -0.00646

The coefficient for `drugSGLT2i` represents the **adjusted mean
difference in HbA1c at 12 months** between patients starting an SGLT2i
and those starting a DPP-4i, holding the other variables constant.

**Practice Exercise:**

Interpret the coefficient for `drugSGLT2i` from the adjusted model. In
your interpretation, include:

- The magnitude and direction of the adjusted mean difference.
- The 95% confidence interval.
- The p-value and statistical significance.
- The variables adjusted for in the model.

**Answer:** After adjusting for age, eGFR, and prior CVD, patients who
started an SGLT2i had a mean HbA1c at 12 months that was 0.21 percentage
points lower than those who started a DPP-4i (95% CI −0.37 to −0.05; p =
0.009). The 95% confidence interval suggests that the adjusted mean
difference is compatible with a reduction of approximately 0.05 to 0.37
percentage points. The association was statistically significant because
the confidence interval excludes 0 and the p-value is below 0.05.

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
      model    estimate conf.low conf.high  p.value
      <chr>       <dbl>    <dbl>     <dbl>    <dbl>
    1 Crude      -0.265   -0.418   -0.112  0.000735
    2 Adjusted   -0.211   -0.369   -0.0535 0.00880 

### B. Visual Comparison

A **coefficient plot** displays each estimate as a point and its 95%
confidence interval as a horizontal line.

The dashed line at 0 represents **no difference** between the drug
groups.

``` r
plot_comparison <- ggplot(comparison, aes(x = estimate, y = model)) +
  geom_pointrange(aes(xmin = conf.low, xmax = conf.high)) +
  geom_vline(xintercept = 0, linetype = "dashed") +
  labs(
    x = "Mean Difference in HbA1c at 12 Months (percentage points)",
    y = "Model",
    title = "Crude vs. Adjusted Association"
  ) +
  theme_minimal()

plot_comparison
```

![](Tutorial3_Confounding_SolutionVersion_files/figure-commonmark/unnamed-chunk-13-1.png)

``` r
ggsave(
  filename = "plot/crude_vs_adjusted.png",
  plot = plot_comparison,
  width = 7,
  height = 5,
  dpi = 300
)
```

**Practice Exercise:**

Based on the coefficient plot, which estimate is closer to the dashed
line at 0? Do either of the 95% confidence intervals cross 0? What does
this tell you about the statistical significance of each association?

**Answer:** The adjusted estimate (−0.21 percentage points) was closer
to the null value of 0 than the crude estimate (−0.27 percentage
points), indicating that adjustment attenuated the magnitude of the
observed association. Neither of the 95% confidence intervals included
the null value. Therefore, both the crude and adjusted associations
remained statistically significant at the 0.05 significance level.

# Part 5: Interpreting the Results

Now that we have fitted crude and adjusted regression models, let’s
compare the results and consider what they mean.

## 5.1 Comparing Crude and Adjusted Estimates

**Question 1:** Compare the crude and adjusted estimates for SGLT2i
versus DPP-4i. Explain whether adjustment changed the magnitude of the
estimated association (toward or away from 0), whether its direction
changed, and whether the conclusion about statistical significance
changed.

Interpret the 95% confidence intervals and p-values. (4–5 sentences)

**Answer:** In the crude model, SGLT2i initiation was associated with a
0.27 percentage-point lower mean HbA1c at 12 months compared with DPP-4i
initiation (95% CI: −0.42 to −0.11; p \< 0.001). After adjustment for
age, eGFR, and prior CVD, the estimated mean difference was attenuated
to −0.21 percentage points (95% CI: −0.37 to −0.05; p = 0.009). The
estimate moved toward the null, suggesting that confounding by these
patient characteristics may have partly accounted for the crude
association. However, the direction of the association remained
negative. Both the crude and adjusted associations were statistically
significant, as their 95% confidence intervals excluded the null value
and their p-values were below 0.05.

## 5.2 Understanding Confounding

**Question 2:** Why is the adjusted model generally more appropriate
than the crude model for estimating the association between drug choice
and HbA1c at 12 months in this observational study? (2–3 sentences)

**Answer:** In observational studies, treatment allocation is not
randomized, and differences in baseline patient characteristics may
introduce confounding in the estimated exposure–outcome association. The
adjusted model accounts for potential confounding by age, eGFR, and
prior CVD, providing an estimate that is less susceptible to confounding
by these variables. However, residual confounding may remain due to
unmeasured confounders, incomplete adjustment, or the omission of other
measured potential confounders, such as baseline HbA1c.

# Wrap-Up

Key messages:

- A confounder is a common cause of the exposure and the outcome. We
  identify confounders with causal reasoning (a DAG), not by whether an
  estimate changes or by a p-value.
- Adjusting for confounders in regression closes the confounding paths.
  The difference between the crude and adjusted estimates **may
  reflect** confounding by the variables included in the adjusted model.
- Confounding can push an estimate toward or away from the null. In our
  data, adjusting for age, eGFR, and prior CVD moved the estimate toward
  the null (from −0.27 to −0.21).
- CIs and p-values describe chance, not bias. A statistically
  significant crude estimate can still be confounded.
