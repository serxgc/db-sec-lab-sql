USE tienda;
CREATE TABLE pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  producto VARCHAR(50) NOT NULL,
  cantidad INT NOT NULL
);
INSERT INTO pedidos (producto, cantidad) VALUES
 ('Teclado',2),('Raton',1),('Monitor',3);

-- Usuario de aplicación, mínimo privilegio
CREATE USER 'app'@'%' IDENTIFIED BY 'Fuerte#2025';
GRANT SELECT,INSERT,UPDATE,DELETE ON tienda.* TO 'app'@'%';
