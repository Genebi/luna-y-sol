# Web de Luna y Sol (GitHub Pages)

Sitio estático con tres páginas, las que pide la App Store:

| Página | Archivo | Campo en App Store Connect |
|---|---|---|
| Portada | `index.html` | URL de marketing (opcional) |
| Soporte | `soporte.html` | **URL de soporte** (obligatoria) |
| Privacidad | `privacidad.html` | **URL de la política de privacidad** (obligatoria) |

No usa servicios externos (ni fuentes de Google, ni analítica, ni cookies), así que la web también cumple lo que dice la política de privacidad.

## 1. Rellenar el correo y el nombre

Las páginas tienen dos marcadores: `{{CORREO}}` (correo de contacto, será público) y `{{NOMBRE}}` (quién firma la política y el copyright). Desde esta carpeta:

```sh
./rellenar.sh "correo@ejemplo.com" "Tu nombre o estudio"
```

## 2. Publicar en GitHub Pages

1. Crea una cuenta gratuita en <https://github.com> (si no tienes).
2. Crea un repositorio **público** nuevo, por ejemplo `luna-y-sol`. Solo para la web: el código del juego no se sube.
3. Sube el contenido de esta carpeta `web/` (no la carpeta en sí): en el repositorio, *Add file › Upload files*, arrastra todos los archivos y la carpeta `img`, y pulsa *Commit changes*. Incluye el archivo oculto `.nojekyll` (o créalo vacío en GitHub con *Add file › Create new file*).
4. Ve a *Settings › Pages*. En *Build and deployment*, elige *Deploy from a branch*, rama `main`, carpeta `/ (root)` y pulsa *Save*.
5. En uno o dos minutos la web estará en `https://TU-USUARIO.github.io/luna-y-sol/`.

Direcciones para App Store Connect:

- Soporte: `https://TU-USUARIO.github.io/luna-y-sol/soporte.html`
- Privacidad: `https://TU-USUARIO.github.io/luna-y-sol/privacidad.html`
- Marketing: `https://TU-USUARIO.github.io/luna-y-sol/`

Ábrelas desde el móvil antes de enviar la app a revisión: Apple comprueba que cargan.

## 3. Cuando el juego esté publicado

En `index.html`, sustituye el botón «Próximamente en la App Store» por el enlace real (hay un comentario con el ejemplo justo encima).

## Mantenimiento

- Si el juego empieza a recoger datos, añade anuncios o compras, **actualiza `privacidad.html`** (y la fecha) antes de publicar esa versión, y cambia las etiquetas de privacidad en App Store Connect.
- Las imágenes salen del propio juego (`img/`): logo, guerreros, icono y capturas de iPhone reducidas.
