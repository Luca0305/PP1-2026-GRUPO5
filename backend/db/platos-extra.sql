-- =====================================================================
-- Platos agregados para la exposición (Grupo 5) — se corre DESPUÉS de datos-diciembre.sql
-- =====================================================================
-- Son platos que se cargaron desde Administrar menús en una compu y tienen
-- que estar también en la compu de la exposición. Este archivo AGREGA:
--   · Milanesa de surubi (carnes) → menú del 02/12, 40 porciones,
--   · Burrito primavera (liviano) → menús del 03/12 y 04/12, 20 porciones.
-- Se puede correr más de una vez: si el plato o la opción ya existen, no
-- se duplican (WHERE NOT EXISTS). No borra nada.
-- Ya va incluido al final de pp1_pedidos-completo.sql.
-- =====================================================================

SET NAMES utf8mb4;
USE pp1_pedidos;

-- Catálogo: se crea el plato solo si no hay otro con ese nombre.
INSERT INTO plato (nombre, descripcion, imagen, categoria)
  SELECT 'Milanesa de surubi', 'Con limón quemado encima', NULL, 'carnes' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM plato WHERE nombre = 'Milanesa de surubi');
INSERT INTO plato (nombre, descripcion, imagen, categoria)
  SELECT 'Burrito primavera', 'Burrito relleno de arroz, zanahoria y arvejas', NULL, 'liviano' FROM DUAL
  WHERE NOT EXISTS (SELECT 1 FROM plato WHERE nombre = 'Burrito primavera');

-- Menús: el plato pasa a ser una opción de ese día (si todavía no lo es).
INSERT INTO menu_plato (id_menu_dia, id_plato, stock_disponible)
  SELECT m.id_menu_dia, p.id_plato, 40 FROM menu_dia m, plato p
  WHERE m.fecha = '2026-12-02' AND p.nombre = 'Milanesa de surubi'
    AND NOT EXISTS (SELECT 1 FROM menu_plato x WHERE x.id_menu_dia = m.id_menu_dia AND x.id_plato = p.id_plato);
INSERT INTO menu_plato (id_menu_dia, id_plato, stock_disponible)
  SELECT m.id_menu_dia, p.id_plato, 20 FROM menu_dia m, plato p
  WHERE m.fecha IN ('2026-12-03', '2026-12-04') AND p.nombre = 'Burrito primavera'
    AND NOT EXISTS (SELECT 1 FROM menu_plato x WHERE x.id_menu_dia = m.id_menu_dia AND x.id_plato = p.id_plato);
