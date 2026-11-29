# 👥 HR Workforce Attrition Analysis

A diagnostic HR analytics project that turns workforce data into actionable insights, using SQL and statistical analysis to identify the key drivers of attrition, flag employees at churn risk, and recommend which retention strategies HR should prioritize.

---

## 📌 Project Overview

A technology company with 10 departments and nearly 12,000 current and former employees is facing high attrition, including the loss of its strongest performers. Each departure costs the company experience, knowledge and productivity, and the loss is greatest when top performers leave. This project analyzes its HR records to answer:

1. What is the attrition rate, and how many high performers are leaving?
2. Which factors are most strongly associated with attrition?
3. Which leaver segments account for most of the attrition?
4. Which current employees are at risk, and where should HR act first?

**Data:** [Human Resources Analytics](https://www.kaggle.com/datasets/mfaisalqureshi/hr-analytics-and-job-prediction) dataset on Kaggle (one row per employee, 10 attributes).

---

## 🧰 Tech Stack

* **Database:** PostgreSQL (pgAdmin)
* **Languages:** SQL, Python
* **Libraries:** pandas, SciPy, Matplotlib, SQLAlchemy, JupySQL
* **Environment:** Jupyter Notebook

---

## 🔄 Workflow

1. **Data loading:** loaded the raw data into PostgreSQL, keeping raw and cleaned data in separate schemas so every result traces back to the source.
2. **Data profiling & cleaning (Python):** removed 3,007 duplicate records (20% of the file), leaving 11,987 employees, and standardized labels. Keeping the duplicates would have overstated attrition (23.8% vs 16.6%).
3. **KPIs & attrition driver analysis (SQL):** defined high performers (evaluation of 0.80 or higher) and regretted attrition (high performers who left), then compared attrition rates across 9 factors using CTEs, window functions and filtered aggregates.
4. **Statistical analysis & hypothesis testing:** used chi-square tests to check significance and Cramér's V to rank factors by strength, since with nearly 12,000 records almost every factor tests significant.
5. **Segmentation & churn risk assessment:** grouped leavers by satisfaction and evaluation, refined the groups with the key drivers into SQL segment rules, and applied them to current employees to flag churn risk.

---

## 📈 Key Findings

* **Attrition is costing the company its best talent.** 16.6% of employees left, and half of them (988) were high performers. High performers leave at 22.0%, 1.3 times the company rate.
* **Workload, satisfaction and tenure drive attrition, irrespective of department.** Number of projects (V = 0.56), satisfaction (0.37) and tenure (0.33) are the key drivers, and attrition is similar across departments (V = 0.04), so retention efforts need to be company-wide.

![Attrition rate by factor](attrition_by_factor.png)

*Projects and monthly hours show a U-shape: employees with too little or too much work leave the most, while those on 3 to 4 projects rarely leave.*

* **Attrition is concentrated, so it can be targeted.** Three segments account for 88.5% of leavers, while everyone else leaves at just 2.3%.

| Segment | Attrition rate | Share of leavers | Signal |
|---|---|---|---|
| Under-utilized | 83.6% | 41.8% | Underloaded: 2 projects, 148 hours a month, low evaluations |
| Tenured high performers | 79.0% | 24.8% | Stalled careers: top-rated at 5 to 6 years, only 0.5% promoted |
| Burned out | 73.6% | 21.9% | Overloaded: 5.7 projects, 257 hours a month, very low satisfaction |

* **Most at-risk employees are worth keeping.** 451 current employees match a leaver profile, and 287 of them (64%) are high performers.

---

## 💡 Recommendations

| Priority | Segment | At risk | Action |
|---|---|---|---|
| 1 | Burned out | 156 | Workload review for anyone on 6+ projects or 250+ hours a month |
| 2 | Tenured high performers | 131 | Career and promotion review by year 4 |
| 3 | Under-utilized | 164 | Rebalance to 3 to 4 projects |

Priorities 1 and 2 protect all 287 at-risk high performers. Moving projects from burned-out to under-utilized employees addresses priorities 1 and 3 together.

---

## ⚠️ Limitations

* No dates or exit reasons, so trends and voluntary vs involuntary exits can't be analyzed.
* Associations, not causes: without a timeline, exit reasons or a controlled test, the analysis shows which factors are linked to attrition but cannot prove they cause it.

---

## 📁 Project Structure

```
HR-Workforce-Attrition-Analysis/
│── attrition_by_factor.png
│── create_raw_employee_table.sql
│── employee_attrition_analysis.ipynb
│── requirements.txt
│── README.md
```

---

## 🧑‍💻 Author

**Thrinesh Vuribindi**, Data Analyst · [LinkedIn](https://www.linkedin.com/in/thrineshv)
