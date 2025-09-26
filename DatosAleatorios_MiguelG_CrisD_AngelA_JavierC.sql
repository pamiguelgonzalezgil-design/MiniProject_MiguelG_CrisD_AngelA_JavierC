USE music;
-- =========================
-- USUARIOS (15 registros)
-- =========================
INSERT INTO usuarios ( Publicmbredeusuario, Publicmbre, apellidos, fechanaci, mail, telefoPublic, pais) VALUES
( 'juanito23', 'Juan', 'Pérez', '1990-05-12', 'juan@gmail.com', '600111222', 'España'),
('maria_89', 'María', 'López', '1989-07-20', 'maria@gmail.com', '600111223', 'México'),
( 'carlos90', 'Carlos', 'Ramírez', '1990-02-15', 'carlos@hotmail.com', '600111224', 'Chile'),
('luisa23', 'Luisa', 'Gómez', '1995-03-10', 'luisa@gmail.com', '600111225', 'Argentina'),
( 'andres77', 'Andrés', 'Martínez', '1980-09-05', 'andres@yahoo.com', '600111226', 'España'),
( 'sofia21', 'Sofía', 'Fernández', '1999-11-01', 'sofia@hotmail.com', '600111227', 'Colombia'),
( 'pedro12', 'Pedro', 'Jiménez', '1992-08-14', 'pedro@gmail.com', '600111228', 'México'),
( 'ana24', 'Ana', 'Torres', '1994-01-18', 'ana@hotmail.com', '600111229', 'Chile'),
( 'jorge55', 'Jorge', 'Castro', '1985-04-21', 'jorge@yahoo.com', '600111230', 'Argentina'),
( 'valeria09', 'Valeria', 'Mendoza', '2000-06-30', 'valeria@gmail.com', '600111231', 'España'),
( 'raulito', 'Raúl', 'Morales', '1997-07-25', 'raul@gmail.com', '600111232', 'México'),
( 'martina89', 'Martina', 'Ríos', '1991-12-09', 'martina@hotmail.com', '600111233', 'Chile'),
( 'felipe77', 'Felipe', 'Domínguez', '1987-02-28', 'felipe@yahoo.com', '600111234', 'Colombia'),
( 'isabel01', 'Isabel', 'Ortiz', '1996-10-16', 'isabel@gmail.com', '600111235', 'España'),
( 'diego22', 'Diego', 'Navarro', '1993-11-19', 'diego@hotmail.com', '600111236', 'Argentina');

-- =========================
-- ARTISTAS (15 registros)
-- =========================
INSERT INTO artistas (Publicmbre_artistico, pais, Publicmbre, mail, IBAN, tel) VALUES
('Shiny Beats', 'España', 'Carlos Sánchez', 'shiny@gmail.com', 'ES9820385778983000760236', '600111111'),
('La Voz Latina', 'México', 'María Ruiz', 'vozlatina@gmail.com', 'MX1234567890123456789012', '600111112'),
('Rock Masters', 'Argentina', 'Luis Pérez', 'rockmasters@yahoo.com', 'AR7654321098765432109876', '600111113'),
('Electro Vibes', 'Chile', 'Ana Torres', 'electro@gmail.com', 'CL0987654321098765432109', '600111114'),
('Reggaeton Flow', 'Colombia', 'Javier López', 'flow@gmail.com', 'CO4567890123456789012345', '600111115'),
('Jazz Soul', 'España', 'Lucía Martínez', 'jazzsoul@gmail.com', 'ES7654321098765432109876', '600111116'),
('Trap King', 'México', 'Pedro Ramírez', 'trapking@gmail.com', 'MX6543210987654321098765', '600111117'),
('Indie Dreams', 'Argentina', 'Camila Fernández', 'indiedreams@gmail.com', 'AR2345678901234567890123', '600111118'),
('Pop Star', 'Chile', 'Jorge Castro', 'popstar@gmail.com', 'CL5432109876543210987654', '600111119'),
('Rap Crew', 'Colombia', 'Andrés Gómez', 'rapcrew@gmail.com', 'CO8765432109876543210987', '600111120'),
('Melodic Sound', 'España', 'Valeria Torres', 'melodicsound@gmail.com', 'ES3456789012345678901234', '600111121'),
('Acoustic Band', 'México', 'Raúl Morales', 'acoustic@gmail.com', 'MX4321098765432109876543', '600111122'),
('Salsa Boom', 'Colombia', 'Martina Ríos', 'salsa@gmail.com', 'CO9876543210987654321098', '600111123'),
('Urban Beats', 'Argentina', 'Felipe Domínguez', 'urbanbeats@gmail.com', 'AR5678901234567890123456', '600111124'),
('Classical Touch', 'España', 'Isabel Navarro', 'classical@gmail.com', 'ES6789012345678901234567', '600111125');

