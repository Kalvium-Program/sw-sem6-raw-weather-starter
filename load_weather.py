"""Land the weather CSV and the saved weather API response in raw tables."""
import csv
import json

from db import connect, file_sha256, start_run

CSV_FILE = "inputs/weather_daily_2026-03.csv"
JSON_FILE = "inputs/weather_api_2026-03.json"


def load_csv(conn, path, run_id):
    count = 0
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            conn.execute(
                "INSERT INTO raw.weather_csv (station, obs_date, prcp, tmax, tmin) "
                f"VALUES ('{row['STATION']}', '{row['DATE']}', '{row['PRCP']}', "
                f"'{row['TMAX']}', '{row['TMIN']}')"
            )
            count += 1
    return count


def load_json(conn, path, run_id):
    with open(path, encoding="utf-8") as f:
        days = json.load(f)["days"]
    for day in days:
        conn.execute(
            "INSERT INTO raw.weather_api (obs_date, record) "
            f"VALUES ('{day['date']}', '{json.dumps(day)}')"
        )
    return len(days)


if __name__ == "__main__":
    for name, loader, path in [("weather_csv", load_csv, CSV_FILE), ("weather_api", load_json, JSON_FILE)]:
        with connect() as conn:
            run_id = start_run(conn, name)
            rows = loader(conn, path, run_id)
            print(f"{name}: loaded {rows} rows from {path} (run {run_id})")
