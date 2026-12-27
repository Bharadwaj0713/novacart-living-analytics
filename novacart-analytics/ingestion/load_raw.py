from datetime import datetime, timezone
from pathlib import Path
import pandas as pd
import psycopg2
from psycopg2.extras import execute_values

BASE_DIR = Path(__file__).resolve().parent.parent
RAW_DIR = BASE_DIR / "data" / "raw"

DB_HOST = "localhost"
DB_PORT = 5432
DB_NAME = "novacart"
DB_USER = "postgres"
DB_PASS = "bharadwaj0713"  # pgAdmin lo vadina postgres password ikkada pettu

tables = [
    "orders",
    "order_items",
    "customers",
    "products",
    "campaigns",
    "web_funnel_daily",
]

conn = psycopg2.connect(
    host=DB_HOST,
    port=DB_PORT,
    dbname=DB_NAME,
    user=DB_USER,
    password=DB_PASS,
)

try:
    with conn.cursor() as cur:
        loaded_at = datetime.now(timezone.utc)

        for t in tables:
            csv_path = RAW_DIR / f"{t}.csv"
            df = pd.read_csv(csv_path)
            df["_loaded_at"] = loaded_at

            # NaN/NaT values ni SQL NULL (None) ga marchadam
            df = df.where(pd.notnull(df), None)

            cols = list(df.columns)
            col_defs = ", ".join(
                f'"{c}" TIMESTAMPTZ' if c == "_loaded_at" else f'"{c}" TEXT'
                for c in cols
            )
            col_list = ", ".join(f'"{c}"' for c in cols)

            cur.execute(f'DROP TABLE IF EXISTS raw."{t}";')
            cur.execute(f'CREATE TABLE raw."{t}" ({col_defs});')

            rows = [tuple(r) for r in df.itertuples(index=False, name=None)]
            execute_values(
                cur,
                f'INSERT INTO raw."{t}" ({col_list}) VALUES %s',
                rows,
                page_size=5000,
            )
            print(f"raw.{t}: {len(rows):,} rows")

    conn.commit()
    print("All 6 raw tables loaded successfully.")
except Exception:
    conn.rollback()
    raise
finally:
    conn.close()