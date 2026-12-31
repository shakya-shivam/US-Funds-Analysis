-- ==========================================
-- Step 1: Materialized View — Monthly Prices, Returns & $10k Growth
-- ==========================================

CREATE MATERIALIZED VIEW mv_monthly_prices AS
WITH monthly_last_day AS (
    SELECT DISTINCT ON (fund_symbol, DATE_TRUNC('month', price_date))
        fund_symbol,
        price_date,
        price AS month_end_price
    FROM fact_prices
    ORDER BY
        fund_symbol,
        DATE_TRUNC('month', price_date),
        price_date DESC
)
SELECT
    fund_symbol,
    price_date,
    month_end_price,
    ROUND(
        (month_end_price / LAG(month_end_price) OVER (
            PARTITION BY fund_symbol
            ORDER BY price_date
        )) - 1,
        6
    ) AS monthly_return,
    ROUND(
        (month_end_price / FIRST_VALUE(month_end_price) OVER (
            PARTITION BY fund_symbol
            ORDER BY price_date
        )) * 10000,
        2
    ) AS indexed_10k
FROM monthly_last_day;

-- Indexes & Stats (Power BI joins aur date filters ke liye)
CREATE UNIQUE INDEX idx_mv_monthly_symbol_date
    ON mv_monthly_prices (fund_symbol, price_date);

CREATE INDEX idx_mv_monthly_date
    ON mv_monthly_prices (price_date);

ANALYZE mv_monthly_prices;


-- ==========================================
-- Step 2: Clean Dimension View for Power BI
-- ==========================================

CREATE OR REPLACE VIEW vw_dim_funds_bi AS
WITH common_categories AS (
    SELECT fund_category
    FROM dim_funds
    WHERE fund_category <> 'Unclassified'
    GROUP BY fund_category
    HAVING
        COUNT(fund_return_3years) FILTER (WHERE fund_type = 'Mutual Fund') >= 15
        AND COUNT(fund_return_3years) FILTER (WHERE fund_type = 'ETF') >= 15
)
SELECT
    d.*,
    CASE
        WHEN d.fund_annual_report_net_expense_ratio IS NULL THEN 'Not Reported'
        WHEN d.fund_annual_report_net_expense_ratio < 0.0025 THEN 'Ultra-Low (<0.25%)'
        WHEN d.fund_annual_report_net_expense_ratio <= 0.0050 THEN 'Low (0.25%–0.50%)'
        WHEN d.fund_annual_report_net_expense_ratio <= 0.0100 THEN 'Moderate (0.50%–1.00%)'
        ELSE 'High (>1.00%)'
    END AS expense_tier,
    ROUND(('2021-11-30'::DATE - d.inception_date) / 365.25, 1) AS fund_age_years,
    (cc.fund_category IS NOT NULL) AS is_common_category
FROM dim_funds AS d
LEFT JOIN common_categories AS cc
    ON d.fund_category = cc.fund_category;


-- ==========================================
-- Step 3: Common Category Benchmarks (Side-by-Side Q4 Audit)
-- ==========================================

CREATE OR REPLACE VIEW vw_category_benchmarks AS
WITH cat_stats AS (
    SELECT
        fund_category,
        COUNT(*) FILTER (WHERE fund_type = 'Mutual Fund') AS mf_count,
        COUNT(*) FILTER (WHERE fund_type = 'ETF') AS etf_count,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_annual_report_net_expense_ratio)
                FILTER (WHERE fund_type = 'Mutual Fund'))::NUMERIC,
            4
        ) AS mf_median_expense,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_annual_report_net_expense_ratio)
                FILTER (WHERE fund_type = 'ETF'))::NUMERIC,
            4
        ) AS etf_median_expense,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_return_3years)
                FILTER (WHERE fund_type = 'Mutual Fund'))::NUMERIC,
            4
        ) AS mf_median_return_3y,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_return_3years)
                FILTER (WHERE fund_type = 'ETF'))::NUMERIC,
            4
        ) AS etf_median_return_3y,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_sharpe_ratio_3years)
                FILTER (WHERE fund_type = 'Mutual Fund'))::NUMERIC,
            2
        ) AS mf_median_sharpe_3y,
        ROUND(
            (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_sharpe_ratio_3years)
                FILTER (WHERE fund_type = 'ETF'))::NUMERIC,
            2
        ) AS etf_median_sharpe_3y
    FROM dim_funds
    WHERE fund_category <> 'Unclassified'
    GROUP BY fund_category
    HAVING
        COUNT(fund_return_3years) FILTER (WHERE fund_type = 'Mutual Fund') >= 15
        AND COUNT(fund_return_3years) FILTER (WHERE fund_type = 'ETF') >= 15
)
SELECT
    *,
    CASE
        WHEN mf_median_return_3y > etf_median_return_3y THEN 'Mutual Fund'
        WHEN etf_median_return_3y > mf_median_return_3y THEN 'ETF'
        ELSE 'Tie'
    END AS return_3y_winner,
    CASE
        WHEN mf_median_sharpe_3y > etf_median_sharpe_3y THEN 'Mutual Fund'
        WHEN etf_median_sharpe_3y > mf_median_sharpe_3y THEN 'ETF'
        ELSE 'Tie'
    END AS sharpe_3y_winner
FROM cat_stats
ORDER BY (mf_count + etf_count) DESC;


CREATE OR REPLACE VIEW vm_monthly_prices AS
SELECT * FROM mv_monthly_prices;