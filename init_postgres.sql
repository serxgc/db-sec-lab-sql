CREATE TABLE usuarios (
  id SERIAL PRIMARY KEY,
  nombre TEXT NOT NULL,
  email TEXT NOT NULL,
  password TEXT NOT NULL
);
INSERT INTO usuarios (nombre, email, password) VALUES
 ('alice','alice@tienda.local','alice123'),
 ('bob','bob@tienda.local','bob456'),
 ('carol','carol@tienda.local','carol789');
