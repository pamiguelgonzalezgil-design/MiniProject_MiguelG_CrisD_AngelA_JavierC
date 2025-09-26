-- 1. Listar todas las canciones con el nombre de su álbum y artista.
SELECT c.nombre AS cancion, a.nombre AS album, ar.nombre_artistico AS artista
FROM canciones c
JOIN albumes a ON c.albumes_idalbumes = a.idalbumes
JOIN artistas ar ON a.idalbumes = ar.idartistas;

-- 2. Mostrar usuarios y el plan al que están suscritos.
SELECT u.nombredeusuario, s.tipo AS plan
FROM usuarios u
JOIN suscripciones s ON u.nombre = u.nombre AND u.nombredeusuario = u.nombredeusuario AND s.usuarios_idusuarios = u.nombredeusuario;

-- 3. Ver playlists de cada usuario junto con cuántas canciones contiene.
SELECT p.nombre, u.nombredeusuario, p.numero_canciones
FROM playlists p
JOIN usuarios u ON p.usuarios_idusuarios = u.nombredeusuario;

-- 4. Listar historial de reproduccion con nombre de usuario y canción.
SELECT h.idhistorial_de_repoduccion, u.nombredeusuario, c.nombre AS cancion, h.fecha_reproduccion
FROM historial_de_repoduccion h
JOIN usuarios u ON h.usuarios_idusuarios = u.nombredeusuario
JOIN canciones c ON h.canciones_idcanciones = c.idcanciones;

-- 5. Mostrar canciones y si tienen "likes", junto con el usuario que dio like.
SELECT c.nombre, l.idlikes, u.nombredeusuario
FROM canciones c
LEFT JOIN likes l ON c.idcanciones = l.idlikes
LEFT JOIN usuarios u ON u.nombredeusuario = l.idlikes;

-- 6. Usuarios que tienen más de 1 playlist.
SELECT u.nombredeusuario, COUNT(p.idplaylists) AS cantidad_playlists
FROM usuarios u
JOIN playlists p ON u.nombredeusuario = p.usuarios_idusuarios
GROUP BY u.nombredeusuario
HAVING COUNT(p.idplaylists) > 1;

-- 7. Canciones con más reproducciones que el promedio global.
SELECT c.nombre, COUNT(h.idhistorial_de_repoduccion) AS total_reps
FROM canciones c
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY c.nombre
HAVING COUNT(h.idhistorial_de_repoduccion) > (
    SELECT AVG(reps) FROM (
        SELECT COUNT(*) AS reps
        FROM historial_de_repoduccion
        GROUP BY canciones_idcanciones
    ) t
);

-- 8. Artistas con al menos un álbum que tenga más de 3 canciones.
SELECT ar.nombre_artistico, a.nombre AS album
FROM artistas ar
JOIN albumes a ON ar.nombre = a.nombre
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
GROUP BY ar.nombre_artistico, a.nombre
HAVING COUNT(c.idcanciones) > 3;

