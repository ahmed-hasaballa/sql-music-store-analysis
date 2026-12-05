"""Run a .sql file against the Chinook database and print the result.

Usage: python run_query.py queries/01_top_customers.sql
"""
import sqlite3
import sys
from pathlib import Path

import pandas as pd

DB = Path(__file__).parent / "data" / "chinook.sqlite"

if len(sys.argv) != 2:
    sys.exit(__doc__)

sql = Path(sys.argv[1]).read_text(encoding="utf-8")
with sqlite3.connect(DB) as con:
    print(pd.read_sql_query(sql, con).to_string(index=False))
