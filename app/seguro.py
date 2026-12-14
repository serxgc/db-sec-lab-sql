import psycopg2, os

pg = psycopg2.connect(
    host=os.getenv("PG_HOST", "postgres"), dbname="postgres",
    user=os.getenv("PG_APP_USER", "appuser"),
    password=os.getenv("PG_APP_PASS", "Fuerte#2025")
)

nombre = input("Nombre a buscar: ")
cur = pg.cursor()
cur.execute("SELECT id,nombre FROM usuarios WHERE nombre=%s", (nombre,))  # parametrizado
print(cur.fetchall())
