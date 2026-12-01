-- =====================================================================
-- Datos de DICIEMBRE para la demo (Grupo 5) — se corre DESPUÉS de datos-noviembre.sql
-- =====================================================================
-- La exposición es en diciembre y los menús llegaban hasta el 30/11: la
-- semana del 30/11 al 04/12 quedaba casi vacía. Este archivo AGREGA
-- (no cambia nada de lo anterior):
--   · menús PUBLICADOS del 01/12 al 04/12 con 12 opciones por día,
--   · asistencia de los mismos 9 empleados (Lucía, Diego, Carolina, Sofía,
--     Javier, Valentina, Nicolás, Florencia y Tomás) para esos 4 días,
--   · sus pedidos CONFIRMADOS: los días de diciembre se suman al pedido de
--     la semana que cada uno ya tenía (el del lunes 30/11); Tomás no tenía,
--     así que se le crea uno.
-- Martín (id 2) sigue SIN datos: es el usuario del recorrido en vivo.
-- No usa ids fijos: el pedido de cada empleado se busca por empleado y fecha,
-- así que también se puede correr sobre una base donde ya se probó la app.
--
-- CÓMO CORRERLO: tp-pedidos.sql → datos-demo.sql → datos-noviembre.sql →
-- este archivo (o directamente pp1_pedidos-completo.sql, que ya trae los cuatro).
-- Correrlo dos veces falla a propósito (menu_dia.fecha es UNIQUE).
-- =====================================================================

SET NAMES utf8mb4;
USE pp1_pedidos;

-- Un menú publicado por día hábil (el 08/12 es feriado: lo trae el script).
INSERT INTO menu_dia (fecha, descripcion, publicado, id_usuario_creador) VALUES
  ('2026-12-01', 'Menú del martes', TRUE, 1),
  ('2026-12-02', 'Menú del miércoles', TRUE, 1),
  ('2026-12-03', 'Menú del jueves', TRUE, 1),
  ('2026-12-04', 'Menú del viernes', TRUE, 1);

-- 12 opciones por día: clásicos, carne, pastas, minutas, vegetarianos, vegano, liviano y sin TACC.
INSERT INTO menu_plato (id_menu_dia, id_plato, stock_disponible)
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Milanesa con puré'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Pollo al verdeo con puré'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Bife de chorizo con ensalada'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Tallarines con bolognesa'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Sorrentinos de jamón y queso'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Milanesa napolitana con papas fritas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Empanadas de carne (3)'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Tarta de verdura'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Risotto de hongos'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Curry de garbanzos con arroz'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Ensalada César'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Bife con puré (sin TACC)'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Pastel de papa'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Locro criollo'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Matambre a la pizza'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Ravioles de ricota con salsa mixta'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Fideos al pesto'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Hamburguesa casera con papas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Suprema napolitana con puré'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Tortilla de papas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Wok de vegetales'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Bowl de quinoa y vegetales'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Pescado al horno con verduras'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Arroz primavera (sin TACC)'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Pollo al horno con papas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Albóndigas con arroz'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Carne al horno con papas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Ñoquis con salsa fileto'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Lasaña de carne'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Tarta de jamón y queso'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Merluza a la romana con ensalada'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Berenjenas a la napolitana'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Milanesa de soja con ensalada'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Hamburguesa de lentejas con ensalada'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Wrap de pollo y vegetales'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Pollo grillado con vegetales (sin TACC)'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Milanesa con puré'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Estofado de carne con papas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Bondiola braseada con batatas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Canelones de verdura'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Tallarines con bolognesa'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Milanesa napolitana con papas fritas'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Empanadas de carne (3)'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Empanadas de humita (3)'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 30 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Tarta de verdura'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 25 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Guiso de lentejas vegano'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Ensalada caprese'
  UNION ALL
  SELECT m.id_menu_dia, p.id_plato, 15 FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Bife con puré (sin TACC)'
;

-- Asistencia: una fila por empleado y por día (asiste TRUE o FALSE).
INSERT INTO asistencia (id_usuario, fecha, asiste) VALUES
  (3, '2026-12-01', TRUE),
  (3, '2026-12-02', TRUE),
  (3, '2026-12-03', FALSE),
  (3, '2026-12-04', TRUE),
  (4, '2026-12-01', TRUE),
  (4, '2026-12-02', TRUE),
  (4, '2026-12-03', TRUE),
  (4, '2026-12-04', TRUE),
  (5, '2026-12-01', TRUE),
  (5, '2026-12-02', FALSE),
  (5, '2026-12-03', TRUE),
  (5, '2026-12-04', TRUE),
  (6, '2026-12-01', TRUE),
  (6, '2026-12-02', TRUE),
  (6, '2026-12-03', TRUE),
  (6, '2026-12-04', FALSE),
  (7, '2026-12-01', TRUE),
  (7, '2026-12-02', TRUE),
  (7, '2026-12-03', TRUE),
  (7, '2026-12-04', TRUE),
  (8, '2026-12-01', FALSE),
  (8, '2026-12-02', TRUE),
  (8, '2026-12-03', TRUE),
  (8, '2026-12-04', TRUE),
  (9, '2026-12-01', TRUE),
  (9, '2026-12-02', TRUE),
  (9, '2026-12-03', TRUE),
  (9, '2026-12-04', TRUE),
  (10, '2026-12-01', TRUE),
  (10, '2026-12-02', TRUE),
  (10, '2026-12-03', FALSE),
  (10, '2026-12-04', TRUE),
  (11, '2026-12-01', TRUE),
  (11, '2026-12-02', TRUE),
  (11, '2026-12-03', TRUE),
  (11, '2026-12-04', TRUE);