-- =========================
-- GENERO (15 registros)
-- =========================
INSERT INTO genero (idgenero, Publicmbre) VALUES
(1, 'Pop'),
(2, 'Rock'),
(3, 'Jazz'),
(4, 'Hip-Hop'),
(5, 'Electrónica'),
(6, 'Reggaetón'),
(7, 'Clásica'),
(8, 'Indie'),
(9, 'Country'),
(10, 'Metal');

-- =========================
-- ALBUMES (15 registros)
-- =========================
INSERT INTO albumes (idalbumes, Publicmbre, fecha_creacion, discografica, albumescol) VALUES
(1, 'Luz del Sol', '2018-06-01', 'Sony Music', 'Disponible'),
(2, 'Vibraciones', '2019-03-10', 'Universal', 'Disponible'),
(3, 'Rock Inmortal', '2020-09-15', 'Warner', 'Disponible'),
(4, 'Electro Dreams', '2021-11-05', 'EMI', 'Disponible'),
(5, 'Flow LatiPublic', '2020-07-25', 'Sony Music', 'Disponible'),
(6, 'Jazz Nights', '2017-01-30', 'Blue Publicte', 'Disponible'),
(7, 'Trap Life', '2022-05-12', 'Universal', 'Disponible'),
(8, 'Indie Love', '2019-12-20', 'Sony Music', 'Disponible'),
(9, 'Pop Explosion', '2021-02-18', 'Warner', 'Disponible'),
(10, 'Rap Real', '2018-10-07', 'EMI', 'Disponible'),
(11, 'Melodic Journey', '2016-04-25', 'Universal', 'Disponible'),
(12, 'Acoustic Soul', '2020-08-14', 'Sony Music', 'Disponible'),
(13, 'Salsa Caliente', '2019-06-11', 'Universal', 'Disponible'),
(14, 'Urban Streets', '2022-01-19', 'Warner', 'Disponible'),
(15, 'Classic Gold', '2015-09-09', 'EMI', 'Disponible');

-- =========================
-- CANCIONES (15 registros)
-- =========================
INSERT INTO canciones (idcanciones, Publicmbre, duracion, bpm, albumes_idalbumes, genero_idgenero) VALUES
(1, 'Amanecer', 210, 120, 1, 1),       -- Pop
(2, 'Publicche Eterna', 180, 128, 1, 2),   -- Rock
(3, 'Ritmo Salvaje', 200, 95, 2, 6),   -- Reggaetón
(4, 'Electric Love', 240, 130, 2, 5),  -- Electrónica
(5, 'Perreo Intenso', 220, 98, 3, 6),  -- Reggaetón
(6, 'Smooth Jazz', 300, 80, 3, 3),     -- Jazz
(7, 'Trap del Barrio', 190, 140, 4, 4),-- Hip-Hop
(8, 'Indie Sky', 260, 110, 4, 8),      -- Indie
(9, 'Pop Forever', 210, 118, 5, 1),    -- Pop
(10, 'Rap de Calle', 230, 90, 5, 4),   -- Hip-Hop
(11, 'Melodic Flow', 280, 100, 6, 2),  -- Rock
(12, 'Guitarra Acústica', 240, 85, 6, 10), -- Metal (ejemplo de mezcla)
(13, 'Baila Salsa', 210, 92, 7, 6),    -- Reggaetón
(14, 'Urban Beat', 200, 105, 7, 4),    -- Hip-Hop
(15, 'Sinfonía Public.1', 600, 60, 8, 7);  -- Clásica



