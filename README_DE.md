<div align="center">

# Minecraft: Story Mode Portable

**Ein Fan-Port von Minecraft: Story Mode, Staffel 1, für die Sony PSP**

[English](./README.md) · [Русский](./README_RU.md) · [Українська](./README_UA.md) · **Deutsch** · [Español](./README_ES.md) · [Português (Brasil)](./README_PT_BR.md) · [Português (Portugal)](./README_PT_PT.md)

<br>

[![GitHub license](https://img.shields.io/github/license/entitybtw/mcsm_portable?color=brightgreen)](https://github.com/entitybtw/mcsm_portable/blob/main/License)
[![GitHub commit activity (branch)](https://img.shields.io/github/commit-activity/m/entitybtw/mcsm_portable?color=blue)](https://github.com/entitybtw/mcsm_portable/commits)
[![GitHub all releases](https://img.shields.io/github/downloads/entitybtw/mcsm_portable/total?logo=github&color=orange)](https://github.com/entitybtw/mcsm_portable/releases/)
[![GitHub release (with filter)](https://git.entitybtw.ru/entitybtw/mcsm_portable/badges/release.svg)](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest)
[![kan-ban board](https://img.shields.io/badge/kan--ban-board-blue)](https://github.com/users/entitybtw/projects/4)
[![extras](https://img.shields.io/badge/extras-orange)](https://git.entitybtw.ru/entitybtw/mcsm_portable_extras)

<br>

<img src="images/main_de.jpg" width="49%" /> <img src="images/episodes_de.jpg" width="49%" />
<img src="images/controls_de.jpg" width="49%" /> <img src="images/lang.jpg" width="49%" />
<img src="images/game.jpg" width="49%" />

</div>

<br>

Alle fünf Episoden der interaktiven Netflix-Ausgabe laufen auf der PSP als Video, mit den Entscheidungen, den Menüs und den Spielständen des Originalspiels.

Dies ist ein Fanprojekt. Es steht in keiner Verbindung zu Mojang, Microsoft, Telltale Games oder Netflix. Das Originalspiel und seine Netflix-Version werden nicht mehr verkauft, aber das Spiel ist es immer noch wert, gespielt zu werden.

## Funktionen

- **Die ganze Staffel.** Alle fünf Episoden mit ihren Verzweigungen; getroffene Entscheidungen werden in den späteren Episoden übernommen.
- **Entscheidungen mit Zeitlimit**, wie im Originalspiel. Der Timer lässt sich in den Einstellungen abschalten.
- **Interaktive Zonen**, in denen Sie selbst wählen, was Sie ansehen und mit wem Sie sprechen.
- **Spielstände.** Autospeichern und vier Speicherplätze.
- **Sieben Sprachen:** Englisch, Russisch, Ukrainisch, Spanisch, Portugiesisch (Brasilien), Portugiesisch (Portugal) und Deutsch. Weitere lassen sich als Sprachpakete hinzufügen.
- **Die Menüs des Originalspiels**, für den PSP-Bildschirm nachgebaut.

## Voraussetzungen

| | |
|---|---|
| **Konsole** | Jede PSP, auch die PSP-1000, mit Custom Firmware; oder der PPSSPP-Emulator |
| **Freier Speicher** | Etwa 4 GB auf dem Memory Stick, fast alles davon Video |

## Installation

1. Laden Sie die neueste Version von der [Release-Seite](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest) herunter (oder [von GitHub](https://github.com/entitybtw/mcsm_portable/releases/)).
2. Kopieren Sie den Spielordner nach `PSP/GAME/` auf dem Memory Stick, sodass die Datei unter `PSP/GAME/<Ordner>/EBOOT.PBP` liegt.
3. Starten Sie das Spiel aus dem XMB, oder öffnen Sie `EBOOT.PBP` in PPSSPP.

<details>
<summary><b>Aus dem Quelltext starten</b></summary>

<br>

Klonen Sie das Repository mit installiertem [Git LFS](https://git-lfs.com/) und führen Sie `git lfs pull` aus: Die Videos und die Untertitel sind LFS-Dateien. Kopieren Sie dann `EBOOT.PBP`, die `.lua`-Dateien und `assets/` auf dieselbe Weise auf den Memory Stick.

</details>

## Community

### Stoat (Hauptkanal)

[![Join on Stoat](https://img.shields.io/badge/join%20on-Stoat-8b5cf6)](https://stoat.entitybtw.ru/invite/b2ATGEb9)

Die Community des Projekts lebt auf **Stoat**: Neuigkeiten, Releases, Fehlerberichte und Gespräche.

Stoat ist eine Open-Source-Chat-App, ähnlich wie Discord: Server, Kanäle, Sprachchat, Rollen, alles im Browser oder in einer App. Unser Server läuft auf einer eigenen Instanz, einem Fork von Stoat mit denselben Funktionen und vielen behobenen Fehlern. Ein paar Dinge, die man wissen sollte:

- **Es ist eine eigene Website.** Ein Discord-Konto funktioniert dort nicht: Registrieren Sie sich einmal auf [stoat.entitybtw.ru](https://stoat.entitybtw.ru), das dauert eine Minute.
- **Die Einladung** führt direkt auf den Server: https://stoat.entitybtw.ru/invite/b2ATGEb9
- **Wo man es nutzt.** Im Browser, ohne etwas zu installieren; oder im Desktop-Client [stoat-desktop](https://git.entitybtw.ru/entitybtw/stoat-desktop). Ein mobiler Client, [stoatgram](https://git.entitybtw.ru/entitybtw/stoatgram), ist in Entwicklung.
- **Der Quelltext der Instanz** ist offen: [git.entitybtw.ru/entitybtw/stoat-selfhosted](https://git.entitybtw.ru/entitybtw/stoat-selfhosted)

### Discord (aufgegeben)

[![Discord](https://img.shields.io/badge/Discord-abandoned-57606a)](https://discord.gg/5R7YEe4q2G)

Der alte Discord-Server wird nicht mehr betreut, dort erscheint nichts Neues mehr; kommen Sie stattdessen zu Stoat. Er bleibt als Archiv geöffnet: https://discord.gg/5R7YEe4q2G

## Für Entwickler

Die Dokumentation liegt in [`docs/`](docs/README.md) (auf Englisch):

| Seite | Inhalt |
|---|---|
| [ENGINE.md](docs/ENGINE.md) | Die Engine und ihre Lua-API |
| [GAME.md](docs/GAME.md) | Der Handlungsgraph, Entscheidungen, Spielstände, Menüs, wie die Videos entstehen |
| [LANGUAGES.md](docs/LANGUAGES.md) | Sprachen, Untertitel, das Glossar der Namen und Begriffe |
| [TESTING.md](docs/TESTING.md) | Tests in PPSSPP und auf einer PSP über PSPLink |

Die Engine ist **LuaPlayerYT-MCSM**, ein Lua-Player für die PSP in einem eigenen Repository: Er spielt die PMP-Videos mit ihren Untertiteln ab, zeichnet über die GPU und führt die Lua-Skripte des Spiels aus. `EBOOT.PBP` ist der Build fürs XMB, `EBOOT_dev.prx` der für PSPLink. Zum Bauen der Engine wird [pspdev](https://github.com/pspdev/pspdev) benötigt; die Skripte und die Assets müssen nicht gebaut werden.

<details>
<summary><b>Sprachen und Sprachpakete</b></summary>

<br>

Jede Sprache ist ein Ordner in `assets/langs/`, die eingebauten und die Pakete gleichermaßen: Das Spiel findet sie beim Start und listet sie unter Einstellungen > Sprache auf. Ein Paket braucht nur eine `lang.json` und die Dateien, die es übersetzt; was fehlt, wird in seiner Basissprache angezeigt. Das Format ist in [`assets/langs/README.txt`](assets/langs/README.txt) beschrieben.

</details>

## Repository

Das Haupt-Repository liegt auf [git.entitybtw.ru](https://git.entitybtw.ru/entitybtw/mcsm_portable) (selbst gehostet). [GitHub](https://github.com/entitybtw/mcsm_portable) ist dessen Spiegel; Issues und Pull Requests dort lese ich weiterhin.

## Danke

| | |
|---|---|
| **pox1016** | für die Anpassung von Minecraft: Story Mode Netflix Interactive für YouTube |
| **Antim** | für viele Ratschläge und Fehlerbehebungen |
| **dntrnk** | für die Menüverbesserungen und große Optimierungen |

Und an die vielen Mitwirkenden und alle, die Ratschläge geben und bei der Entwicklung helfen.

<br>

<div align="center">

Danke für die Unterstützung des Projekts. Beiträge und Fehlerberichte sind willkommen.

</div>
