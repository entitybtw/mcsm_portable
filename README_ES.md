<div align="center">

# Minecraft: Story Mode Portable

**Un port de fans de Minecraft: Story Mode, temporada 1, para la Sony PSP**

[English](./README.md) · [Русский](./README_RU.md) · [Українська](./README_UA.md) · [Deutsch](./README_DE.md) · **Español** · [Português (Brasil)](./README_PT_BR.md) · [Português (Portugal)](./README_PT_PT.md)

<br>

[![GitHub license](https://img.shields.io/github/license/entitybtw/mcsm_portable?color=brightgreen)](https://github.com/entitybtw/mcsm_portable/blob/main/License)
[![GitHub commit activity (branch)](https://img.shields.io/github/commit-activity/m/entitybtw/mcsm_portable?color=blue)](https://github.com/entitybtw/mcsm_portable/commits)
[![GitHub all releases](https://img.shields.io/github/downloads/entitybtw/mcsm_portable/total?logo=github&color=orange)](https://github.com/entitybtw/mcsm_portable/releases/)
[![GitHub release (with filter)](https://git.entitybtw.ru/entitybtw/mcsm_portable/badges/release.svg)](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest)
[![kan-ban board](https://img.shields.io/badge/kan--ban-board-blue)](https://github.com/users/entitybtw/projects/4)
[![extras](https://img.shields.io/badge/extras-orange)](https://git.entitybtw.ru/entitybtw/mcsm_portable_extras)

<br>

<img src="images/main_es.jpg" width="49%" /> <img src="images/episodes_es.jpg" width="49%" />
<img src="images/controls_es.jpg" width="49%" /> <img src="images/lang.jpg" width="49%" />
<img src="images/game.jpg" width="49%" />

</div>

<br>

Los cinco episodios de la edición interactiva de Netflix se reproducen en la PSP como video, con las decisiones, los menús y las partidas guardadas del juego original.

Este es un proyecto de fans. No está afiliado a Mojang, Microsoft, Telltale Games ni Netflix. El juego original y su versión de Netflix ya no se venden, pero el juego sigue valiendo la pena.

## Características

- **Toda la temporada.** Los cinco episodios con todas sus ramas; las decisiones que toman pasan a los episodios siguientes.
- **Decisiones con tiempo límite**, como en el juego original. El temporizador se puede desactivar en los ajustes.
- **Zonas interactivas**, donde ustedes eligen qué mirar y con quién hablar.
- **Partidas guardadas.** Guardado automático y cuatro ranuras.
- **Siete idiomas:** inglés, ruso, ucraniano, español, portugués (Brasil), portugués (Portugal) y alemán. Se pueden añadir más como paquetes de idioma.
- **Los menús del juego original**, recreados para la pantalla de la PSP.

## Requisitos

| | |
|---|---|
| **Consola** | Cualquier PSP, incluida la PSP-1000, con custom firmware; o el emulador PPSSPP |
| **Espacio libre** | Unos 4 GB en la Memory Stick, casi todo video |

## Instalación

1. Descarguen la última versión desde la [página de versiones](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest) (o [desde GitHub](https://github.com/entitybtw/mcsm_portable/releases/)).
2. Copien la carpeta del juego a `PSP/GAME/` en la Memory Stick, de modo que el archivo quede en `PSP/GAME/<carpeta>/EBOOT.PBP`.
3. Inicien el juego desde el XMB, o abran `EBOOT.PBP` en PPSSPP.

<details>
<summary><b>Ejecutar desde el código fuente</b></summary>

<br>

Clonen el repositorio con [Git LFS](https://git-lfs.com/) instalado y ejecuten `git lfs pull`: los videos y los subtítulos son archivos de LFS. Luego copien `EBOOT.PBP`, los archivos `.lua` y `assets/` a la Memory Stick de la misma manera.

</details>

## Comunidad

### Stoat (principal)

[![Join on Stoat](https://img.shields.io/badge/join%20on-Stoat-8b5cf6)](https://stoat.entitybtw.ru/invite/b2ATGEb9)

La comunidad del proyecto vive en **Stoat**: noticias, versiones, reportes de errores y conversación.

Stoat es una aplicación de chat de código abierto, muy parecida a Discord: servidores, canales, voz, roles, todo en el navegador o en una aplicación. Nuestro servidor corre en una instancia propia, un fork de Stoat con las mismas funciones y muchos errores corregidos. Algunas cosas que conviene saber:

- **Es un sitio aparte.** Su cuenta de Discord no sirve allí: regístrense una vez en [stoat.entitybtw.ru](https://stoat.entitybtw.ru), les tomará un minuto.
- **La invitación** los lleva directo al servidor: https://stoat.entitybtw.ru/invite/b2ATGEb9
- **Dónde usarlo.** En el navegador, sin instalar nada; o en el cliente de escritorio [stoat-desktop](https://git.entitybtw.ru/entitybtw/stoat-desktop). El cliente móvil, [stoatgram](https://git.entitybtw.ru/entitybtw/stoatgram), está en desarrollo.
- **El código de la instancia** es abierto: [git.entitybtw.ru/entitybtw/stoat-selfhosted](https://git.entitybtw.ru/entitybtw/stoat-selfhosted)

### Discord (abandonado)

[![Discord](https://img.shields.io/badge/Discord-abandoned-57606a)](https://discord.gg/5R7YEe4q2G)

El antiguo servidor de Discord ya no se mantiene y allí no aparece nada nuevo; vengan mejor a Stoat. Sigue abierto como archivo: https://discord.gg/5R7YEe4q2G

## Para desarrolladores

La documentación está en [`docs/`](docs/README.md) (en inglés):

| Página | De qué trata |
|---|---|
| [ENGINE.md](docs/ENGINE.md) | El motor y su API de Lua |
| [GAME.md](docs/GAME.md) | El grafo de la historia, las decisiones, las partidas, los menús, cómo se hacen los videos |
| [LANGUAGES.md](docs/LANGUAGES.md) | Idiomas, subtítulos, el glosario de nombres y términos |
| [TESTING.md](docs/TESTING.md) | Pruebas en PPSSPP y en una PSP por PSPLink |

El motor es **LuaPlayerYT-MCSM**, un reproductor de Lua para la PSP que vive en un repositorio aparte: reproduce los videos PMP con sus subtítulos, dibuja por GPU y ejecuta los scripts de Lua del juego. `EBOOT.PBP` es la compilación para el XMB, `EBOOT_dev.prx` la de PSPLink. Para compilar el motor hace falta [pspdev](https://github.com/pspdev/pspdev); los scripts y los recursos no necesitan compilación.

<details>
<summary><b>Idiomas y paquetes de idioma</b></summary>

<br>

Cada idioma es una carpeta de `assets/langs/`, tanto los incluidos como los paquetes: el juego los encuentra al arrancar y los muestra en Ajustes > Idioma. Un paquete necesita solo un `lang.json` y los archivos que traduce; lo que le falte se muestra en su idioma base. El formato se describe en [`assets/langs/README.txt`](assets/langs/README.txt).

</details>

## Repositorio

El repositorio principal está en [git.entitybtw.ru](https://git.entitybtw.ru/entitybtw/mcsm_portable) (servidor propio). [GitHub](https://github.com/entitybtw/mcsm_portable) es su espejo; los issues y pull requests de allí los sigo leyendo.

## Agradecimientos

| | |
|---|---|
| **pox1016** | por adaptar Minecraft: Story Mode Netflix Interactive para YouTube |
| **Antim** | por un montón de consejos y correcciones de errores |
| **dntrnk** | por las mejoras de los menús y las grandes optimizaciones |

Y a los muchos colaboradores y a todos los que dan consejos y ayudan con el desarrollo.

<br>

<div align="center">

Gracias por apoyar el proyecto. Las contribuciones y los reportes de errores son bienvenidos.

</div>
