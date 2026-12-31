# US Mutual Funds vs. ETFs — Cost, Risk & Performance Benchmark (2016–2021)

![Python](https://img.shields.io/badge/Python-Pandas%20%7C%20NumPy-3776AB?logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Star%20Schema%20%7C%20Views-4169E1?logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%7C%20Interactive%20UX-F2C811?logo=powerbi&logoColor=black)
![Figma](https://img.shields.io/badge/Figma-Glassmorphism%20UI-F24E1E?logo=figma&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-5EB5AC.svg)

An end-to-end statistical and forensic benchmark of **26,093 U.S. investment funds** (**23,783 Mutual Funds** and **2,310 ETFs**) backed by **33.88 million daily price records** (compressed to **1.62M month-end observations**). Built across **Python → PostgreSQL → Power BI** using robust non-parametric statistics (**Medians & IQR**) to answer one core question: *Do lower-cost ETFs truly outperform traditional Mutual Funds once fees, volatility, and peer-group category mix are factored in?*

---

## Executive Findings

| Benchmark Metric | Mutual Funds (`23,783`) | ETFs (`2,310`) | Key Takeaway |
| :--- | :---: | :---: | :--- |
| **Median Expense Ratio** | `0.95%` | **`0.50%`** | ETFs deliver a nearly **2x cost advantage** |
| **Median 3-Year Return** | **`9.11%`** | `8.64%` | Slight aggregate edge for Mutual Funds |
| **Median 3-Year Sharpe Ratio** | **`0.72`** | `0.56` | Lower aggregate volatility in Mutual Funds (`16.41` vs. `19.66` Stdev) |
| **Median AUM** | `$644.33M` | `$113.91M` | Extreme right-skewness (`21.77x` Mean/Median ratio in ETFs vs. `7.64x` in MFs) |

### The Peer-Group Plot Twist (26 Common Categories)
Aggregate medians are heavily influenced by Mutual Funds' larger bond and allocation exposure. Comparing **apples-to-apples across 26 common categories** (`>= 15` funds per type, excluding `Unclassified`):
* **Raw 3-Year Return:** **ETFs win 16 vs. 10 (`61.5%`)**, dominating broad and core categories (e.g., Large Blend, Short-Term Bond).
* **Risk-Adjusted Value (3Y Sharpe):** **Mutual Funds edge ahead 14 vs. 11 (1 Tie: Mid-Cap Value)**, proving active funds still earn their keep in selective segments like **Technology (`1.18 vs. 1.01`)** and **Large Growth (`1.08 vs. 1.00`)**.
* **Higher Fees ≠ Higher Returns:** Funds in the High-fee tier (`>1.00%`) fail to outperform Low and Ultra-Low cost peers over a 3-year horizon.
* **Top-Heavy ETF Market:** Just the **Top 10 ETFs** (led by `VOO` at `$753B`, `VXUS` at `$405B`, and `SPY` at `$374B`) control **46.99%** of the **$5.65T** ETF market.

---

## Dashboard Showcase

> **Walkthrough Video:** To see the interactive slicers, `Reset` bookmarks, and `Info (i)` popups in action, download the screen recording from [`assets/Recordings.mov`](assets/Recordings.mov).

### 1. Executive Home — Mutual Funds vs. ETFs Face-Off
![Home Page](assets/Page_01.png)

### 2. Cost & Performance Trends (Q1 + Q2)
![Cost and Performance](assets/Page_02.png)

### 3. Risk-Adjusted Value & 26-Category Battleground (Q3 + Q4)
![Risk and Categories](assets/Page_03.png)

### 4. Market Scale, Concentration & Forensic Audit (Q5)
![Scale and Audit](assets/Page_04.png)

**UX Highlights:** Custom Figma glassmorphism canvases, consistent semantic palette (**Teal** = ETFs, **Purple** = Mutual Funds), 4 core synced slicers across analytical pages, page-specific slicers (`Year`, `Common Categories Only`, `Size Type`), per-page **`Reset (↩)`** bookmarks, and Display-only **`Info (i)`** executive summary popups that preserve active filters.

---

## Forensic Data Audit & Governance

> **Deep-Dive Documentation:** For the complete statistical breakdown, methodology, and forensic data audit, read [`docs/Key_Insights.md`](docs/Key_Insights.md).

Rather than blindly aggregating raw Kaggle tables, source anomalies were audited and quarantined across all three tools:
1. **Mutual Fund AUM Multi-Counting:** Multiple share classes of the same umbrella fund report identical total net assets—raw Mutual Fund `SUM(total_net_assets)` (`$116.94T`) is **excluded from all KPIs** and table totals.
2. **ETF Corrupted Metadata:** 3 corrupted raw ETF text columns were quarantined during ETL; clean `fund_symbol` keys were enforced.
3. **1-Month Reporting Offset:** `81.6%` of ETFs report returns as of Jun 2021 vs. `90.8%` of Mutual Funds as of Jul 2021 (impacting `YTD` and `1Y` metrics only; flagged directly on Page 2 visuals).
4. **Biased Category Benchmarks:** Raw ETF category benchmark beat-rate distortions were excluded from KPI calculations.
5. **Misaligned Mutual Fund Names:** Flagship Vanguard Mutual Fund tickers (`VFFSX`, `VFIAX`, `VFINX`, `VGTSX`) map to unrelated fund names in the raw source CSV despite accurate AUM, category, and return figures—`fund_short_name` was removed from the Page 4 Screener in favor of verified `fund_symbol` identifiers.

---

## Architecture & Cross-Tool Validation

```text
Raw Kaggle CSVs (~79.5M daily records)
        │
        ▼  [Python: Pandas & NumPy]
Cleaned & Filtered Window (2016–2021: 26,093 Funds | 33.88M Daily Prices)
        │
        ▼  [PostgreSQL: us_funds_analytics via psql \copy]
Star Schema (dim_funds, fact_prices, dim_date) + Post-Load Indexes & ANALYZE
        │
        ▼  [SQL BI Optimization Layer]
mv_monthly_prices (1,618,669 rows) | vw_dim_funds_bi | vw_category_benchmarks
        │
        ▼  [Power BI Import Mode + DAX]
4-Page Interactive Glassmorphism Dashboard (100% Parity Verified)
```

### Cross-Tool Parity Check (`Python = PostgreSQL = Power BI`)
| Validation Benchmark | Python | PostgreSQL (`PERCENTILE_CONT`) | Power BI (`DAX`) | Status |
| :--- | :---: | :---: | :---: | :---: |
| Total Funds (`MF / ETF`) | `26,093` (`23,783 / 2,310`) | `26,093` (`23,783 / 2,310`) | `26,093` (`23,783 / 2,310`) | Exact Match |
| Daily → Monthly Price Rows | `33,877,236` | `33,877,236` → `1,618,669` | `1,618,669` | Exact Match |
| Median Expense Ratio (`MF / ETF`) | `0.95% / 0.50%` | `0.95% / 0.50%` | `0.95% / 0.50%` | Exact Match |
| Median 3Y Return (`MF / ETF`) | `9.11% / 8.64%` | `9.11% / 8.64%` | `9.11% / 8.64%` | Exact Match |
| Median 3Y Sharpe (`MF / ETF`) | `0.72 / 0.56` | `0.72 / 0.56` | `0.72 / 0.56` | Exact Match |
| Median AUM (`MF / ETF`) | `$644.33M / $113.91M` | `$644.33M / $113.91M` | `$644.33M / $113.91M` | Exact Match |

---

## Repository Structure

```text
US-Funds-Analysis/
├── assets/          # High-resolution dashboard screenshots & walkthrough recording
├── design/          # Custom Figma dark glassmorphism canvas layouts
├── power_bi/        # US_Funds_Analysis.pbix (Star Schema, DAX measures & bookmarks)
├── scripts/         # Python ETL, data profiling & EDA scripts (Q1–Q5)
├── sql/             # PostgreSQL DDL, validation & BI materialized views
│   ├── 01_schema_and_setup.sql
│   ├── 02_data_validation.sql
│   └── 03_bi_views_and_kpis.sql
├── .gitignore
├── LICENSE
└── README.md
```

---

## Data Source & License
* **Source:** Public U.S. Mutual Funds & ETFs historical dataset (Kaggle; 2016–2021 analytical window). Raw CSV files (`>1 GB`) are excluded via `.gitignore`.
* **License:** Distributed under the [MIT License](LICENSE).

---

## Connect with Me
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect%20with%20Me-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/shivam-kumar-data)
