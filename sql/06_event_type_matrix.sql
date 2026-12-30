-- 06_event_type_matrix

-- A. Perbandingan format event
SELECT
    event_type,
    COUNT(*)                                          AS total_events,
    ROUND(AVG(lease_length_days))                     AS avg_duration_days,
    ROUND(SUM(revenue) / 1e6, 1)                      AS revenue_m,
    ROUND(SUM(revenue) * 100.0 / SUM(SUM(revenue)) OVER (), 1) AS revenue_share_pct,
    ROUND(AVG(sell_through_pct), 1)                   AS avg_sell_through_pct,
    ROUND(AVG(revenue_per_day))                       AS avg_revenue_per_day,
    ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY revenue_per_day))::NUMERIC) AS median_revenue_per_day,
    ROUND(AVG(conversion_rate_pct), 2)                AS avg_conversion_rate_pct
FROM v_event_metrics
GROUP BY event_type
ORDER BY revenue_m DESC;

-- B. Pengaruh durasi (untuk menguji bias revenue per hari)
SELECT
    duration_bucket,
    COUNT(*)                          AS events,
    ROUND(AVG(sell_through_pct), 1)   AS avg_sell_through_pct,
    ROUND(AVG(revenue))               AS avg_revenue_per_event,
    ROUND(AVG(revenue_per_day))       AS avg_revenue_per_day
FROM v_event_metrics
GROUP BY duration_bucket
ORDER BY duration_bucket;

-- C. Korelasi durasi
SELECT
    ROUND(CORR(lease_length_days, revenue)::NUMERIC, 3)         AS corr_days_revenue,
    ROUND(CORR(lease_length_days, revenue_per_day)::NUMERIC, 3) AS corr_days_rev_per_day
FROM v_event_metrics;

-- Key Insight:
-- Share revenue antar format hampir merata (sekitar 19-21%).
-- Revenue per event hampir tidak naik seiring durasi (korelasi sekitar 0.04), sehingga revenue per hari
-- otomatis tinggi untuk event pendek (korelasi sekitar -0.40). Bandingkan format hanya dalam kelompok durasi yang sama.
