# E-commerce Customer Retention & Cohort Analysis (End-to-End 15-Step Project)

An end-to-end customer retention and monthly cohort analysis built on the **real UCI Online Retail dataset (`541,909` raw transactions → `18,532` clean paid orders across `4,338` unique paying customers)** using **SQL, Python, and Excel**.

![Cohort Retention Heatmap](images/cohort_retention_heatmap.png)

## Business Problem
How effectively does an e-commerce store retain newly acquired customers month-over-month after their first paid order, and how much revenue depends on repeat buyers?

## Key Verified Results
| Metric | Value |
| :--- | :--- |
| **Raw Transaction Rows (UCI Online Retail)** | `541,909` |
| **Cleaned Paid Line Items** | `392,692` (excluded `135,080` guest rows, `9,288` cancellations, `5,192` duplicates) |
| **Unique Paid Orders** | `18,532` |
| **Unique Paying Customers** | `4,338` |
| **Total Paid Revenue** | `£8,887,208.89` |
| **Average Order Value (AOV)** | `£479.56` (Median: `£302.57`) |
| **Repeat Buyer Rate** | `65.58%` (`2,845` repeat buyers) |
| **Repeat Buyer Revenue Share** | `93.09%` of total paid revenue |
| **Average Month-1 Retention** | `20.62%` |
| **Average Month-3 Retention** | `23.24%` |
| **Average Month-6 Retention** | `24.37%` |
| **Dec-2010 Cohort Month-11 Retention** | `50.28%` (peak holiday rebound) |
| **SQL vs Pandas Validation** | `100% Exact Match (0.000000 max diff)` |

## Executive Dashboard
![Retention Executive Dashboard](images/retention_executive_dashboard.png)

## Top Insights & Business Recommendations
1. **Repeat Buyers Drive the Business:** `65.6%` of customers purchase more than once, yet they generate **`93.1%`** of total paid revenue.
2. **Steepest Drop-Off in Month 1:** Retention drops from `100%` in Month 0 to an average of **`20.6%`** in Month 1 (best M+1 cohort: `2010-12` at `36.6%`; weakest: `2011-11` at `11.2%`).
3. **Strong Holiday Re-Activation:** The `2010-12` cohort rebounded to **`50.3%`** active retention in Month 11 (`2011-11`), proving seasonal win-back potential.
4. **Action Plan:** Launch automated **Day-14 & Day-30 post-purchase re-engagement offers** to lift Month-1 retention, introduce tiered VIP rewards for 2+ order customers, and run Q4 seasonal win-back campaigns targeting dormant cohorts.

## Repository Structure
```text
ecommerce-customer-retention-cohort-analysis/
├── README.md                                          # Documentation, verified KPIs & embedded visuals
├── requirements.txt                                   # Python dependencies
├── .gitignore                                         # Standard Python/Jupyter ignore rules
├── data/
│   ├── paid_orders_clean.csv                          # 18,532 clean paid orders (derived from 541,909 raw rows)
│   ├── cohort_retention_counts.csv                    # Unique returning buyers per cohort month & index
│   ├── cohort_retention_rates.csv                     # Monthly retention % matrix (blank = no follow-up)
│   └── kpi_summary.csv                                # Executive KPI summary table
├── sql/
│   └── customer_retention_cohort_analysis.sql         # SQL CTEs for first paid order cohorts & retention %
├── notebooks/
│   └── 01_ecommerce_cohort_retention_15_steps.ipynb   # Executed 15-step Jupyter Notebook with heatmap
├── scripts/
│   └── run_cohort_analysis.py                         # Reproducible end-to-end SQL + Python pipeline
├── excel/
│   └── Cohort_Retention_Verification.xlsx             # Live-formula Excel cohort verification workbook
└── images/
    ├── cohort_retention_heatmap.png                   # Python cohort retention heatmap (blank future months)
    └── retention_executive_dashboard.png              # 2x2 executive retention & revenue dashboard
```

## Raw Data Source
- **UCI Online Retail Dataset (541,909 rows):** `https://github.com/dbdmg/data-science-lab/raw/master/datasets/online_retail.csv`

## Author
**Amarender Kasturi** — Data Analyst Portfolio Project
