# Project: U.S. Mutual Funds vs. ETFs — Cost, Risk & Return Analysis

## 1. Business Context & Objective
Investors constantly debate whether low-cost ETFs truly outperform traditional Mutual Funds once fees and volatility are factored in.
- **Objective:** Compare U.S. Mutual Funds and ETFs side-by-side on cost, returns, risk-adjusted performance, and asset concentration to deliver clear, data-backed recommendations.

---

## 2. Core Business Questions
1. **The Fee Gap:** How much lower is the median `Expense Ratio` of ETFs compared to Mutual Funds, and does paying higher fees actually generate better returns?
2. **Return Consistency:** Across YTD, 1-Year, 3-Year, and 5-Year periods, which fund type delivers stronger typical (median) returns?
3. **Risk-Adjusted Value:** Factoring in volatility (`Beta`) and risk-adjusted return (`Sharpe Ratio` / `Alpha`), which option offers a better reward per unit of risk?
4. **Where Mutual Funds Still Win:** Are there specific fund categories or asset classes where active Mutual Funds still outperform ETFs?
5. **Market Skewness & Scale:** How heavily is capital (`Total Net Assets`) concentrated in top fund families, and what does the Mean vs. Median gap reveal?

---

## 3. Cross-Tool Validation Benchmarks
*Cross-Tool Validation Status: **Python [Verified]** | **PostgreSQL [Verified — Exact Match]** | **Power BI [Verified — Exact Match]***
- **Total Unique Funds (MF vs. ETF):** 26,093 Total (23,783 Mutual Funds vs. 2,310 ETFs; 100% unique `fund_symbol`, 0 cross-file overlap)
- **Total Cleaned Price Records:** **33,877,236** daily rows (`2016-01-01` to `2021-11-30`, 731.3 MB; 7 non-positive `2016+` ETF rows dropped; 100% matched to `dim_funds`)
- **Median Expense Ratio (MF vs. ETF):** **0.95%** (`0.0095`, n = 23,573; Mean: 1.05%, IQR: 0.68%) vs. **0.50%** (`0.0050`, n = 2,295; Mean: 0.56%, IQR: 0.46%) — *MFs are 90% costlier (+45 bps)*
- **Median 3-Year Return (MF vs. ETF):** **9.11%** (`0.0911`, IQR: 7.95%) vs. **8.64%** (`0.0864`, IQR: 9.88%) *(Apples-to-Apples validated: 9.12% [n = 21,062] vs. 8.64% [n = 1,499])*
- **Median 3-Year Sharpe Ratio (MF vs. ETF):** **0.72** (n = 22,083) vs. **0.56** (n = 1,505) *(5-Year: 0.73 vs. 0.60)*
- **Median Total Net Assets (MF vs. ETF):** **$644.33M** (Mean: $4.92B, Mean/Median: 7.64x, n = 23,749) vs. **$113.91M** (Mean: $2.48B, Mean/Median: 21.77x, n = 2,280; Top-10 ETF Share: **46.99%**)

---

