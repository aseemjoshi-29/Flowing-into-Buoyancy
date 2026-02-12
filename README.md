# R Code: Flowing into Buoyancy?

This repository contains the R code used for the statistical analysis in the paper:
**"Flowing into Buoyancy? Investigating the Predictive Relationship Between Flow Proneness and Academic Buoyancy among University Students in India"** by Aseem Joshi

## - [Project Overview](#-project-overview)
## - [Key Variables & Measures](#-key-variables--measures)
## - [Analysis Overview](#-analysis-overview)
## - [How to Use](#-how-to-use)
## - [Software & R Packages](#-software--r-packages)

---

## 🧭 Project Overview

This study investigates whether **Flow Proneness** can predict **Academic Buoyancy** in university students, even after controlling for established predictors like **Grit** and **Perceived Social Support (PSS)**.

The analysis is based on a sample of 137 student responses from all over India. The key findings show that students with Higher Academic Buoyancy have higher levels of Flow Proneness, especially with regards to Explicit Goals, Immediate Feedback, Concentration and Enjoyment. Further, Grit and Domain-Specific Flow Proneness in Work are valid predictors of Academic Buoyancy. Perceived Social Support as well as FP-Maintenance and FP-Leisure did not account for significant variation in Academic Buoyancy.

---

## 📊 Key Variables & Measures

* **Criterion (Outcome):**
    * **Academic Buoyancy:** Measured using the Academic Buoyancy Subscale (ABS).
* **Predictors:**
    * **Flow Proneness (Hypothesized):** Measured using the Swedish Flow Proneness Scale (SFPQ).
    * **Grit (Control):** Measured using the Triarchic Model of Grit Scale (TMGS).
    * **Perceived Social Support (Control):** Measured using the Multidimensional Scale of Perceived Social Support (MSPSS).

---

## 📈 Analysis Overview

The script performs the following statistical procedures as described in the paper:

1.  **Descriptive Statistics:** Calculates means, standard deviations, and confidence intervals for all primary variables and subscales.
2.  **T-Test:**
    * A median split is performed on the Academic Buoyancy (ABS) scores to create "High" and "Low" buoyancy groups.
    * A **Welsh's T-Test** is conducted to compare the mean Flow Proneness (SFPQ) scores between these two groups.
    * As Post-Hoc Analysis, High & Low Buoyancy groups are compared on all SFPQ dimensions.
3.  **Regression Assumption Checks:**
    * **Independence of Residuals:** Checked using the Durbin-Watson Test.
    * **Multicollinearity:** Assessed using the Variance Inflation Factor (VIF).
    * **Outliers & Influential Cases:** Assessed using standardized residuals, Cook's distance, and leverage.
4.  **Hierarchical Multiple Regression (HMR):**
    * A three-step regression model is built with Academic Buoyancy as the criterion variable.
    * **Step 1:** Enters control predictors: `Grit` + `Perceived Social Support`.
    * **Step 2:** Adds the hypothesized predictor: `Flow Proneness`.
    * **Step 3 (Post Hoc):** Substitutes Total Flow Proneness scores with 3 subscales / domains: `FP-Work, FP-Maintenance and FP-Leisure`

---

# ***🚀 How to Use***
1. Clone or download this repository.
2. Load the dataset (e.g., data.csv) into your R environment. Ensure the file path in the script matches the location of your data.
3. Install the required packages (see list below).
4. Run the 1_data_tidying, 2_descriptive_statistics and 3_inferential_statistics script to execute the full analysis, from descriptive statistics to the final regression model and plots.

---

## 📦 Software & R Packages

The analysis was conducted using **R** (via RStudio). The following packages are required to replicate the analysis:

* `stats` (for descriptive statistics)
* `ggplot2` (For data visualization)
* `Hmisc`
* `correlation` & `corrmatrix` (for correlations of all variables)
* `pastecs` 
* `car` (For regression diagnostics like VIF)
* `boot`
* `QuantPsyc` (For HMR)
* `WRS`
* `tidyverse`
* `apaTables`
* `rempsyc` (tables)

You can install all necessary packages by running the following command in your R console:

```r
install.packages(c("ggplot2", "Hmisc", "correlation", "pastecs", "car", "boot", "QuantPsyc", "WRS", "tidyverse", "apaTables", "corrmatrix"))
