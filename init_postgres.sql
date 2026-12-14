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

-- Usuario de aplicación, mínimo privilegio
CREATE ROLE appuser LOGIN PASSWORD 'Fuerte#2025';
GRANT CONNECT ON DATABASE postgres TO appuser;
GRANT USAGE ON SCHEMA public TO appuser;
GRANT SELECT,INSERT,UPDATE,DELETE ON ALL TABLES IN SCHEMA public TO appuser;
