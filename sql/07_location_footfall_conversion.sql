-- 07_location_footfall_conversion

SELECT
    location_type,
    COUNT(*)                              AS total_events,
    ROUND(AVG(avg_daily_footfall))        AS avg_footfall,
    ROUND(AVG(units_sold))                AS avg_units_sold,
    ROUND(AVG(conversion_rate_pct), 2)    AS avg_conversion_rate_pct,
    ROUND(AVG(revenue_per_day))           AS avg_revenue_per_day,
    ROUND(AVG(sell_through_pct), 1)       AS avg_sell_through_pct,
    ROUND(SUM(revenue) / 1e6, 1)          AS revenue_m
FROM v_event_metrics
GROUP BY location_type
ORDER BY avg_conversion_rate_pct DESC;

-- Apakah footfall memprediksi penjualan?
SELECT
    ROUND(CORR(avg_daily_footfall, units_sold)::NUMERIC, 3)         AS corr_footfall_units,
    ROUND(CORR(avg_daily_footfall, conversion_rate_pct)::NUMERIC, 3) AS corr_footfall_cvr
FROM v_event_metrics;

-- Key Insight:
-- High-Street: footfall tertinggi (sekitar 1.880/hari) tetapi conversion terendah (sekitar 4.2%).
-- Art/Design District: footfall terendah (sekitar 920) tetapi conversion tertinggi (sekitar 9.1%).
-- Unit terjual tidak berkorelasi dengan footfall (r sekitar 0), sehingga conversion turun
-- otomatis saat footfall naik. Footfall bukan prediktor penjualan di data ini.