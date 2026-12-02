\echo '== Did every row in each file land? (file rows vs loaded rows) =='
SELECT r.run_id, r.file_rows,
       (SELECT count(*) FROM raw.weather_csv x WHERE x.run_id = r.run_id)
     + (SELECT count(*) FROM raw.weather_api x WHERE x.run_id = r.run_id) AS loaded_rows
FROM raw.load_runs r ORDER BY r.run_id;

\echo '== Rows per source, file and run =='
SELECT 'weather_csv' AS source, source_file, left(source_sha256, 12) AS sha256_start, run_id, count(*) AS rows
FROM raw.weather_csv GROUP BY source_file, source_sha256, run_id
UNION ALL
SELECT 'weather_api', source_file, left(source_sha256, 12), run_id, count(*)
FROM raw.weather_api GROUP BY source_file, source_sha256, run_id
ORDER BY source;

\echo '== Trace 3 March in both sources =='
SELECT obs_date, prcp, source_file, source_line, run_id
FROM raw.weather_csv WHERE obs_date = '2026-03-03';

SELECT obs_date, record->>'summary' AS summary, source_file, source_path, run_id
FROM raw.weather_api WHERE obs_date = '2026-03-03';
