USE tienda;
CREATE TABLE pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  producto VARCHAR(50) NOT NULL,
  cantidad INT NOT NULL
);
INSERT INTO pedidos (producto, cantidad) VALUES
 ('Teclado',2),('Raton',1),('Monitor',3);
