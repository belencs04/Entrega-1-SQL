# Entrega 1: Prácticas de SQL

Ejercicios de SQL de clase sobre **SQLite**, organizados en tres prácticas.

## Estructura

```
Entrega 1/
├── .vscode/settings.json      # Conexiones de SQLTools (movie y parazoo)
├── common_data/
│   └── moviebig.db            # Base de datos de películas (tabla movies)
├── docs/
│   └── uso_IA.txt             # Declaración del uso de IA
├── practica 1/
│   ├── data/parazoo.db        # Base de datos de ParaiZoo
│   └── src/Ejs_tema1.sql
├── practica 2/
│   └── src/Ejs2.sql
└── practica 3/
    └── src/Ejs_tema3.sql
```

| Práctica | Archivo | Tema | Base de datos |
|---|---|---|---|
| 1 | `practica 1/src/Ejs_tema1.sql` | Creación de tablas e inserción de datos | `practica 1/data/parazoo.db` |
| 2 | `practica 2/src/Ejs2.sql` | Filtrado con `WHERE` | `common_data/moviebig.db` |
| 3 | `practica 3/src/Ejs_tema3.sql` | Ordenación y columnas condicionales | `common_data/moviebig.db` |

---

## Práctica 1: ParaiZoo

Simula el registro de animales de un zoo ficticio, ParaiZoo.

**Qué se practica**

- `DROP TABLE IF EXISTS` para poder relanzar el script desde cero.
- `CREATE TABLE` con distintos tipos de datos: `VARCHAR`, `DATE`, `FLOAT` e `INT`.
- `INSERT INTO ... VALUES` para dar de alta registros, incluidos campos desconocidos con `NULL`.
- `SELECT *` para comprobar el contenido de la tabla.

**Tabla `ParaiZooHuesped`**

| Columna | Tipo | Descripción |
|---|---|---|
| `animal` | `VARCHAR(50)` | Nombre del animal |
| `sexo` | `VARCHAR(6)` | `Macho` / `Hembra` |
| `fecha_nacimiento` | `DATE` | Fecha de nacimiento (`AAAA-MM-DD`) |
| `especie` | `VARCHAR(9)` | Tipo de alimentación (`herbívoro` / `carnívoro`) |
| `incorporacion` | `DATE` | Fecha de llegada al zoo (`AAAA-MM-DD`) |
| `peso_comida` | `FLOAT` | Kg de comida diaria |
| `jaula` | `INT` | Número de jaula asignada |
| `peso_animal` | `FLOAT` | Peso del animal en kg |

**Animales registrados**

| Animal | Especie | Jaula | Nota |
|---|---|---|---|
| Parches | herbívoro | 24 | |
| Spirit | herbívoro | 15 | |
| Perla | herbívoro | 23 | |
| Fresa | carnívoro | 31 | Tigresa rescatada del tráfico ilegal; edad desconocida (`NULL`) |
| Nilo | carnívoro | 47 | Fecha de nacimiento desconocida (`NULL`) |

---

## Práctica 2: filtrado de películas

Consultas sobre la tabla `movies` para filtrar películas según distintos criterios.

**Qué se practica**

- `SELECT` de columnas concretas y `LIMIT` para explorar los datos.
- Comparaciones numéricas (`<`, `>`, `<=`), entre columnas y con valores fijos.
- Búsqueda de texto con `LIKE` y comodines `%`.
- `LOWER()` para que las búsquedas no distingan mayúsculas y minúsculas.
- Combinación de condiciones con `AND`.
- Filtros por fecha y por longitud de texto (`LENGTH()`).

**Consultas**

| # | Objetivo |
|---|---|
| 1 | Vista previa de las 10 primeras filas |
| 2 | Películas que recaudaron menos de lo que costaron (`revenue < budget`) |
| 3 | Películas con "terminator" en el título |
| 4 | Películas de más de 2 horas (`runtime > 120`) |
| 5 | Películas con estado *released* |
| 6 | Películas con nota mayor que 7 cuya sinopsis menciona "god" |
| 7 | Películas con más de 1000 votos y nota media menor que 5 |
| 8 | Películas muy populares (`popularity > 100`) cuya sinopsis menciona "alien" |
| 9 | Películas estrenadas antes de 1980 |
| 10 | Películas con un *tagline* de más de 100 caracteres |
| 11 | Cortometrajes: duración entre 1 y 60 minutos |

---

## Práctica 3: ordenación y `CASE`

Consultas sobre la tabla `movies` centradas en ordenar resultados y crear columnas calculadas.

**Qué se practica**

- `ORDER BY` ascendente y descendente, y sobre varias columnas.
- Encadenar condiciones con `OR`.
- `CASE WHEN` para crear una columna nueva a partir de otras.
- Manejo de valores nulos (`IS NULL` / `IS NOT NULL`).

**Consultas**

| # | Objetivo |
|---|---|
| 1 | Películas producidas en EE. UU., de más a menos populares |
| 2 | Películas de EE. UU. con nota menor o igual a 5, ordenadas por número de votos |
| 3 | Exploración del formato de `release_date` |
| 4 | Películas de Japón, China, India o Corea, ordenadas por país y fecha de estreno |
| 5 | Columna `NombreFinal`: usa el título original si existe y, si no, el título; si faltan los dos, `'Sin titulo'` |
| 6 | Películas relacionadas con España: país de producción *Spain* o productora con "espa" en el nombre |

> En `production_countries` los países aparecen en inglés (`Spain`, `Japan`…), por eso las búsquedas usan los nombres en inglés.

---

## Cómo ejecutarlo

1. Abre la carpeta `Entrega 1` en VS Code (**File → Open Folder**) con la extensión **SQLTools** y su driver de SQLite.
2. Las conexiones `movie` y `parazoo` ya están configuradas en `.vscode/settings.json` con rutas relativas.
3. Abre el archivo `.sql` de cada práctica, selecciona su conexión y ejecuta las consultas.
4. `Ejs_tema1.sql` se puede ejecutar entero: borra y vuelve a crear la tabla desde cero.
