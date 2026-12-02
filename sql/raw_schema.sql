CREATE SCHEMA IF NOT EXISTS raw;

CREATE TABLE raw.load_runs (
    run_id     text PRIMARY KEY,
    loader     text NOT NULL,
    file_rows  integer,          -- records in the input file, set by finish_run()
    started_at timestamptz NOT NULL DEFAULT now()
);

-- One row per line of the NOAA-style daily CSV. Values kept as text, exactly as sent.
CREATE TABLE raw.weather_csv (
    station       text,
    obs_date      text,
    prcp          text,
    tmax          text,
    tmin          text,
    source_file   text,
    source_line   integer,
    source_sha256 text,
    run_id        text REFERENCES raw.load_runs (run_id),
    loaded_at     timestamptz NOT NULL DEFAULT now()
);

-- One row per day in the saved API response. The whole JSON object is kept.
CREATE TABLE raw.weather_api (
    obs_date      text,
    record        jsonb,
    source_file   text,
    source_path   text,
    source_sha256 text,
    run_id        text REFERENCES raw.load_runs (run_id),
    loaded_at     timestamptz NOT NULL DEFAULT now()
);
