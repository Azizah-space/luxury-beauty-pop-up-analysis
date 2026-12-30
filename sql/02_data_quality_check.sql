-- 02_data_quality_check

-- Jumlah baris dan event unik
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT event_id) AS unique_events
FROM pop_up_events;

-- Nilai kosong
SELECT
    COUNT(*) FILTER (WHERE end_date IS NULL)                              AS null_end_date,
    COUNT(*) FILTER (WHERE city IS NULL OR city = 'Unknown')              AS missing_city,
    COUNT(*) FILTER (WHERE price_usd IS NULL OR units_sold IS NULL
                        OR sell_through_pct IS NULL)                      AS null_metrics
FROM pop_up_events;

-- Rentang nilai (untuk mendeteksi angka desimal yang salah terbaca)
SELECT
    MIN(price_usd)          AS min_price,     MAX(price_usd)          AS max_price,
    MIN(sell_through_pct)   AS min_st,        MAX(sell_through_pct)   AS max_st,
    MIN(lease_length_days)  AS min_days,      MAX(lease_length_days)  AS max_days,
    MIN(avg_daily_footfall) AS min_footfall,  MAX(avg_daily_footfall) AS max_footfall
FROM pop_up_events;

-- Event dengan sell-through sangat rendah
SELECT COUNT(*) AS st_below_40 FROM pop_up_events WHERE sell_through_pct < 40;

-- Cek encoding nama kota
SELECT DISTINCT city FROM pop_up_events ORDER BY city;