## 4. Key Insights & Actionable Recommendations
*(Format: **Finding** -> **Business Impact / Recommendation**)*
- **Insight 1 (Cost Drag Without Payoff — Q1):** Mutual Funds charge a **90% higher median net expense ratio** (0.95% vs. 0.50%, +45 bps), with Mutual Funds' 25th percentile fee (0.66%) nearly matching ETFs' 75th percentile (0.75%). Higher fees do not buy higher returns—correlations are negative in ETFs (3-Yr/5-Yr Spearman `r = -0.20`, Pearson `r = -0.24`) and near-zero/slightly negative in Mutual Funds (Spearman `-0.003` to `+0.015`, Pearson `-0.073` to `-0.076`) -> **Investors should screen aggressively for low-cost funds first; paying above-median fees systematically erodes compounding with no return premium.**
- **Insight 2 (Split Horizon Leadership & Dispersion — Q2):** Long-term return leadership splits by window—Mutual Funds slightly lead over 3 years (**9.11% vs. 8.64%**, +47 bps), whereas ETFs lead over 5 years (**8.79% vs. 7.83%**, +96 bps; YTD: 9.81% vs. 9.23% and 1-Yr: 35.30% vs. 25.05% carry a 1-month snapshot offset). However, Mutual Funds show tighter return consistency across every horizon (e.g., 5-Yr IQR 6.99% vs. 11.43%) -> **Evaluate ETFs with greater category discipline, as the ETF universe contains wider thematic, niche, and leveraged dispersion.**
- **Insight 3 (Aggregate Risk-Adjusted Edge & Asset-Mix Effect — Q3):** While market sensitivity (`Beta`) is identical (~1.01–1.02) and median `Alpha` is negative for both (-0.47 MF vs. -0.72 ETF at 3-Yr), Mutual Funds achieve lower aggregate volatility (3-Yr Stdev **16.41 vs. 19.66**; q25 **8.02 vs. 14.86**) and higher median `Sharpe Ratio` (**0.72 vs. 0.56** at 3-Yr; **0.73 vs. 0.60** at 5-Yr), confirmed unchanged under Apples-to-Apples filtering -> **Headline Sharpe advantages for Mutual Funds are heavily influenced by a dense concentration of low-volatility bond and equity-allocation funds (~1,600+ MFs vs. <20 ETFs); fair comparisons require category-level slicing.**
- **Insight 4 (Category-Level Reversal & Active Pockets — Q4):** Controlling for category across **26 common categories** (`>= 15` funds per type) flips return leadership—**ETFs win 16 vs. 10 (61.5%)** on median 3-Year return, dominating efficient, fee-sensitive core and fixed-income segments like **Large Blend** (17.21% vs. 16.71%; Sharpe 0.885 vs. 0.860), **Large Value** (12.78% vs. 10.66%), **Small Blend**, and **Short-Term Bond** (Sharpe 1.04 vs. 0.80). Conversely, **Mutual Funds still win 14 vs. 11 (1 tie)** on 3-Year Sharpe Ratio inside active-friendly, less-efficient segments such as **Technology** (Sharpe 1.18 vs. 1.01), **Real Estate** (0.62 vs. 0.52), **Large/Mid-Cap Growth**, and **International/Emerging Markets** -> **Use a "Core-Satellite" allocation: deploy low-cost ETFs for core equity and short-term/high-yield bonds, and reserve selective, low-fee active Mutual Funds only for specialized growth, sector, or emerging-market niches.**
- **Insight 5 (Extreme Power-Law Concentration & Skewness — Q5):** Capital distribution is heavily right-skewed in both vehicles—ETFs show a **21.77x Mean/Median gap** ($2.48B vs. $113.91M; skew 23.17), with just the **Top 10 ETFs capturing 46.99%** of the $5.65T ETF universe (`VOO`, `VXUS`, `SPY`, `BND`, `IVV`). Mutual Funds show a **7.64x Mean/Median gap** ($4.92B vs. $644.33M; skew 13.04), with Top 5 and Top 10 reported families holding 42.51% and 59.84% of reported AUM *(caveated due to upstream share-class duplication and name misalignment)* -> **Never evaluate fund scale using averages; focus liquidity and benchmark comparisons on mega-cap index leaders while treating raw MF AUM sums with forensic caution in BI reporting.**
- **Final Verdict:** **Low-cost ETFs are the superior default vehicle for core portfolio construction**—delivering a 45 bps annual fee advantage and winning 61.5% of peer-group return battles without paying for unproven active management. **Active Mutual Funds remain justified only selectively** in higher-dispersion niches (specialized tech, real estate, growth, and emerging markets) where skilled risk control still yields superior Sharpe ratios, provided investors avoid high-fee laggards.

---

## 5. Data Audit, Caveats & Cleaning Log (`dim_funds`)

