#!/usr/bin/python3
from psycopg_pool import ConnectionPool
from psycopg.rows import dict_row
import os
from datetime import datetime
import time
import random


DB_HOST=os.getenv("DB_HOST")
DB_PORT=os.getenv("DB_PORT")
DB_USER=os.getenv("POSTGRES_APPUSER")
DB_PASSWORD=os.getenv("POSTGRES_APPPASS")
DB_NAME=os.getenv("POSTGRES_APPDB")
DB_URL=f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"

conn=ConnectionPool(conninfo=DB_URL, min_size=1, max_size=10, timeout=10)

while True:
    now=datetime.now()
    serial=random.randint(1, 1000)
    READ_QUERY="SELECT * FROM random"
    WRITE_QUERY=f"INSERT INTO random (serial,datetime) VALUES ({serial}, '{now}')"

    with conn.connection() as connection:
        with connection.cursor() as cursor:
            cursor.execute(WRITE_QUERY)

        with connection.cursor() as cursor:
            cursor.execute(READ_QUERY)
            rows=cursor.fetchall()
            with open("/var/www/html/index.html", "w") as f:
                for row in rows:
                    f.write(str(row) + "\n")
    time.sleep(60)
