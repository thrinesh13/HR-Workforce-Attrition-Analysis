# 👥 HR Workforce Attrition Analysis

A workforce analytics project that uses SQL and statistical analysis to find why employees leave, which employees are at risk of leaving next, and where HR should act first to retain its strongest performers.

---

## 📌 Project Overview

**ML Technologies**, a technology company with 10 departments and over 10,000 current and former employees, faces high employee turnover, including the loss of some of its strongest performers. HR has been asked to reduce attrition by identifying employees at risk of leaving (churn risk) and recommending targeted retention strategies.

This project follows an end-to-end analytics workflow: loading HR records into PostgreSQL, profiling and cleaning the data in Python, analyzing attrition with SQL, confirming the drivers with hypothesis testing, and segmenting leavers to flag current employees at risk. The goal is to turn workforce data into clear, prioritized retention actions.

**Key business questions**

1. **Attrition Overview:** What is the overall attrition rate, and how many high-performing employees are leaving?
2. **Attrition Drivers:** Which factors (job satisfaction, workload, performance, tenure, compensation, career growth) are most strongly associated with turnover?
3. **Leaver Segmentation:** What distinct segments do former employees fall into, and what defines each one?
4. **Churn Risk:** Which current employees share the characteristics of past leavers?
5. **Retention Priorities:** Which segments and factors should HR prioritize to reduce turnover and retain high performers?

---

## 🧰 Tech Stack

* **Database:** PostgreSQL (pgAdmin)
* **Languages:** SQL, Python
* **Libraries:** pandas, SciPy, Matplotlib, SQLAlchemy, JupySQL
* **Environment:** Jupyter Notebook

---

## 🔄 Workflow Summary

### 1. Data Collection

* Source: [Human Resources Analytics](https://www.kaggle.com/datasets/mfaisalqureshi/hr-analytics-and-job-prediction) dataset on Kaggle.
* One row per employee with 10 attributes: satisfaction level, last evaluation, number of projects, average monthly hours, tenure, work accident, promotion in the last 5 years, department, salary band and attrition flag.
* Loaded into a PostgreSQL `raw` schema with typed columns and a surrogate row key, since the source has no employee ID.

### 2. Data Profiling & Quality Assessment

* Checked structure, data types, cardinality, missing values and value ranges with descriptive statistics.
* Found **3,007 exact duplicate records (20% of the file)**, no missing values, inconsistent department labels and salary stored as unordered text.

### 3. Data Cleaning & Transformation

* Removed duplicates, leaving **11,987 unique employee records**.
* Added a surrogate key, standardized department and salary labels, and added an ordinal salary rank.
* Grouped continuous measures (hours, satisfaction, evaluation, tenure) into bands for group comparisons.

### 4. Data Loading & Validation

* Loaded the cleaned data into a PostgreSQL `clean` schema.
* Reconciled raw to clean: 14,994 records minus 3,007 duplicates = 11,987. Removing duplicates lowers attrition from **23.81% to 16.61%**, so keeping them would overstate attrition by 7 points.

### 5. Attrition KPIs & Driver Analysis

* Defined the KPIs: **attrition rate**, **high performer** (evaluation of 0.80 or higher) and **regretted attrition** (high performers who left).
* Calculated the attrition rate and lift vs the company rate for every group across 9 factors, using SQL CTEs, window functions and filtered aggregates.

### 6. Hypothesis Testing & Statistical Significance

* Ran a **chi-square test of independence** for each factor.
* Used **Cramér's V** to rank factors by strength, since a large sample makes almost every factor significant.

### 7. Employee Segmentation & Churn Risk

* Found where leavers cluster on satisfaction and evaluation, then refined each cluster with the key drivers to build segment rules in SQL.
* Applied the rules to current employees to flag those matching a leaver profile, and split them by high-performer status to set priorities.

---

## 📈 Key Findings

* **16.6% attrition** (1,991 of 11,987 employees), and **half of all leavers are high performers** (988, 49.6%). High performers leave at 22.0%, above the company rate.
* **Workload, satisfaction and tenure are the key drivers.** All 9 factors are significant (p < 0.05), but department and promotion have a negligible effect.

| Factor | Cramér's V | Pattern |
|---|---|---|
| Number of projects | 0.56 (large) | 54.2% attrition on 2 projects, 1.1% on 3, and all 145 employees on 7 projects left |
| Satisfaction | 0.37 (medium) | 55.4% attrition below 0.20, falling to 6.5% at 0.60 to 0.79 |
| Tenure | 0.33 (medium) | Peaks at 5 years (45.4%); none of the 282 employees with 7+ years left |
| Evaluation | 0.25 | High at both extremes: 24.1% under 0.60 and 22.0% at 0.80+, vs 3.3% in between |
| Monthly hours | 0.24 | High at both extremes: 26.1% under 150 hours and 29.0% at 250+ |
| Salary | 0.12 | Low salary 20.5% vs high salary 4.8% |
| Department, promotion | 0.04 | Negligible |

* **Three leaver segments account for 88.5% of leavers.** All other employees leave at just 2.3%.

| Segment | Employees | Attrition rate | Share of leavers | Profile |
|---|---|---|---|---|
| Under-utilized | 997 | 83.6% | 41.8% | Low evaluation (0.51), 2 projects, 148 hours a month |
| Tenured high performers | 624 | 79.0% | 24.8% | Satisfied and top-rated at 5 to 6 years, but only 0.5% promoted |
| Burned out | 592 | 73.6% | 21.9% | Top-rated (0.89) but very unhappy (0.12), 5.7 projects, 257 hours a month |

* **451 current employees (4.5%) match a leaver profile, and 287 of them are high performers.** These are regretted-attrition risks and the first priority.

---

## 💡 Recommendations

| Priority | Segment | At risk | Action |
|---|---|---|---|
| 1 | Burned out | 156 | Flag anyone on 6+ projects or 250+ hours a month for a workload review |
| 2 | Tenured high performers | 131 | Career and promotion review for high performers by year 4 |
| 3 | Under-utilized | 164 | Move to 3 to 4 projects, using work rebalanced from overloaded staff |

* **Run retention programs company-wide, not by department,** since department has a negligible effect (V = 0.04).
* **Track quarterly:** attrition rate, regretted attrition and employees at risk.

---

## 📁 Project Structure

```
HR-Workforce-Attrition-Analysis/
│── data/raw/employee_attrition.csv
│── create_raw_employee_table.sql
│── employee_attrition_analysis.ipynb
│── requirements.txt
│── README.md
```

---

## ⚠️ Limitations

* No dates or reasons for leaving, so trends cannot be tracked and resignations cannot be separated from terminations.
* Segment rules were built from the same data they describe and should be tested on new leavers before targeting employees.
* High performer is defined as an evaluation of 0.80 or higher; a different threshold would change the regretted-attrition figures.
* Results show associations, not causes.

---

## 🚀 Future Improvements

* Add hire and exit dates to track attrition trends over time and apply survival analysis (time to attrition).
* Fit a logistic regression model to score each employee's churn risk and quantify each driver's effect with odds ratios.
* Validate the segment rules on a new period of leavers before using them operationally.
* Build a Power BI dashboard to monitor attrition rate, regretted attrition and employees at risk each quarter.

---

## 🧑‍💻 Author

**[Thrinesh](https://github.com/thrinesh13)**, Data Analyst
