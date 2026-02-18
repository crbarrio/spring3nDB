# spring3nDB

Repositorio para la gestión y consulta de una base de datos MySQL con ejemplos de consultas SQL y scripts de inicialización.

## Estructura del proyecto

- `docker-compose.yml`: Configuración para levantar el entorno con Docker y MySQL.
- `build/mysql/init/drawSQL.sql`: Script de inicialización de la base de datos.
- `tasca_3.02_queries_buscador.md`: Ejemplos de consultas SQL para el buscador y gestión de artículos, autores y comentarios.
- `build/mysql/data/`: Carpeta de datos persistentes de MySQL.

## Uso rápido

1. **Levantar el entorno**
   
   Ejecuta en la terminal:
   ```bash
   docker-compose up -d
   ```

2. **Inicializar la base de datos**
   
   El script `drawSQL.sql` se ejecuta automáticamente al crear el contenedor por primera vez.

3. **Consultas útiles**
   
   Consulta el archivo `tasca_3.02_queries_buscador.md` para ejemplos de búsquedas y operaciones sobre la base de datos.

## Notas

- Los datos de la base de datos se almacenan en `build/mysql/data/` para persistencia.
- Puedes modificar o añadir scripts SQL en `build/mysql/init/` para personalizar la inicialización.