### Verified Scope, Schema & Scale
- **Schema Reduction:** Identified 140 common columns across raw master files (ETFs: 142 cols, MFs: 298 cols). Locked **30 high-impact columns** ordered as `Primary Key -> Identity/Slicers -> Dates -> Scale & Cost -> Returns -> Risk -> Portfolio Composition`. Verified `currency` (100% USD) and `region` (100% US) and dropped both as constants.
- **Unit & Scale Map (Critical for Power BI):**
  - **Pure Decimals:** `expense_ratio`, all `returns`, `asset_stocks`, `asset_bonds`, `fund_yield` (e.g., `0.0018` = 0.18%, `0.1460` = 14.60%).
  - **Percentage Points (Do NOT apply `%` format in Power BI):** `fund_stdev_*` (median ~16.68) and `fund_alpha_*` (median ~-0.48).
  - **Raw USD:** `total_net_assets` (unscaled full dollars).

### Key Data Quality Findings (Forensic Audit)
- **Fund Age Bias (`inception_date`):** MFs span `1924-07-15` to `2021-10-29` vs. ETFs from `1993-01-22` to `2021-07-22` (~69-year head start). This drives higher long-term missingness in ETFs (3-Yr: 35.02%, 5-Yr: 50.74%, 10-Yr: 73.8%). **Decision:** Dropped 10-Yr return; use **3-Yr (primary)** and **5-Yr (secondary)** horizons.
- **Snapshot Timing Offset (`returns_as_of_date`):** 81.56% of ETFs report as of `2021-06-30`, whereas 90.81% of MFs report as of `2021-07-30` (1-month offset affecting YTD/1-Yr comparisons).
- **Unix Epoch Date Bug:** 1.65% of ETFs (~38 rows) contained `1970-01-01` in `returns_as_of_date` (null timestamp placeholder).
- **Missingness & Nuances:** `fund_category` is missing in 26.97% of ETFs vs. 2.79% of MFs. In MFs, risk metrics have lower missingness than trailing returns (e.g., 3-Yr Sharpe ~7.15% vs. 3-Yr Return 11.34%) due to share-class risk carry-over. *(Note: Upfront/exit Mutual Fund sales loads are absent from common columns.)*
- **Raw Data Corruption Isolated (ETF Metadata):** A 31-column row-by-row audit (`ETFs` vs. `MutualFunds[0:2310]`) proved **100% copy corruption in exactly 3 ETF metadata columns** (`fund_short_name`, `fund_long_name`, `fund_family`), while all 28 financial, category, return, risk, and date columns are authentic.
- **Biased ETF Category Benchmarks (Q2 Audit):** In `valid_cat`, ETF `category_return_3years` displays an abnormally low median of **4.58%** (max 13.17%) against a **9.70%** fund median (inflating raw ETF category beat rate to 88.26%, n = 1,005), whereas Mutual Funds align normally (9.48% category vs. 9.02% fund median; 54.94% beat rate, n = 20,395). **Decision:** Excluded ETF category beat rate from headline KPIs as non-comparable.
- **Share-Class AUM Multi-Counting (Q5 Audit #1):** Umbrella-level AUM is duplicated across Mutual Fund share classes (e.g., `VFFSX`, `VFIAX`, `VFINX` each report the exact same `$753.41B` as `VOO`; `VGTSX` & `VTIAX` both report `$404.73B` as `VXUS`), inflating raw MF `SUM(total_net_assets)` to `$116.94T` and diluting Top-10 MF share (`4.22%`). **BI Design Rule:** Never display raw Mutual Fund `SUM(total_net_assets)` as total market size; use medians/distributions and explicitly caveat AUM totals.
- **Mutual Fund Name/Family Misalignment (Q5 Audit #2):** Several top Mutual Fund tickers (`VFIAX`, `VFINX`, `VGTSX`, `VTIAX`) carry mismatched `fund_short_name`/`fund_family` labels (e.g., BNY Mellon, Delaware, Wells Fargo) despite accurate symbols, categories, and AUM figures—explaining Vanguard's absence from the Top 10 reported MF families. **Decision:** Treat MF family-level AUM rankings as directional/caveated rather than audited market share.
- **Mutual Fund `fund_short_name` Misalignment (Source Bug):** Several flagship Vanguard Mutual Fund tickers (`VFFSX`, `VFIAX`, `VFINX`, `VGTSX`) map to unrelated fund names in the raw Kaggle `MutualFunds.csv` despite accurate AUM, category, and return figures. Removed `fund_short_name` from the Page 4 Screener and retained clean `fund_symbol` identifiers.

### Executed Cleaning & Transformation Log (`01_dim_funds_cleaning.ipynb`)
1. **Name & Family Remediation (Pre-Stack):**
   - *Mutual Funds:* Imputed missing `fund_short_name` (~3.46%) using 100%-complete `fund_long_name`, then dropped `fund_long_name`.
   - *ETFs:* Replaced corrupted `fund_short_name` with verified `fund_symbol`; quarantined corrupted `fund_family` as `'Unavailable (Source Bug)'`.
2. **Stacking & Label Standardization:** Vertically stacked both trimmed tables with reset index (`26,093` rows, `30` cols, `0` symbol overlap). Renamed `quote_type` -> `fund_type` and standardized `'MutualFund'` -> `'Mutual Fund'`.
3. **Date Conversions:** Converted `inception_date` and `returns_as_of_date` to `datetime`; converted all `1970-01-01` sentinel values in `returns_as_of_date` to `pd.NaT` (retained all rows).
4. **Null Handling Policy:** Filled missing categorical slicers (`fund_category`, `investment_type`, `size_type`) with `'Unclassified'`. Preserved `NaN` across all 21 numeric/financial columns (no `0` or median imputation).
5. **Outlier Audit & Fixes:** Nullified (`np.nan`) only the 4 extreme commodity ETF scale errors (`top10_holdings_total_assets > 100`: `CANE`, `CORN`, `SOYB`, `WEAT`) while keeping legitimate `1.0–26.45` leveraged/macro/derivative funds. Retained extreme Beta funds outside `[-5, 5]` (`20` in 3-Yr, `18` in 5-Yr; genuine leveraged/inverse/currency/VIX products) since analysis relies on medians.
6. **Final Export & Verification:** Verified full reproducibility (`Restart & Run All`), confirmed `0` nulls in all identity/categorical/`inception_date` columns, exported to `Final_Data/dim_funds.csv` (`index=False`), and passed read-back check at `(26093, 30)`.
---

## 6. Historical Prices Audit & ETL Log (`fact_prices` & `dim_date`)

### Raw Profiling Audit (`03_fact_prices_pipeline.ipynb`)
- **Corpus Scale & Alignment:** Scanned **79,523,769 daily rows** across all 5 raw CSVs (`ETF prices.csv` + 4 alphabet-split `MutualFund prices` files) in 16.8s via chunked streaming. Date span: `1973-05-03` to `2021-11-30` (ETFs start `1993-01-29`). All 5 files share an identical **`2021-11-30`** cutoff (no snapshot timing offset in price history).
- **100% Referential Integrity:** Every fund in `dim_funds.csv` (**26,093 / 26,093 — 100.00%**) is present in the price files with **0 missing funds**, **0 orphan symbols**, and **0 orphan rows**.
- **Data Hygiene:** Found **0 null dates**, **0 null prices**, and **0 duplicate `(fund_symbol, price_date)` keys** across the 79.5M-row corpus; only **10 invalid rows** (`price <= 0`: 8 in ETFs, 1 in A–E, 1 in F–K).

### Schema & Scope Decisions (`fact_prices`)
- **Unified 3-Column Schema:** Standardized all 5 files into `(fund_symbol, price_date, price)`—mapping ETF `adj_close` (split/dividend-adjusted) and Mutual Fund `nav_per_share` to `price`; dropped ETF intraday OHLCV columns.
- **6-Year Analytical Window (`>= 2016-01-01`):** Trims volume by **57.4%** (to ~33.88M rows pre-`price > 0` filter), fully supporting 3-Year and 5-Year performance, drawdown, and volatility trends while keeping PostgreSQL lean.
- **Export Status:** `Final_Data/fact_prices.csv` locked at **33,877,236 rows** (731.3 MB, exported in 18.6s; 7 `price <= 0` rows dropped in `2016+`). `dim_date` (`2016-01-01` to `2021-11-30`, 2,161 rows) will be generated natively in PostgreSQL via `generate_series()`.

---

## 7. PostgreSQL Data Warehouse & Cross-Tool Validation (`us_funds_analytics`)

### Star Schema & Ingestion (`01_schema_and_setup.sql`)
- **Database & Tables:** Created PostgreSQL database `us_funds_analytics` with 3 Star Schema tables—`dim_funds` (30 cols, PK: `fund_symbol`), `fact_prices` (3 cols, loaded post-DDL without indexes), and `dim_date` (2,161 calendar rows from `2016-01-01` to `2021-11-30` generated natively via `generate_series()`, PK: `price_date`, including `quarter`, `year_month`, `day_of_week`, and `is_month_end`).
- **Bulk Load & Post-Load Indexing:** Streamed `dim_funds.csv` (26,093 rows) and `fact_prices.csv` (33,877,236 rows) via terminal `psql \copy`. Applied Composite PK `(fund_symbol, price_date)`, Foreign Keys to `dim_funds` and `dim_date`, `CHECK (price > 0)`, a dedicated `idx_fact_prices_date` index, and refreshed query planner stats via `ANALYZE`.

### Cross-Tool Parity Verification (`02_data_validation.sql`)
- **100% Exact Match (SQL vs. Python):** Verified exact row counts (`26,093` funds; `33,877,236` daily prices), `26,093` distinct funds across `2016-01-01` to `2021-11-30`, and identical `PERCENTILE_CONT(0.5)` medians across `fund_type` for Expense Ratio (`0.95%` vs. `0.50%`), 3-Year Return (`9.11%` vs. `8.64%`), 3-Year Sharpe Ratio (`0.72` vs. `0.56`), and Total Net Assets (`$644.33M` vs. `$113.91M`).

### BI Optimization Layer (`03_bi_views_and_kpis.sql`)
- **`mv_monthly_prices` (Materialized View):** Compressed 33.88M daily records to month-end trading prices via `DISTINCT ON (fund_symbol, DATE_TRUNC('month', price_date))` (`1,618,669` rows), pre-calculating `monthly_return` (`LAG`) and `indexed_10k` (`FIRST_VALUE` per fund's first available `2016+` month). Indexed on `(fund_symbol, price_date)` (unique) and `(price_date)` + refreshed stats via `ANALYZE`.
- **`vw_dim_funds_bi` (BI Dimension View):** Extends `dim_funds` with 3 slicer-ready columns—`expense_tier` (`Moderate 0.50%–1.00%`: 10,653 | `High >1.00%`: 10,632 | `Low 0.25%–0.50%`: 3,269 | `Ultra-Low <0.25%`: 1,314 | `Not Reported`: 225; total = 26,093), `fund_age_years` (as of `2021-11-30`), and `is_common_category` boolean flag.
- **`vw_category_benchmarks` (Q4 Scorecard View):** Confirmed exact parity with Python Q4 across all **26 common categories** (`>= 15` funds per type, excluding `'Unclassified'`): **ETFs win 16 vs. 10** on median 3-Year Return, while **Mutual Funds win 14 vs. 11 (1 Tie: Mid-Cap Value)** on median 3-Year Sharpe Ratio.
- **Final Power BI Star Schema:** Connect Power BI to exactly 3 PostgreSQL objects—`vw_dim_funds_bi` (1-to-Many) -> `mv_monthly_prices` <- (Many-to-1) `dim_date` (plus `vw_category_benchmarks` as an optional audit/summary reference).

---

## 8. Power BI Dashboard & UX Architecture (`US_Funds_Analysis.pbix`)

### Data Model & Semantic Layer
- **Tables Loaded (Import Mode):** `DimFunds` (`vw_dim_funds_bi`), `MonthlyPrices` (`mv_monthly_prices` — 1,618,669 rows), `DimDate` (`dim_date` — marked as Date Table, `year_month` typed as Date for chronological sorting), and `CategoryBenchmarks` (`vw_category_benchmarks` — intentionally disconnected for Q4 peer-group integrity).
- **Sorting & Formatting Safeguards:** Added custom `Expense Tier Sort` column (`Ultra-Low` → `Not Reported`); kept `Stdev`, `Beta`, `Sharpe`, and `Alpha` as raw decimals (no `%` scaling bug); excluded raw Mutual Fund `SUM(total_net_assets)` from all KPIs and disabled table `Totals` on Pages 3–4.
- **Visual Identity:** Custom Figma glassmorphism canvases with consistent semantic colors (**ETFs:** Teal `#47A197` / `#5EB5AC` | **Mutual Funds:** Soft Purple `#8785D6`).

### 4-Page Layout & Interactive Controls
- **Page 1 — `Home`:** Executive landing screen with project scope summary, `Explore →` navigation CTA, and side-by-side Mutual Funds vs. ETFs benchmark face-off cards (`23,783` vs. `2,310` funds; `0.95%` vs. `0.50%` fee; `9.11%` vs. `8.64%` 3Y return; `0.72` vs. `0.56` 3Y Sharpe).
- **Page 2 — `Cost & Performance` (Q1 + Q2):** 4 KPI cards (`26,093` funds, `0.90%` fee, `9.09%` 3Y return, `7.87%` 5Y return), `Median $10K Growth` monthly trend (`2016–2021`), Multi-Horizon Returns (`YTD–5Y`), `Median 3Y Return by Expense Tier`, and `Total Funds by Size Type` donut. Page-specific slicer: **`Year` (`2016–2021`)**.
- **Page 3 — `Risk & Categories` (Q3 + Q4):** 4 KPI cards (`0.71` Sharpe, `16.68` Stdev, `1.01` Beta, `-0.48` Alpha), color-coded 26-category `Category Benchmarks` scorecard (sorted by MF 3Y Return), `Risk (Volatility) vs. Return` scatter plot, Top 5 Categories by 3Y Sharpe bar chart, and `3Y Return Win Split` donut (`16 ETF` vs. `10 MF`; Sharpe `14 MF | 11 ETF | 1 Tie`). Page-specific slicer: **`Common Categories Only` (`True/False`)**.
- **Page 4 — `Scale & Audit` (Q5 + Governance):** 4 KPI cards (`$557.52M` Median AUM, `$4.71bn` Mean AUM, `8.45x` Mean/Median Ratio, `$5.65T` ETF Total AUM), `Top Funds Interactive Screener` (`Symbol`, `Type`, `Category`, `AUM` in `$bn`, `Expense`, `3Y Ret`, `3Y Sharpe`), `Top 10 ETFs by AUM` (`46.99%` share), Clustered `Mean vs. Median AUM` comparison, and `Forensic Data Audit` panel. Page-specific slicer: **`Size Type` (`Large`, `Medium`, `Small`, `Unclassified`)**.
- **Cross-Page UX Controls:** 4 core synced slicers (`Fund Type`, `Fund Category`, `Expense Tier`, `Investment Type`) across Pages 2–4, per-page `Reset (↩)` bookmarks, and per-page `Info (i)` executive summary overlay popups (Display-only bookmarks so active filters persist).