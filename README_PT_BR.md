<div align="center">

# Minecraft: Story Mode Portable

**Um port de fãs de Minecraft: Story Mode, temporada 1, para o Sony PSP**

[English](./README.md) · [Русский](./README_RU.md) · [Українська](./README_UA.md) · [Deutsch](./README_DE.md) · [Español](./README_ES.md) · **Português (Brasil)** · [Português (Portugal)](./README_PT_PT.md)

<br>

[![GitHub license](https://img.shields.io/github/license/entitybtw/mcsm_portable?color=brightgreen)](https://github.com/entitybtw/mcsm_portable/blob/main/License)
[![GitHub commit activity (branch)](https://img.shields.io/github/commit-activity/m/entitybtw/mcsm_portable?color=blue)](https://github.com/entitybtw/mcsm_portable/commits)
[![GitHub all releases](https://img.shields.io/github/downloads/entitybtw/mcsm_portable/total?logo=github&color=orange)](https://github.com/entitybtw/mcsm_portable/releases/)
[![GitHub release (with filter)](https://git.entitybtw.ru/entitybtw/mcsm_portable/badges/release.svg)](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest)
[![kan-ban board](https://img.shields.io/badge/kan--ban-board-blue)](https://github.com/users/entitybtw/projects/4)
[![extras](https://img.shields.io/badge/extras-orange)](https://git.entitybtw.ru/entitybtw/mcsm_portable_extras)

<br>

<img src="images/main_pt_br.jpg" width="49%" /> <img src="images/episodes_pt_br.jpg" width="49%" />
<img src="images/controls_pt_br.jpg" width="49%" /> <img src="images/lang.jpg" width="49%" />
<img src="images/game.jpg" width="49%" />

</div>

<br>

Todos os cinco episódios da edição interativa da Netflix rodam no PSP como vídeo, com as escolhas, os menus e os saves do jogo original.

Este é um projeto de fãs. Não tem vínculo com a Mojang, a Microsoft, a Telltale Games ou a Netflix. O jogo original e a sua versão da Netflix não são mais vendidos, mas o jogo ainda vale a pena.

## Recursos

- **A temporada inteira.** Todos os cinco episódios com as suas ramificações; as escolhas feitas passam para os episódios seguintes.
- **Escolhas com tempo**, como no jogo original. O cronômetro pode ser desligado nos ajustes.
- **Zonas interativas**, onde você escolhe o que olhar e com quem falar.
- **Saves.** Salvamento automático e quatro slots.
- **Sete idiomas:** inglês, russo, ucraniano, espanhol, português (Brasil), português (Portugal) e alemão. Outros podem ser adicionados como pacotes de idioma.
- **Os menus do jogo original**, recriados para a tela do PSP.

## Requisitos

| | |
|---|---|
| **Console** | Qualquer PSP, inclusive o PSP-1000, com custom firmware; ou o emulador PPSSPP |
| **Espaço livre** | Cerca de 4 GB no Memory Stick, quase tudo em vídeo |

## Instalação

1. Baixe a versão mais recente na [página de releases](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest) (ou [no GitHub](https://github.com/entitybtw/mcsm_portable/releases/)).
2. Copie a pasta do jogo para `PSP/GAME/` no Memory Stick, de modo que o arquivo fique em `PSP/GAME/<pasta>/EBOOT.PBP`.
3. Inicie o jogo pelo XMB, ou abra `EBOOT.PBP` no PPSSPP.

<details>
<summary><b>Rodar a partir do código-fonte</b></summary>

<br>

Clone o repositório com o [Git LFS](https://git-lfs.com/) instalado e rode `git lfs pull`: os vídeos e as legendas são arquivos de LFS. Depois copie `EBOOT.PBP`, os arquivos `.lua` e `assets/` para o Memory Stick da mesma forma.

</details>

## Comunidade

### Stoat (principal)

[![Join on Stoat](https://img.shields.io/badge/join%20on-Stoat-8b5cf6)](https://stoat.entitybtw.ru/invite/b2ATGEb9)

A comunidade do projeto vive no **Stoat**: novidades, releases, relatos de bugs e conversa.

O Stoat é um aplicativo de chat de código aberto, muito parecido com o Discord: servidores, canais, voz, cargos, tudo no navegador ou em um aplicativo. O nosso servidor roda numa instância própria, um fork do Stoat com os mesmos recursos e muitos bugs corrigidos. Algumas coisas que vale saber:

- **É um site separado.** A sua conta do Discord não funciona lá: cadastre-se uma vez em [stoat.entitybtw.ru](https://stoat.entitybtw.ru), leva um minuto.
- **O convite** leva direto ao servidor: https://stoat.entitybtw.ru/invite/b2ATGEb9
- **Onde usar.** No navegador, sem instalar nada; ou no cliente de desktop [stoat-desktop](https://git.entitybtw.ru/entitybtw/stoat-desktop). O cliente móvel, [stoatgram](https://git.entitybtw.ru/entitybtw/stoatgram), está em desenvolvimento.
- **O código da instância** é aberto: [git.entitybtw.ru/entitybtw/stoat-selfhosted](https://git.entitybtw.ru/entitybtw/stoat-selfhosted)

### Discord (abandonado)

[![Discord](https://img.shields.io/badge/Discord-abandoned-57606a)](https://discord.gg/5R7YEe4q2G)

O antigo servidor do Discord não é mais mantido e nada de novo aparece por lá; venha para o Stoat. Ele continua aberto como arquivo: https://discord.gg/5R7YEe4q2G

## Para desenvolvedores

A documentação fica em [`docs/`](docs/README.md) (em inglês):

| Página | Sobre o que é |
|---|---|
| [ENGINE.md](docs/ENGINE.md) | A engine e a sua API de Lua |
| [GAME.md](docs/GAME.md) | O grafo da história, as escolhas, os saves, os menus, como os vídeos são feitos |
| [LANGUAGES.md](docs/LANGUAGES.md) | Idiomas, legendas, o glossário de nomes e termos |
| [TESTING.md](docs/TESTING.md) | Testes no PPSSPP e num PSP pelo PSPLink |

A engine é a **LuaPlayerYT-MCSM**, um player de Lua para o PSP que fica num repositório separado: ela reproduz os vídeos PMP com as suas legendas, desenha pela GPU e executa os scripts de Lua do jogo. `EBOOT.PBP` é a build para o XMB, `EBOOT_dev.prx` a do PSPLink. Para compilar a engine é preciso o [pspdev](https://github.com/pspdev/pspdev); os scripts e os assets não precisam de build.

<details>
<summary><b>Idiomas e pacotes de idioma</b></summary>

<br>

Cada idioma é uma pasta em `assets/langs/`, tanto os incluídos quanto os pacotes: o jogo os encontra ao iniciar e os lista em Ajustes > Idioma. Um pacote precisa apenas de um `lang.json` e dos arquivos que traduz; o que faltar aparece no seu idioma base. O formato está descrito em [`assets/langs/README.txt`](assets/langs/README.txt).

</details>

## Repositório

O repositório principal está em [git.entitybtw.ru](https://git.entitybtw.ru/entitybtw/mcsm_portable) (servidor próprio). O [GitHub](https://github.com/entitybtw/mcsm_portable) é o seu espelho; issues e pull requests de lá eu ainda leio.

## Agradecimentos

| | |
|---|---|
| **pox1016** | por adaptar Minecraft: Story Mode Netflix Interactive para o YouTube |
| **Antim** | por um monte de conselhos e correções de bugs |
| **dntrnk** | pelas melhorias nos menus e pelas grandes otimizações |

E aos muitos colaboradores e a todos que dão conselhos e ajudam no desenvolvimento.

<br>

<div align="center">

Obrigado por apoiar o projeto. Contribuições e relatos de bugs são bem-vindos.

</div>