-- 9. Usuarios que dieron like a la canción más popular.
SELECT DISTINCT u.nombredeusuario
FROM usuarios u
JOIN likes l ON u.nombredeusuario = l.idlikes
WHERE l.idlikes IN (
    SELECT canciones_idcanciones
    FROM historial_de_repoduccion
    GROUP BY canciones_idcanciones
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

-- 10. Canciones reproducidas por más de 2 usuarios distintos.
SELECT c.nombre, COUNT(DISTINCT h.usuarios_idusuarios) AS usuarios
FROM canciones c
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY c.nombre
HAVING COUNT(DISTINCT h.usuarios_idusuarios) > 2;

-- 11. Top 5 canciones más reproducidas.
SELECT c.nombre, COUNT(h.idhistorial_de_repoduccion) AS reproducciones
FROM canciones c
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY c.nombre
ORDER BY reproducciones DESC
LIMIT 5;

-- 12. Cantidad total de likes por artista.
SELECT ar.nombre_artistico, COUNT(l.idlikes) AS total_likes
FROM artistas ar
JOIN albumes a ON ar.nombre = a.nombre
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
LEFT JOIN likes l ON c.idcanciones = l.idlikes
GROUP BY ar.nombre_artistico;

-- 13. Promedio de duración de canciones por género.
SELECT g.nombre AS genero, AVG(c.duracion) AS duracion_promedio
FROM genero g
JOIN canciones c ON g.idgenero = c.genero_idgenero
GROUP BY g.nombre;

-- 14. Número de usuarios suscritos a cada plan.
SELECT s.tipo, COUNT(s.usuarios_idusuarios) AS total
FROM suscripciones s
GROUP BY s.tipo;

-- 15. El usuario con más reproducciones en el historial.
SELECT u.nombredeusuario, COUNT(h.idhistorial_de_repoduccion) AS total
FROM usuarios u
JOIN historial_de_repoduccion h ON u.nombredeusuario = h.usuarios_idusuarios
GROUP BY u.nombredeusuario
ORDER BY total DESC
LIMIT 1;

-- 16. Las 10 canciones más reproducidas.
SELECT c.nombre, COUNT(h.idhistorial_de_repoduccion) AS total
FROM canciones c
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY c.nombre
ORDER BY total DESC
LIMIT 10;

-- 17. Usuarios que tienen plan activo.
SELECT u.nombredeusuario, s.estado_sus
FROM usuarios u
JOIN suscripciones s ON s.usuarios_idusuarios = u.nombredeusuario
WHERE s.estado_sus = 'Activa';
SELECT * FROM SUSCRIPCIONES;
-- 18. Listar las playlists con su cantidad respectiva de canciones.
SELECT nombre, numero_canciones
FROM playlists;

-- 19. Listar las canciones reproducidas el último mes.
SELECT c.nombre, h.fecha_reproduccion
FROM canciones c
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
WHERE h.fecha_reproduccion >= DATE_SUB(NOW(), INTERVAL 1 MONTH);

-- 20. Usuarios que escucharon un mismo artista más de 2 veces.
SELECT u.nombredeusuario, ar.nombre_artistico, COUNT(*) AS veces
FROM historial_de_repoduccion h
JOIN usuarios u ON h.usuarios_idusuarios = u.nombredeusuario
JOIN canciones c ON h.canciones_idcanciones = c.idcanciones
JOIN albumes a ON c.albumes_idalbumes = a.idalbumes
JOIN artistas ar ON a.nombre = ar.nombre
GROUP BY u.nombredeusuario, ar.nombre_artistico
HAVING COUNT(*) > 2;

-- 21. Canciones con duración mayor al promedio.
SELECT nombre, duracion
FROM canciones
WHERE duracion > (SELECT AVG(duracion) FROM canciones);

-- 22. Álbum con más reproducciones totales.
SELECT a.nombre, COUNT(h.idhistorial_de_repoduccion) AS total
FROM albumes a
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY a.nombre
ORDER BY total DESC
LIMIT 1;

-- 23. Género musical más popular según reproducciones.
SELECT g.nombre, COUNT(h.idhistorial_de_repoduccion) AS total
FROM genero g
JOIN canciones c ON g.idgenero = c.genero_idgenero
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY g.nombre
ORDER BY total DESC
LIMIT 1;

-- 24. Usuario con más likes dados.
SELECT u.nombredeusuario, COUNT(l.idlikes) AS total
FROM usuarios u
JOIN likes l ON u.nombredeusuario = l.idlikes
GROUP BY u.nombredeusuario
ORDER BY total DESC
LIMIT 1;

-- 25. Canciones que nunca han sido reproducidas.
SELECT c.nombre
FROM canciones c
LEFT JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
WHERE h.idhistorial_de_repoduccion IS NULL;

-- 26. Playlists con canciones de más de 2 géneros diferentes.
SELECT p.nombre, COUNT(DISTINCT g.idgenero) AS generos
FROM playlists p
JOIN canciones c ON p.idplaylists = c.idcanciones
JOIN genero g ON c.genero_idgenero = g.idgenero
GROUP BY p.nombre
HAVING COUNT(DISTINCT g.idgenero) > 2;

-- 27. Usuarios que escucharon canciones de al menos 3 artistas distintos.
SELECT u.nombredeusuario, COUNT(DISTINCT ar.nombre_artistico) AS artistas
FROM usuarios u
JOIN historial_de_repoduccion h ON u.nombredeusuario = h.usuarios_idusuarios
JOIN canciones c ON h.canciones_idcanciones = c.idcanciones
JOIN albumes a ON c.albumes_idalbumes = a.idalbumes
JOIN artistas ar ON a.nombre = ar.nombre
GROUP BY u.nombredeusuario
HAVING COUNT(DISTINCT ar.nombre_artistico) >= 3;

-- 28. Ranking de artistas por número de oyentes únicos.
SELECT ar.nombre_artistico, COUNT(DISTINCT h.usuarios_idusuarios) AS oyentes
FROM artistas ar
JOIN albumes a ON ar.nombre = a.nombre
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY ar.nombre_artistico
ORDER BY oyentes DESC;

-- 29. Plan con mayor ingreso generado (precio * suscriptores).
SELECT tipo, SUM(precio_mensual) AS ingreso
FROM suscripciones
GROUP BY tipo
ORDER BY ingreso DESC
LIMIT 1;

-- 30. Canciones agregadas a playlists en los últimos 7 días.
SELECT c.nombre, p.nombre
FROM canciones c
JOIN playlists p ON c.idcanciones = p.idplaylists
WHERE p.fecha_creacion >= DATE_SUB(NOW(), INTERVAL 7 DAY);

-- 31. Listar los 5 artistas con mayor cantidad de canciones en la plataforma.
SELECT ar.nombre_artistico, COUNT(c.idcanciones) AS total
FROM artistas ar
JOIN albumes a ON ar.nombre = a.nombre
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
GROUP BY ar.nombre_artistico
ORDER BY total DESC
LIMIT 5;

-- 32. Mostrar los álbumes lanzados después del año 2020 junto con su artista.
SELECT a.nombre, ar.nombre_artistico, a.fecha_creacion
FROM albumes a
JOIN artistas ar ON a.nombre = ar.nombre
WHERE YEAR(a.fecha_creacion) > 2020;

-- 33. Obtener los usuarios que nunca han creado una playlist.
SELECT u.nombredeusuario
FROM usuarios u
LEFT JOIN playlists p ON u.nombredeusuario = p.usuarios_idusuarios
WHERE p.idplaylists IS NULL;

-- 34. Mostrar las canciones que aparecen en más de 2 playlists distintas.
SELECT c.nombre, COUNT(p.idplaylists) AS total
FROM canciones c
JOIN playlists p ON c.idcanciones = p.idplaylists
GROUP BY c.nombre
HAVING COUNT(p.idplaylists) > 2;

-- 35. Listar los artistas que tienen canciones con más de 1,000 reproducciones.
SELECT DISTINCT ar.nombre_artistico
FROM artistas ar
JOIN albumes a ON ar.nombre = a.nombre
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
GROUP BY ar.nombre_artistico, c.nombre
HAVING COUNT(h.idhistorial_de_repoduccion) > 1000;

-- 36. Mostrar el top 3 de usuarios con más canciones reproducidas en total.
SELECT u.nombredeusuario, COUNT(h.idhistorial_de_repoduccion) AS total
FROM usuarios u
JOIN historial_de_repoduccion h ON u.nombredeusuario = h.usuarios_idusuarios
GROUP BY u.nombredeusuario
ORDER BY total DESC
LIMIT 3;

-- 37. Listar las playlists que contienen al menos una canción de cada género musical.
SELECT p.nombre
FROM playlists p
JOIN canciones c ON p.idplaylists = c.idcanciones
JOIN genero g ON c.genero_idgenero = g.idgenero
GROUP BY p.nombre
HAVING COUNT(DISTINCT g.idgenero) = (SELECT COUNT(*) FROM genero);

-- 38. Mostrar los usuarios que tienen una suscripción vencida.
SELECT u.nombredeusuario
FROM usuarios u
JOIN suscripciones s ON u.nombredeusuario = s.usuarios_idusuarios
WHERE s.fecha_fin < NOW();

-- 39. Listar canciones que recibieron likes de más de 3 usuarios diferentes.
SELECT c.nombre, COUNT(DISTINCT u.nombredeusuario) AS usuarios
FROM canciones c
JOIN likes l ON c.idcanciones = l.idlikes
JOIN usuarios u ON u.nombredeusuario = l.idlikes
GROUP BY c.nombre
HAVING COUNT(DISTINCT u.nombredeusuario) > 3;

-- 40. Mostrar los álbumes con la duración promedio de sus canciones.
SELECT a.nombre, AVG(c.duracion) AS promedio
FROM albumes a
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
GROUP BY a.nombre;

-- 41. Obtener los artistas que no tienen ningún álbum registrado.
SELECT ar.nombre_artistico
FROM artistas ar
LEFT JOIN albumes a ON ar.nombre = a.nombre
WHERE a.idalbumes IS NULL;

-- 42. Listar los usuarios que nunca han dado like a una canción.
SELECT u.nombredeusuario
FROM usuarios u
LEFT JOIN likes l ON u.nombredeusuario = l.idlikes
WHERE l.idlikes IS NULL;

-- 43. Mostrar las canciones más reproducidas por cada usuario (una por usuario).
SELECT u.nombredeusuario, c.nombre
FROM usuarios u
JOIN historial_de_repoduccion h ON u.nombredeusuario = h.usuarios_idusuarios
JOIN canciones c ON h.canciones_idcanciones = c.idcanciones
GROUP BY u.nombredeusuario, c.nombre
HAVING COUNT(h.idhistorial_de_repoduccion) = (
    SELECT MAX(cnt) FROM (
        SELECT COUNT(*) AS cnt
        FROM historial_de_repoduccion
        WHERE usuarios_idusuarios = u.nombredeusuario
        GROUP BY canciones_idcanciones
    ) t
);

-- 44. Listar el top 5 de canciones más agregadas a playlists.
SELECT c.nombre, COUNT(p.idplaylists) AS total
FROM canciones c
JOIN playlists p ON c.idcanciones = p.idplaylists
GROUP BY c.nombre
ORDER BY total DESC
LIMIT 5;

-- 45. Mostrar el plan con menor número de usuarios suscritos.
SELECT tipo, COUNT(usuarios_idusuarios) AS total
FROM suscripciones
GROUP BY tipo
ORDER BY total ASC
LIMIT 1;

-- 46. Listar las canciones reproducidas por usuarios de un país específico (ejemplo: México).
SELECT c.nombre, u.pais
FROM canciones c
JOIN historial_de_repoduccion h ON c.idcanciones = h.canciones_idcanciones
JOIN usuarios u ON h.usuarios_idusuarios = u.nombredeusuario
WHERE u.pais = 'México';

-- 47. Mostrar los artistas cuyo género principal coincide con el género más popular en reproducciones.
SELECT ar.nombre_artistico
FROM artistas ar
JOIN genero g ON g.nombre = g.nombre
WHERE g.idgenero = (
    SELECT g2.idgenero
    FROM genero g2
    JOIN canciones c2 ON g2.idgenero = c2.genero_idgenero
    JOIN historial_de_repoduccion h2 ON c2.idcanciones = h2.canciones_idcanciones
    GROUP BY g2.idgenero
    ORDER BY COUNT(h2.idhistorial_de_repoduccion) DESC
    LIMIT 1
);

-- 48. Listar los usuarios que tienen al menos una playlist con más de 5 canciones.
SELECT DISTINCT u.nombredeusuario
FROM usuarios u
JOIN playlists p ON u.nombredeusuario = p.usuarios_idusuarios
WHERE p.numero_canciones > 5;

-- 49. Mostrar los usuarios que comparten canciones en común en sus playlists.
SELECT u1.nombredeusuario AS usuario1, u2.nombredeusuario AS usuario2, p1.nombre AS playlist1, p2.nombre AS playlist2
FROM playlists p1
JOIN usuarios u1 ON p1.usuarios_idusuarios = u1.nombredeusuario
JOIN playlists p2 ON p1.idplaylists = p2.idplaylists AND p1.usuarios_idusuarios <> p2.usuarios_idusuarios
JOIN usuarios u2 ON p2.usuarios_idusuarios = u2.nombredeusuario;

-- 50. Listar los artistas que tienen canciones en playlists de más de 5 usuarios diferentes.

SELECT ar.nombre_artistico, COUNT(DISTINCT p.usuarios_idusuarios) AS usuarios
FROM artistas ar
JOIN albumes a ON ar.nombre = a.nombre
JOIN canciones c ON a.idalbumes = c.albumes_idalbumes
JOIN playlists p ON p.usuarios_idusuarios IS NOT NULL
GROUP BY ar.nombre_artistico
HAVING COUNT(DISTINCT p.usuarios_idusuarios) > 5;
