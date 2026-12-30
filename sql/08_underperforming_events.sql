-- 08_underperforming_events
-- Good >= 70 | Needs Review 60-70 | Below Average 40-60 | Critical < 40

-- A. Daftar event yang perlu ditinjau (sell-through < 70)
SELECT
    event_id, brand, city, region, event_type, location_type,
    lease_length_days, sell_through_pct, revenue, event_status, performance_flag
FROM v_event_metrics
WHERE performance_flag <> 'Good'
ORDER BY sell_through_pct ASC, revenue DESC;

-- B. Ringkasan per flag
SELECT
    performance_flag,
    COUNT(*)                                               AS total_events,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1)     AS pct_of_events,
    ROUND(AVG(sell_through_pct), 2)                        AS avg_sell_through_pct,
    ROUND(SUM(revenue) / 1e6, 1)                           AS revenue_m
FROM v_event_metrics
GROUP BY performance_flag
ORDER BY MIN(sell_through_pct) DESC;