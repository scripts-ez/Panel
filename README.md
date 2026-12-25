# Panel — scripts personalizados

Repositorio para los scripts personalizados de **Chocola Duel Spoofer Visual**.

## Cómo agregar un script

1. Crea un archivo `.lua` dentro de la carpeta `scripts/` (por ejemplo `scripts/mi_script.lua`).
2. En el panel, crea un script tipo **Personalizado (GitHub)**: tu archivo aparece automáticamente en la lista.
3. El panel antepone a cada usuario una cabecera única `CHOCOLA_DUEL_CONFIG` con `API_URL`, `TOKEN` y `CLIENT_ID`.
4. Si marcas **Añadir logger**, el panel antepone además el logger (heartbeat) antes de tu código. Tu script puede leer `CHOCOLA_DUEL_CONFIG` si lo necesita.

## Reglas

- Solo archivos `.lua` dentro de `scripts/` (máximo 200 KB por archivo).
- No escribas tokens ni URLs fijas: el panel inyecta la configuración única por cliente.
- El archivo se ejecuta en el juego con el executor del usuario.
- Para agregar o actualizar un script: haz commit/PR en `scripts/` de este repositorio.
