<div align="center">

# Minecraft: Story Mode Portable

**Um port de fãs de Minecraft: Story Mode, temporada 1, para a Sony PSP**

[English](./README.md) · [Русский](./README_RU.md) · [Українська](./README_UA.md) · [Deutsch](./README_DE.md) · [Español](./README_ES.md) · [Português (Brasil)](./README_PT_BR.md) · **Português (Portugal)**

<br>

[![GitHub license](https://img.shields.io/github/license/entitybtw/mcsm_portable?color=brightgreen)](https://github.com/entitybtw/mcsm_portable/blob/main/License)
[![GitHub commit activity (branch)](https://img.shields.io/github/commit-activity/m/entitybtw/mcsm_portable?color=blue)](https://github.com/entitybtw/mcsm_portable/commits)
[![GitHub all releases](https://img.shields.io/github/downloads/entitybtw/mcsm_portable/total?logo=github&color=orange)](https://github.com/entitybtw/mcsm_portable/releases/)
[![GitHub release (with filter)](https://git.entitybtw.ru/entitybtw/mcsm_portable/badges/release.svg)](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest)
[![kan-ban board](https://img.shields.io/badge/kan--ban-board-blue)](https://github.com/users/entitybtw/projects/4)
[![extras](https://img.shields.io/badge/extras-orange)](https://git.entitybtw.ru/entitybtw/mcsm_portable_extras)

<br>

<img src="images/main_pt_pt.jpg" width="49%" /> <img src="images/episodes_pt_pt.jpg" width="49%" />
<img src="images/controls_pt_pt.jpg" width="49%" /> <img src="images/lang.jpg" width="49%" />
<img src="images/game.jpg" width="49%" />

</div>

<br>

Os cinco episódios da edição interativa da Netflix correm na PSP como vídeo, com as escolhas, os menus e os jogos guardados do jogo original.

Este é um projeto de fãs. Não está associado à Mojang, à Microsoft, à Telltale Games nem à Netflix. O jogo original e a sua versão da Netflix já não são vendidos, mas o jogo continua a valer a pena.

## Funcionalidades

- **A temporada inteira.** Os cinco episódios com todas as suas ramificações; as escolhas feitas passam para os episódios seguintes.
- **Escolhas com tempo**, como no jogo original. O temporizador pode ser desligado nas definições.
- **Zonas interativas**, onde escolhe o que observar e com quem falar.
- **Jogos guardados.** Gravação automática e quatro slots.
- **Sete idiomas:** inglês, russo, ucraniano, espanhol, português (Brasil), português (Portugal) e alemão. Podem ser acrescentados outros como pacotes de idioma.
- **Os menus do jogo original**, recriados para o ecrã da PSP.

## Requisitos

| | |
|---|---|
| **Consola** | Qualquer PSP, incluindo a PSP-1000, com custom firmware; ou o emulador PPSSPP |
| **Espaço livre** | Cerca de 4 GB no Memory Stick, quase tudo em vídeo |

## Instalação

1. Transfira a versão mais recente da [página de lançamentos](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest) (ou [do GitHub](https://github.com/entitybtw/mcsm_portable/releases/)).
2. Copie a pasta do jogo para `PSP/GAME/` no Memory Stick, de modo que o ficheiro fique em `PSP/GAME/<pasta>/EBOOT.PBP`.
3. Inicie o jogo a partir do XMB, ou abra `EBOOT.PBP` no PPSSPP.

<details>
<summary><b>Executar a partir do código-fonte</b></summary>

<br>

Clone o repositório com o [Git LFS](https://git-lfs.com/) instalado e execute `git lfs pull`: os vídeos e as legendas são ficheiros de LFS. Depois copie `EBOOT.PBP`, os ficheiros `.lua` e `assets/` para o Memory Stick da mesma forma.

</details>

## Comunidade

### Stoat (principal)

[![Join on Stoat](https://img.shields.io/badge/join%20on-Stoat-8b5cf6)](https://stoat.entitybtw.ru/invite/b2ATGEb9)

A comunidade do projeto vive no **Stoat**: novidades, lançamentos, relatos de erros e conversa.

O Stoat é uma aplicação de chat de código aberto, muito semelhante ao Discord: servidores, canais, voz, cargos, tudo no navegador ou numa aplicação. O nosso servidor corre numa instância própria, um fork do Stoat com as mesmas funcionalidades e muitos erros corrigidos. Algumas coisas que convém saber:

- **É um site separado.** A sua conta do Discord não funciona lá: registe-se uma vez em [stoat.entitybtw.ru](https://stoat.entitybtw.ru), demora um minuto.
- **O convite** leva diretamente ao servidor: https://stoat.entitybtw.ru/invite/b2ATGEb9
- **Onde usar.** No navegador, sem instalar nada; ou no cliente de ambiente de trabalho [stoat-desktop](https://git.entitybtw.ru/entitybtw/stoat-desktop). O cliente móvel, [stoatgram](https://git.entitybtw.ru/entitybtw/stoatgram), está em desenvolvimento.
- **O código da instância** é aberto: [git.entitybtw.ru/entitybtw/stoat-selfhosted](https://git.entitybtw.ru/entitybtw/stoat-selfhosted)

### Discord (abandonado)

[![Discord](https://img.shields.io/badge/Discord-abandoned-57606a)](https://discord.gg/5R7YEe4q2G)

O antigo servidor do Discord já não é mantido e nele não aparece nada de novo; venha para o Stoat. Continua aberto como arquivo: https://discord.gg/5R7YEe4q2G

## Para programadores

A documentação está em [`docs/`](docs/README.md) (em inglês):

| Página | Sobre o que é |
|---|---|
| [ENGINE.md](docs/ENGINE.md) | O motor e a sua API de Lua |
| [GAME.md](docs/GAME.md) | O grafo da história, as escolhas, os jogos guardados, os menus, como os vídeos são feitos |
| [LANGUAGES.md](docs/LANGUAGES.md) | Idiomas, legendas, o glossário de nomes e termos |
| [TESTING.md](docs/TESTING.md) | Testes no PPSSPP e numa PSP através do PSPLink |

O motor é o **LuaPlayerYT-MCSM**, um leitor de Lua para a PSP que fica num repositório separado: reproduz os vídeos PMP com as suas legendas, desenha pela GPU e executa os scripts de Lua do jogo. `EBOOT.PBP` é a compilação para o XMB, `EBOOT_dev.prx` a do PSPLink. Para compilar o motor é preciso o [pspdev](https://github.com/pspdev/pspdev); os scripts e os assets não precisam de compilação.

<details>
<summary><b>Idiomas e pacotes de idioma</b></summary>

<br>

Cada idioma é uma pasta em `assets/langs/`, tanto os incluídos como os pacotes: o jogo encontra-os ao arrancar e lista-os em Definições > Idioma. Um pacote precisa apenas de um `lang.json` e dos ficheiros que traduz; o que faltar aparece no seu idioma base. O formato está descrito em [`assets/langs/README.txt`](assets/langs/README.txt).

</details>

## Repositório

O repositório principal está em [git.entitybtw.ru](https://git.entitybtw.ru/entitybtw/mcsm_portable) (servidor próprio). O [GitHub](https://github.com/entitybtw/mcsm_portable) é o seu espelho; issues e pull requests de lá continuo a lê-los.

## Agradecimentos

| | |
|---|---|
| **pox1016** | por adaptar Minecraft: Story Mode Netflix Interactive para o YouTube |
| **Antim** | por muitos conselhos e correções de erros |
| **dntrnk** | pelas melhorias nos menus e pelas grandes otimizações |

E aos muitos colaboradores e a todos os que dão conselhos e ajudam no desenvolvimento.

<br>

<div align="center">

Obrigado por apoiar o projeto. Contribuições e relatos de erros são bem-vindos.

</div>
