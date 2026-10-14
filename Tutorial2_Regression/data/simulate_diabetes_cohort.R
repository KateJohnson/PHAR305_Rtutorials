# =============================================================================
# simulate_diabetes_cohort.R
#
# STUDENTS: YOU DO NOT NEED TO RUN THIS FILE.
# The dataset diabetes_cohort.csv is already in this folder and is ready to use.
# This script is included only to show how the simulated data were created.
# Running it would overwrite diabetes_cohort.csv (with identical data).
#
# What it does:
#   Simulates an observational cohort of 500 adults with type 2 diabetes who
#   add either an SGLT2 inhibitor (SGLT2i) or a DPP-4 inhibitor (DPP-4i) to
#   metformin. The data are made up and do not come from real patients.
#
# Confounding is built in on purpose (for Tutorial 3): doctors are more likely
# to prescribe an SGLT2i to patients with prior cardiovascular disease, higher
# baseline HbA1c, better kidney function, and younger age.
#
# To re-run (instructors only): open PHAR305_Rtutorials.Rproj so the working
# folder is the project folder, then click Source.
# =============================================================================

set.seed(305)  # makes the random numbers the same every time
n <- 500       # number of patients

# --- Patient characteristics at the start of treatment -----------------------
age <- round(pmin(pmax(rnorm(n, 62, 10), 35), 88))  # years, limited to 35-88
sex <- sample(c("Female", "Male"), n, replace = TRUE, prob = c(0.45, 0.55))
baseline_hba1c <- round(pmin(pmax(rnorm(n, 8.3, 0.9), 6.8), 11.5), 1)  # %
egfr <- round(pmin(pmax(rnorm(n, 80 - 0.6 * (age - 62), 15), 30), 120))  # falls with age
prior_cvd <- rbinom(n, 1, plogis(-1.3 + 0.05 * (age - 62)))  # more common with age

# --- Which drug each patient started (the exposure) --------------------------
# Not randomized: the probability of SGLT2i depends on the characteristics above.
p_sglt2 <- plogis(-0.1 + 1.0 * prior_cvd + 0.35 * (baseline_hba1c - 8.3) +
                  0.02 * (egfr - 80) - 0.02 * (age - 62))
sglt2 <- rbinom(n, 1, p_sglt2)
drug <- ifelse(sglt2 == 1, "SGLT2i", "DPP-4i")

# --- Main outcome: HbA1c at 12 months (continuous; linear regression) --------
# True adjusted effect of SGLT2i vs DPP-4i: -0.45 percentage points.
hba1c_12m <- round(1.6 + 0.72 * baseline_hba1c - 0.45 * sglt2 +
                   0.005 * (age - 62) + rnorm(n, 0, 0.65), 1)

# --- Supplemental outcome: genital infections (count; Poisson regression) ----
# Follow-up time varies between 6 months and 3 years.
# True rate ratio for SGLT2i vs DPP-4i: 2.8.
followup_years <- round(runif(n, 0.5, 3), 2)
rate <- exp(log(0.06) + log(2.8) * sglt2 + 0.5 * (sex == "Female") +
            0.2 * (baseline_hba1c - 8.3))
genital_infections <- rpois(n, rate * followup_years)

# --- Combine into one dataset and save ---------------------------------------
diabetes_cohort <- data.frame(
  patient_id = sprintf("D%03d", 1:n),
  drug, age, sex, baseline_hba1c, egfr,
  prior_cvd = ifelse(prior_cvd == 1, "Yes", "No"),
  hba1c_12m, followup_years, genital_infections
)
diabetes_cohort <- diabetes_cohort[sample(n), ]  # shuffle the row order

write.csv(diabetes_cohort, "Tutorial2_Regression/data/diabetes_cohort.csv",
          row.names = FALSE)
