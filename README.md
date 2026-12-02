# analisis-web

Portafolio de análisis, guías de estudio y piezas interactivas. Cada pieza es una página HTML
autocontenida (muchas nacen como artifacts de Claude) y la portada las lista desde un manifest.

## Ver en local

```bash
./serve.sh          # http://localhost:4321
```

## Estructura

| Ruta | Qué es | ¿Se publica? |
|---|---|---|
| `index.html` | Portada: lee los manifests y muestra una tarjeta por pieza | Sí |
| `piezas.json` + `piezas/<slug>/index.html` | Piezas públicas | Sí (git y Vercel) |
| `privadas/piezas.json` + `privadas/<slug>/index.html` | Piezas que aún no se pueden compartir | **No**: están en `.gitignore` y `.vercelignore` |

Entrada del manifest:

```json
{ "slug": "mi-pieza", "titulo": "…", "descripcion": "…", "fecha": "YYYY-MM-DD", "tags": ["…"], "origen": "url opcional" }
```

## Agregar una pieza

1. Guarda el HTML en `privadas/<slug>/index.html` y agrégala a `privadas/piezas.json`.
2. Revísala en local.
3. Cuando se pueda compartir, mueve la carpeta a `piezas/<slug>/` y su entrada a `piezas.json`.

## Deploy

Sitio estático, sin build. En Vercel: importar el repo con framework "Other" y sin build command.
