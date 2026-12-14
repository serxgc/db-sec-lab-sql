import psycopg2

pg = psycopg2.connect(host="localhost", dbname="postgres", user="postgres", password="postgres")

nombre = input("Nombre a buscar: ")
cur = pg.cursor()
cur.execute(f"SELECT id,nombre FROM usuarios WHERE nombre='{nombre}';")  # vulnerable
print(cur.fetchall())