-- Pedidos: cada empleado ya tiene la cabecera de esta semana (su pedido del lunes 30/11).
-- Se busca por empleado y fecha, sin depender del id; Tomás no tenía y se le crea una.
SET @p3 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 3 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p4 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 4 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p5 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 5 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p6 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 6 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p7 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 7 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p8 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 8 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p9 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 9 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
SET @p10 := (SELECT pe.id_pedido FROM pedido pe JOIN pedido_dia pd ON pd.id_pedido = pe.id_pedido WHERE pe.id_usuario = 10 AND pd.fecha_entrega = '2026-11-30' AND pe.estado = 'CONFIRMADO' LIMIT 1);
INSERT INTO pedido (id_usuario, fecha_pedido, estado) VALUES (11, '2026-11-27', 'CONFIRMADO');
SET @p11 := LAST_INSERT_ID();

-- Una línea por día que el empleado viene: el plato es una opción del menú de ese día.
INSERT INTO pedido_dia (id_pedido, id_menu_dia, id_plato, fecha_entrega, comentario)
  -- Lucía
  SELECT @p3, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Milanesa con puré'
  UNION ALL
  SELECT @p3, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Fideos al pesto'
  UNION ALL
  SELECT @p3, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Tarta de verdura'
  -- Diego
  UNION ALL
  SELECT @p4, m.id_menu_dia, p.id_plato, '2026-12-01', 'Bien cocido' FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Bife de chorizo con ensalada'
  UNION ALL
  SELECT @p4, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Matambre a la pizza'
  UNION ALL
  SELECT @p4, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Carne al horno con papas'
  UNION ALL
  SELECT @p4, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Bondiola braseada con batatas'
  -- Carolina
  UNION ALL
  SELECT @p5, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Ensalada César'
  UNION ALL
  SELECT @p5, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Wrap de pollo y vegetales'
  UNION ALL
  SELECT @p5, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Ensalada caprese'
  -- Sofía
  UNION ALL
  SELECT @p6, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Sorrentinos de jamón y queso'
  UNION ALL
  SELECT @p6, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Pastel de papa'
  UNION ALL
  SELECT @p6, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Lasaña de carne'
  -- Javier
  UNION ALL
  SELECT @p7, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Milanesa napolitana con papas fritas'
  UNION ALL
  SELECT @p7, m.id_menu_dia, p.id_plato, '2026-12-02', 'Sin cebolla' FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Hamburguesa casera con papas'
  UNION ALL
  SELECT @p7, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Tarta de jamón y queso'
  UNION ALL
  SELECT @p7, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Milanesa con puré'
  -- Valentina
  UNION ALL
  SELECT @p8, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Wok de vegetales'
  UNION ALL
  SELECT @p8, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Berenjenas a la napolitana'
  UNION ALL
  SELECT @p8, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Empanadas de humita (3)'
  -- Nicolás
  UNION ALL
  SELECT @p9, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Curry de garbanzos con arroz'
  UNION ALL
  SELECT @p9, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Bowl de quinoa y vegetales'
  UNION ALL
  SELECT @p9, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Hamburguesa de lentejas con ensalada'
  UNION ALL
  SELECT @p9, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Guiso de lentejas vegano'
  -- Florencia
  UNION ALL
  SELECT @p10, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Bife con puré (sin TACC)'
  UNION ALL
  SELECT @p10, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Arroz primavera (sin TACC)'
  UNION ALL
  SELECT @p10, m.id_menu_dia, p.id_plato, '2026-12-04', 'Porción chica' FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Bife con puré (sin TACC)'
  -- Tomás
  UNION ALL
  SELECT @p11, m.id_menu_dia, p.id_plato, '2026-12-01', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-01' AND p.nombre = 'Tallarines con bolognesa'
  UNION ALL
  SELECT @p11, m.id_menu_dia, p.id_plato, '2026-12-02', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-02' AND p.nombre = 'Locro criollo'
  UNION ALL
  SELECT @p11, m.id_menu_dia, p.id_plato, '2026-12-03', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-03' AND p.nombre = 'Pollo al horno con papas'
  UNION ALL
  SELECT @p11, m.id_menu_dia, p.id_plato, '2026-12-04', NULL FROM menu_dia m, plato p WHERE m.fecha = '2026-12-04' AND p.nombre = 'Estofado de carne con papas'
;

-- Verificación (con los cuatro archivos corridos sobre una base nueva):
-- SELECT COUNT(*) FROM menu_dia;    -- 22  (18 de antes + 4 de diciembre)
-- SELECT COUNT(*) FROM asistencia;  -- 169 (133 de antes + 36 de diciembre)
-- SELECT COUNT(*) FROM pedido;      -- 40  (39 de antes + el de Tomás)
-- SELECT COUNT(*) FROM pedido_dia;  -- 146 (115 de antes + 31 de diciembre)
