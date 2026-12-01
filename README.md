# Raw landing practice: weather (mentor demo)

Needs Docker Desktop (with Compose), Python 3.12 or newer and Git. Everything runs on your laptop.

```bash
docker compose up -d --wait          # PostgreSQL 16 on localhost:5432, raw schema created
python3 -m venv .venv
source .venv/bin/activate            # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

Look at the raw schema:

```bash
docker compose exec db psql -U de -d bikes -c "\dt raw.*"
```

Run the loader, then query what landed:

```bash
python load_weather.py
docker compose exec db psql -U de -d bikes -f /sql/trace.sql
```

Start again from an empty database: `docker compose down -v`, then `docker compose up -d --wait`.
