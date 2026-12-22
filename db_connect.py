import os
import psycopg2
from dotenv import load_dotenv

load_dotenv()

database_url = os.getenv("DATABASE_URL")

try:
    if not database_url:
        raise ValueError("DATABASE_URL is not set. Add it to your .env file.")

    if "sslmode=" in database_url:
        conn = psycopg2.connect(database_url)
    else:
        conn = psycopg2.connect(database_url, sslmode="require")

    cursor = conn.cursor()
    print("Connected to PostgreSQL successfully!")
    cursor.close()
    conn.close()

except Exception as e:
    print("Error:", e)