CREATE TABLE dim_funds (
	fund_symbol VARCHAR(20) PRIMARY KEY,
	fund_short_name TEXT,
	fund_type VARCHAR(20) NOT NULL,
	fund_family TEXT,
	fund_category TEXT,
	investment_type TEXT,
	size_type TEXT,
	inception_date DATE,
	returns_as_of_date DATE,
	total_net_assets NUMERIC,
	fund_annual_report_net_expense_ratio NUMERIC,
    category_annual_report_net_expense_ratio NUMERIC,
    fund_return_ytd NUMERIC,
    fund_return_1year NUMERIC,
    fund_return_3years NUMERIC,
    fund_return_5years NUMERIC,
    category_return_3years NUMERIC,
    fund_beta_3years NUMERIC,
    fund_stdev_3years NUMERIC,
    fund_sharpe_ratio_3years NUMERIC,
    fund_alpha_3years NUMERIC,
    fund_beta_5years NUMERIC,
    fund_stdev_5years NUMERIC,
    fund_sharpe_ratio_5years NUMERIC,
    fund_alpha_5years NUMERIC,
    asset_stocks NUMERIC,
    asset_bonds NUMERIC,
    top10_holdings_total_assets NUMERIC,
    annual_holdings_turnover NUMERIC,
	fund_yield NUMERIC
);

CREATE TABLE fact_prices (
	fund_symbol VARCHAR(20) NOT NULL,
	price_date DATE NOT NULL,
	price NUMERIC NOT NULL
);

-- Loaded CSVs via psql \copy


CREATE TABLE dim_date AS
SELECT
    d::DATE AS price_date,
    EXTRACT(YEAR FROM d)::INT AS year,
    'Q' || EXTRACT(QUARTER FROM d)::INT AS quarter,
    EXTRACT(MONTH FROM d)::INT AS month,
    TRIM(TO_CHAR(d, 'Month')) AS month_name,
    TO_CHAR(d, 'YYYY-MM') AS year_month,
    TRIM(TO_CHAR(d, 'Day')) AS day_of_week,
    (EXTRACT(MONTH FROM (d + INTERVAL '1 day')) <> EXTRACT(MONTH FROM d)) AS is_month_end
FROM generate_series(
    '2016-01-01'::DATE,
    '2021-11-30'::DATE,
    '1 day'::INTERVAL
) AS d;

ALTER TABLE dim_date
ADD CONSTRAINT pk_dim_date PRIMARY KEY (price_date);


ALTER TABLE fact_prices
ADD CONSTRAINT pk_fact_prices PRIMARY KEY (fund_symbol, price_date);

ALTER TABLE fact_prices
ADD CONSTRAINT fk_fact_prices_fund
    FOREIGN KEY (fund_symbol) REFERENCES dim_funds (fund_symbol),
ADD CONSTRAINT fk_fact_prices_date
    FOREIGN KEY (price_date) REFERENCES dim_date (price_date),
ADD CONSTRAINT  chk_fact_prices_positive
    CHECK (price > 0);

CREATE INDEX idx_fact_prices_date ON fact_prices (price_date);

ANALYZE dim_funds;
ANALYZE dim_date;
ANALYZE fact_prices;