# Conectar Mi Venezuela Trivia a Supabase

La web seguirá publicada en GitHub Pages. Supabase será el backend: autenticación y datos compartidos entre dispositivos.

## Tablas preparadas

- `profiles`: apodo y avatar vinculados a la cuenta.
- `player_progress`: partidas, puntos, aciertos y récord.
- `answered_questions`: preguntas ya respondidas por cada jugador.
- `card_inventory`: cartas y copias.
- `pack_inventory`: sobres disponibles.

Las tablas tienen Row Level Security (RLS): cada cuenta solo puede leer y modificar sus propios datos.

## Paso 1 · Crear el proyecto

1. Entra en https://supabase.com/dashboard
2. Inicia sesión y pulsa **New project**.
3. Nombre: `mi-venezuela-trivia`.
4. Crea una contraseña fuerte para la base de datos y guárdala en un lugar seguro.
5. Selecciona una región cercana a la mayoría de tus jugadores. Si el público inicial está en Venezuela/Latinoamérica, elige la región disponible más cercana.
6. Espera a que el proyecto termine de crearse.

## Paso 2 · Crear las tablas

1. Abre el proyecto y entra en **SQL Editor**.
2. Abre el archivo `supabase/schema.sql` de este repositorio.
3. Copia todo su contenido, pégalo en una consulta nueva y pulsa **Run**.
4. Comprueba en **Table Editor** que aparezcan las cinco tablas.

## Paso 3 · Conectar la web

Cuando el proyecto esté creado, necesitaremos el **Project URL** y la **publishable key** (o la clave pública `anon` si el panel todavía muestra ese formato). Se encuentran en **Project Settings → API**.

- Esas claves públicas pueden usarse en el navegador cuando RLS está correctamente configurado.
- **Nunca** compartas ni pegues la `service_role` key, la contraseña de la base de datos ni tokens privados.
- No publiques secretos en GitHub.

La integración de inicio de sesión y sincronización se implementará después de confirmar que las tablas se crearon correctamente. Hasta entonces, el juego conserva el perfil local del navegador como respaldo.
