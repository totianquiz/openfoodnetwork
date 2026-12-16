# Personalización de Totianquiz

Este fork de [Open Food Network](https://github.com/openfoodfoundation/openfoodnetwork)
corre en https://totianquiz.mx (Pylon México). Los cambios se mantienen mínimos y
aislados para poder fusionar las versiones nuevas de OFN sin conflictos.

## Qué cambia respecto a OFN

| Archivo | Cambio |
|---|---|
| `config/totianquiz/locales/es.yml` | Textos en español de México: marca Totianquiz, Estado (no Provincia), RFC, recolección, etc. Escrito a mano. |
| `config/totianquiz/locales/es.faltantes.yml` | Traducción de las claves que no existen en `config/locales/es.yml` (sin esto se verían en inglés). |
| `config/totianquiz/locales/es.signos.yml` | Agrega el signo de apertura (¡) a los textos de `config/locales/es.yml` que solo tenían el de cierre. |
| `config/totianquiz/locales/en.yml` | Marca Totianquiz en los textos en inglés. |
| `config/initializers/totianquiz.rb` | Carga los archivos anteriores después de `config/locales` y renueva la caché cuando cambian. |
| `app/webpacker/images/logo-white-notext.png` | Isotipo blanco de Totianquiz (centro de la portada y pie de página). |
| `public/favicon.ico` | Ícono de la pestaña. |
| `app/views/shared/_footer.html.haml` | El enlace "GitHub" del pie apunta a este fork: la licencia AGPL pide ofrecer el código de la versión que corre en el sitio. Debajo, el crédito a Pylon México y Keting Media (`shared.footer.footer_credit_html`). |
| `app/views/home/_brandstory.html.haml` | No muestra `brandstory_part6` si está vacío (el texto de "Consume con valores" de Pylon tiene un párrafo menos que el original). |
| `app/assets/javascripts/darkswarm/services/map_configuration.js.erb.coffee` | Centro inicial del mapa: oriente de la CDMX (Iztapalapa / Tláhuac), zoom 12. |
| `app/views/map/index.html.haml`, `app/views/shared/_map.html.haml` | El mapa general (/map) siempre abre en ese centro en vez de ajustarse a todas las tiendas. Los mapas de redes (/groups) siguen ajustándose a sus tiendas. |
| `app/webpacker/css/darkswarm/totianquiz.scss` (importado al final de `all.scss`) | Logo del encabezado más grande (computadora y celular) y tamaños de los logos del pie. |
| `app/views/shared/_footer.html.haml` (pie, más) | Ícono de Pylon México junto a las redes; cada correo de `footer_email` (separados por comas, se configura en Admin > Configuración > Contenido) se muestra como enlace; logos de OFN, Pylon México y Keting Media bajo el logo de Totianquiz. |
| `app/webpacker/images/totianquiz/` | Logos blancos con fondo transparente de Pylon México (completo, y el ícono con el círculo cerrado abajo) y Keting Media. El de OFN es `public/default_images/ofn-logo-footer.png`. |
| `app/views/shared/menu/_offcanvas_menu.html.haml` | Corrige "Español" repetido en el menú de celular (el original comparaba un símbolo con un texto). |

Los logos del encabezado, del pie y la foto de portada no están en el código: se
suben desde Admin > Configuración > Contenido.

## Cambiar un texto

1. Busca la clave en `config/locales/es.yml` (o `en.yml` si no está en español).
2. Agrega la misma clave, con el texto nuevo, a `config/totianquiz/locales/es.yml`.
3. Haz commit y vuelve a desplegar.

## Actualizar a una versión nueva de OFN

```sh
git fetch upstream --tags
git checkout totianquiz
git merge vX.Y.Z            # tag de openfoodfoundation/openfoodnetwork
git tag vX.Y.Z-tq1 && git push origin totianquiz vX.Y.Z-tq1
```

Luego cambia `github_key` en `ofn-install/inventory/host_vars/totianquiz.mx/config.yml`
a `totianquiz:vX.Y.Z-tq1` y despliega. Revisa si la versión nueva agrega claves sin
traducir al español: pueden ir en `es.faltantes.yml`.