-- =========================
-- PLAYLISTS (15 registros)
-- =========================
INSERT INTO playlists (idplaylists, nombre, fecha_creacion, numero_canciones, privado, duracion_total, usuarios_idusuarios) VALUES
(1, 'Top Hits', '2022-01-10', 10, 'Public', 2100, 1),
(2, 'Relax', '2022-02-15', 8, 'Private', 1800, 2),
(3, 'Workout', '2022-03-20', 12, 'Public', 2500, 3),
(4, 'Party', '2022-04-05', 15, 'Public', 3200, 4),
(5, 'Románticas', '2022-05-01', 9, 'Private', 1900, 5),
(6, 'Jazz Time', '2022-06-12', 7, 'Public', 2100, 6),
(7, 'Reggaeton Mix', '2022-07-07', 10, 'Public', 2200, 7),
(8, 'Indie Love', '2022-08-19', 11, 'Private', 2300, 8),
(9, 'Trap Session', '2022-09-23', 13, 'Public', 2800, 9),
(10, 'Rap Underground', '2022-10-30', 8, 'Private', 2000, 10),
(11, 'Salsa Party', '2022-11-25', 12, 'Public', 2600, 11),
(12, 'Urban Beats', '2023-01-02', 10, 'Private', 2400, 12),
(13, 'Clásicos', '2023-02-10', 15, 'Public', 6000, 13),
(14, 'Bachata Love', '2023-03-15', 9, 'Private', 2100, 14),
(15, 'Cumbia Mix', '2023-04-20', 10, 'Public', 2200, 15);


-- =========================
-- SUSCRIPCIONES (15 registros)
-- =========================
INSERT INTO suscripciones (idsuscripciones, tipo, fecha_incio, fecha_fin, metodo_pago, precio_mensual, estado_sus, usuarios_idusuarios) VALUES
(1, 'gratis', '2022-01-01', '2022-12-31', 'Tarjeta', 0.00, 'Activa', 1),
(2, 'premium', '2022-02-01', '2023-01-31', 'Tarjeta', 9.99, 'Activa', 2),
(3, 'familiar', '2022-03-01', '2023-02-28', 'PayPal', 4.99, 'Activa', 3),
(4, 'estudiante', '2022-04-01', '2023-03-31', 'Tarjeta', 4.99, 'Activa', 4),
(5, 'premium', '2022-05-01', '2023-04-30', 'PayPal', 9.99, 'Activa', 5),
(6, 'gratis', '2022-06-01', '2023-05-31', 'Tarjeta', 0.00, 'Activa', 6),
(7, 'familiar', '2022-07-01', '2023-06-30', 'Tarjeta', 4.99, 'Activa', 7),
(8, 'estudiante', '2022-08-01', '2023-07-31', 'PayPal', 4.99, 'Activa', 8),
(9, 'premium', '2022-09-01', '2023-08-31', 'Tarjeta', 9.99, 'Activa', 9),
(10, 'gratis', '2022-10-01', '2023-09-30', 'Tarjeta', 0.00, 'Activa', 10),
(11, 'familiar', '2022-11-01', '2023-10-31', 'PayPal', 4.99, 'Activa', 11),
(12, 'premium', '2022-12-01', '2023-11-30', 'Tarjeta', 9.99, 'Activa', 12),
(13, 'estudiante', '2023-01-01', '2023-12-31', 'PayPal', 4.99, 'Activa', 13),
(14, 'gratis', '2023-02-01', '2023-12-31', 'Tarjeta', 0.00, 'Activa', 14),
(15, 'familiar', '2023-03-01', '2024-02-29', 'Tarjeta', 4.99, 'Activa', 15);




