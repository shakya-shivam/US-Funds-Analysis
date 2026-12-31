SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT fund_symbol) AS unique_funds,
    MIN(price_date) AS min_price_date,
    MAX(price_date) AS max_price_date
FROM fact_prices;


SELECT fund_type, COUNT(*) AS total_funds,
    ROUND(
        (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_annual_report_net_expense_ratio))::NUMERIC,
        4
    ) AS median_expense_ratio,
    ROUND(
        (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_return_3years))::NUMERIC,
        4
    ) AS median_return_3y,
    ROUND(
        (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY fund_sharpe_ratio_3years))::NUMERIC,
        4
    ) AS median_sharpe_3y,
    ROUND(
        (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY total_net_assets))::NUMERIC,
        4
    ) AS median_aum_usd
FROM dim_funds
GROUP BY fund_type
ORDER BY fund_type;