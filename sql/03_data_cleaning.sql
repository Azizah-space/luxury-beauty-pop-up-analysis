-- 03_data_cleaning

-- Perbaikan encoding
UPDATE pop_up_events SET city = 'Bogotá'    WHERE city = 'BogotÃ¡';
UPDATE pop_up_events SET city = 'São Paulo' WHERE city = 'SÃ£o Paulo';

-- Label kota kosong sebagai 'Unknown'
UPDATE pop_up_events SET city = 'Unknown' WHERE city IS NULL;

-- Verifikasi encoding
SELECT
    COUNT(*) FILTER (WHERE city = 'BogotÃ¡')   AS encoding_bogota,
    COUNT(*) FILTER (WHERE city = 'SÃ£o Paulo') AS encoding_sao_paulo
FROM pop_up_events;

-- Status event
ALTER TABLE pop_up_events ADD COLUMN IF NOT EXISTS event_status VARCHAR(20);

UPDATE pop_up_events
SET event_status = CASE
    WHEN end_date IS NULL THEN 'Ongoing/TBC'
    ELSE 'Completed'
END;

-- Verifikasi
SELECT event_status, COUNT(*) AS total
FROM pop_up_events
GROUP BY event_status;