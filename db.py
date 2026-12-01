"""Prepared connection helpers. You do not need to change this file."""
import hashlib
import os
from datetime import datetime

import psycopg

DATABASE_URL = os.environ.get("DATABASE_URL", "postgresql://de:de@localhost:5432/bikes")


def connect():
    """One connection = one transaction. It commits on success and rolls back on error."""
    return psycopg.connect(DATABASE_URL)


def start_run(conn, loader):
    """Record this load in raw.load_runs and return its run ID."""
    run_id = f"{loader}-{datetime.now():%Y%m%d-%H%M%S}"
    conn.execute("INSERT INTO raw.load_runs (run_id, loader) VALUES (%s, %s)", (run_id, loader))
    return run_id


def file_sha256(path):
    """Fingerprint of the exact input bytes."""
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()