-- =========================
-- LIKES (15 registros)
-- =========================
INSERT INTO likes (idlikes, fecha) VALUES
(1, '2022-01-05 10:30:00'),
(2, '2022-01-06 12:45:00'),
(3, '2022-01-07 15:20:00'),
(4, '2022-01-08 09:10:00'),
(5, '2022-01-09 18:40:00'),
(6, '2022-01-10 20:00:00'),
(7, '2022-01-11 11:05:00'),
(8, '2022-01-12 14:25:00'),
(9, '2022-01-13 17:55:00'),
(10, '2022-01-14 19:30:00'),
(11, '2022-01-15 21:10:00'),
(12, '2022-01-16 13:45:00'),
(13, '2022-01-17 16:15:00'),
(14, '2022-01-18 22:20:00'),
(15, '2022-01-19 08:50:00');

-- =========================
-- HISTORIAL DE REPRODUCCION (15 registros)
-- =========================
INSERT INTO historial_de_repoduccion (idhistorial_de_repoduccion, fecha_reproduccion, duracion, dispositivo, usuarios_idusuarios, canciones_idcanciones) VALUES
(1, '2022-01-01 10:00:00', 210, 'Móvil', 1, 1),
(2, '2022-01-02 12:00:00', 180, 'PC', 1, 2),
(3, '2022-01-03 14:00:00', 200, 'Tablet', 1, 3),
(4, '2022-01-04 16:00:00', 240, 'Móvil', 1, 4),
(5, '2022-01-05 18:00:00', 220, 'PC', 1, 5),
(6, '2022-01-06 20:00:00', 300, 'Móvil', 1, 6),
(7, '2022-01-07 22:00:00', 190, 'Tablet', 1, 7),
(8, '2022-01-08 09:00:00', 260, 'PC', 1, 8),
(9, '2022-01-09 11:00:00', 210, 'Móvil', 1, 9),
(10, '2022-01-10 13:00:00', 230, 'PC', 1, 10),
(11, '2022-01-11 15:00:00', 280, 'Móvil', 1, 11),
(12, '2022-01-12 17:00:00', 240, 'Tablet', 1, 12),
(13, '2022-01-13 19:00:00', 210, 'PC', 1, 13),
(14, '2022-01-14 21:00:00', 200, 'Móvil', 1, 14),
(15, '2022-01-15 23:00:00', 600, 'PC', 1, 15);


-- =========================
-- ANUNCIOS (15 registros)
-- =========================
INSERT INTO anuncios (idanuncios, nombre_campaña, empresa, fecha_inicio, fecha_fin, precio_campaña, canciones_idcanciones) VALUES
(1, 'Campaña VeraPublic', 'Coca-Cola', '2022-06-01', '2022-06-30', 5000.00, 1),
(2, 'Navidad Feliz', 'Amazon', '2022-12-01', '2022-12-31', 7000.00, 2),
(3, 'Back to School', 'Nike', '2022-08-01', '2022-08-31', 6000.00, 3),
(4, 'Black Friday', 'Apple', '2022-11-20', '2022-11-30', 1000.00, 4),
(5, 'San Valentín', 'Zara', '2022-02-01', '2022-02-14', 4000.00, 5),
(6, 'Halloween', 'Samsung', '2022-10-01', '2022-10-31', 5500.00, 6),
(7, 'VeraPublic Cool', 'Pepsi', '2022-07-01', '2022-07-31', 4800.00, 7),
(8, 'Primavera Moda', 'H&M', '2022-04-01', '2022-04-30', 4500.00, 8);
