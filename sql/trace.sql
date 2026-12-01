\echo '== Rows per source and run =='
SELECT 'weather_csv' AS source, source_file, run_id, count(*) AS rows
FROM raw.weather_csv GROUP BY source_file, run_id
UNION ALL
SELECT 'weather_api', source_file, run_id, count(*)
FROM raw.weather_api GROUP BY source_file, run_id
ORDER BY source;

\echo '== Trace 3 March in both sources =='
SELECT obs_date, prcp, source_file, source_line, run_id
FROM raw.weather_csv WHERE obs_date = '2026-03-03';

SELECT obs_date, record->>'summary' AS summary, source_file, source_path, run_id
FROM raw.weather_api WHERE obs_date = '2026-03-03';
