INSERT INTO clientes
(nombre, apellido, email)
VALUES
('Juan', 'Perez', 'juan@gmail.com'),
('Martin', 'Gomez', 'martin@gmail.com'),
('Lucia', 'Fernandez', 'lucia@gmail.com'),
('Carlos', 'Rodriguez', 'carlos@gmail.com'),
('Sofia', 'Lopez', 'sofia@gmail.com');


-- PRODUCTOS

INSERT INTO productos
(nombre, categoria, precio)
VALUES
('Guitarra electrica', 'Guitarras', 450000),
('Bajo electrico', 'Bajos', 520000),
('Bateria acustica', 'Percusion', 850000),
('Teclado musical', 'Teclados', 380000),
('Amplificador', 'Amplificacion', 250000);


-- VENTAS

INSERT INTO ventas
(id_cliente, id_producto, cantidad, fecha)
VALUES
(1, 1, 1, '2026-11-01'),
(2, 2, 1, '2026-11-03'),
(3, 3, 1, '2026-11-05'),
(4, 4, 2, '2026-11-08'),
(5, 5, 1, '2026-11-10');
