-- 05_revenue_by_region

SELECT
    region,
    COUNT(*)                                   AS total_events,
    ROUND(SUM(revenue) / 1e6, 1)               AS revenue_m,
    ROUND(AVG(revenue))                        AS avg_revenue_per_event,
    ROUND(AVG(revenue_per_day))                AS avg_revenue_per_day,
    ROUND(AVG(sell_through_pct), 2)            AS avg_sell_through_pct,
    ROUND((STDDEV(sell_through_pct) / SQRT(COUNT(*)))::NUMERIC, 2) AS st_std_error,
    ROUND(AVG(avg_daily_footfall))             AS avg_footfall,
    ROUND(AVG(conversion_rate_pct), 2)         AS avg_conversion_rate_pct
FROM v_event_metrics
GROUP BY region
ORDER BY revenue_m DESC;

-- Key Insight:
-- Revenue per region relatif seimbang (89.0, 86.5, 75.7, 74.3, 73.2 juta USD).
-- Middle East punya sell-through tertinggi (sekitar 73.9%), tetapi selisihnya dengan region lain
-- (sekitar 72.6-73.6%) masih dalam batas noise (st_std_error sekitar 0.7), jadi belum bisa disebut sinyal permintaan.