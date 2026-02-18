
# Consultas SQL para el Buscador de Artículos


## 1. Filtrar por Categoría, Etiqueta, Fecha de Publicación o Autor

Consulta general para obtener todos los artículos, sus categorías y etiquetas:

```sql
SELECT 
    articulos.*, 
    categorias.nombre_categoria,
    GROUP_CONCAT(etiquetas.nombre_etiqueta) AS etiquetas
FROM articulos
INNER JOIN categorias ON categorias.id_categoria = articulos.id_categoria
LEFT JOIN usuarios ON usuarios.id_usuario = articulos.id_usuario
LEFT JOIN articulos_etiquetas ON articulos_etiquetas.id_articulo = articulos.id_articulo
LEFT JOIN etiquetas ON etiquetas.id_etiqueta = articulos_etiquetas.id_etiqueta
GROUP BY articulos.id_articulo;
```

**Filtrar resultados:**

Agrega una cláusula `WHERE` antes de `GROUP BY` con los filtros deseados. Ejemplos:

- **Por categoría:**
    ```sql
    ...
    WHERE categorias.nombre_categoria = 'Audiovisual'
    GROUP BY articulos.id_articulo;
    ```
- **Por etiqueta:**
    ```sql
    ...
    WHERE etiquetas.nombre_etiqueta = 'IA'
    GROUP BY articulos.id_articulo;
    ```
- **Combinando condiciones:**
    ```sql
    ...
    WHERE categorias.nombre_categoria = 'Audiovisual' AND articulos.estado = 'publicado'
    GROUP BY articulos.id_articulo;
    ```

---

## 2. Autores: Lista de sus Artículos (Estado, Fecha de Publicación)

Consulta para obtener los artículos de un autor específico, mostrando su estado y fecha de publicación:

```sql
SELECT 
    articulos.id_articulo, 
    articulos.estado, 
    articulos.fecha_publicacion
FROM articulos
LEFT JOIN usuarios ON usuarios.id_usuario = articulos.id_usuario
WHERE articulos.id_usuario = 2
GROUP BY articulos.id_articulo;
```

---

## 3. Lectores: Historial de Comentarios Realizados

Consulta para ver el historial de comentarios hechos por un usuario:

```sql
SELECT * FROM comentarios WHERE id_usuario = 2;
```

---

## 4. Eliminación en Cascada

**Si se elimina un usuario:**

- Sus artículos pasan a estado = "archivado" (no se eliminan).
- Se eliminan sus comentarios.
- Finalmente, se elimina el usuario.

```sql
START TRANSACTION;
UPDATE articulos SET id_usuario = NULL, estado = 'archivado' WHERE id_usuario = 2;
DELETE FROM comentarios WHERE id_usuario = 2;
DELETE FROM usuarios WHERE id_usuario = 2;
COMMIT;
```

**Si se elimina un artículo:**

- Se eliminan los comentarios y etiquetas asociadas antes de eliminar el artículo.

```sql
START TRANSACTION;
DELETE FROM comentarios WHERE id_articulo = 1;
DELETE FROM articulos_etiquetas WHERE id_articulo = 1;
DELETE FROM articulos WHERE id_articulo = 1;
COMMIT;
```

