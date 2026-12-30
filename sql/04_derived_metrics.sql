-- 04_derived_metrics

CREATE OR REPLACE VIEW v_event_metrics AS
SELECT
    event_id, brand, region, city, location_type, event_type, event_status,
    start_date, end_date, lease_length_days, avg_daily_footfall,
    units_sold, price_usd, sell_through_pct,

    -- Total revenue
    ROUND(price_usd * units_sold, 2) AS revenue,

    -- Revenue per hari (catatan: cenderung tinggi untuk event pendek)
    ROUND(price_usd * units_sold / lease_length_days, 2) AS revenue_per_day,

    -- Conversion rate = unit terjual / (footfall harian x jumlah hari)
    ROUND(units_sold::NUMERIC / (avg_daily_footfall * lease_length_days) * 100, 2) AS conversion_rate_pct,

    -- Flag performa berdasarkan sell-through
    CASE
        WHEN sell_through_pct >= 70 THEN 'Good'
        WHEN sell_through_pct >= 60 THEN 'Needs Review'
        WHEN sell_through_pct >= 40 THEN 'Below Average'
        ELSE 'Critical'
    END AS performance_flag,

    -- Kelompok durasi
    CASE
        WHEN lease_length_days <= 7  THEN '1. 1-7 days (Flash)'
        WHEN lease_length_days <= 14 THEN '2. 8-14 days (Short)'
        WHEN lease_length_days <= 30 THEN '3. 15-30 days (Medium)'
        ELSE '4. 31+ days (Long)'
    END AS duration_bucket
FROM pop_up_events;

-- KPI utama
SELECT
    COUNT(*)                                                   AS events,
    COUNT(DISTINCT brand)                                      AS brands,
    COUNT(DISTINCT region)                                     AS regions,
    COUNT(DISTINCT city) FILTER (WHERE city <> 'Unknown')      AS cities,
    ROUND(SUM(revenue) / 1e6, 2)                               AS revenue_m,
    ROUND(AVG(revenue_per_day))                                AS avg_revenue_per_day,
    ROUND(AVG(sell_through_pct), 2)                            AS avg_sell_through_pct,
    ROUND(AVG(conversion_rate_pct), 2)                         AS avg_conversion_rate_pct
FROM v_event_metrics;

SELECT * FROM v_event_metrics ORDER BY revenue_per_day DESC LIMIT 20;