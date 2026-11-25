<div align="center">

# Minecraft: Story Mode Portable

**Фанатський порт Minecraft: Story Mode, сезон 1 на Sony PSP**

[English](./README.md) · [Русский](./README_RU.md) · **Українська** · [Deutsch](./README_DE.md) · [Español](./README_ES.md) · [Português (Brasil)](./README_PT_BR.md) · [Português (Portugal)](./README_PT_PT.md)

<br>

[![GitHub license](https://img.shields.io/github/license/entitybtw/mcsm_portable?color=brightgreen)](https://github.com/entitybtw/mcsm_portable/blob/main/License)
[![GitHub commit activity (branch)](https://img.shields.io/github/commit-activity/m/entitybtw/mcsm_portable?color=blue)](https://github.com/entitybtw/mcsm_portable/commits)
[![GitHub all releases](https://img.shields.io/github/downloads/entitybtw/mcsm_portable/total?logo=github&color=orange)](https://github.com/entitybtw/mcsm_portable/releases/)
[![GitHub release (with filter)](https://git.entitybtw.ru/entitybtw/mcsm_portable/badges/release.svg)](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest)
[![kan-ban board](https://img.shields.io/badge/kan--ban-board-blue)](https://github.com/users/entitybtw/projects/4)
[![extras](https://img.shields.io/badge/extras-orange)](https://git.entitybtw.ru/entitybtw/mcsm_portable_extras)

<br>

<img src="images/main_ua.jpg" width="49%" /> <img src="images/episodes_ua.jpg" width="49%" />
<img src="images/controls_ua.jpg" width="49%" /> <img src="images/lang.jpg" width="49%" />
<img src="images/game.jpg" width="49%" />

</div>

<br>

Усі п'ять епізодів інтерактивної версії Netflix ідуть на PSP як відео, з виборами, меню та збереженнями оригінальної гри.

Це фанатський проєкт, він не пов'язаний з Mojang, Microsoft, Telltale Games чи Netflix. Оригінальна гра та її версія на Netflix більше не продаються, але гра й досі варта того, щоб у неї зіграти.

## Можливості

- **Увесь сезон.** Усі п'ять епізодів з усіма гілками; зроблені вибори переходять у наступні епізоди.
- **Вибори на час**, як в оригінальній грі. Таймер можна вимкнути в налаштуваннях.
- **Інтерактивні зони**, де ви самі обираєте, що оглянути і з ким поговорити.
- **Збереження.** Автозбереження та чотири слоти.
- **Сім мов:** англійська, російська, українська, іспанська, португальська (Бразилія), португальська (Португалія) і німецька. Інші можна додати мовними паками.
- **Меню оригінальної гри**, відтворені під екран PSP.

## Вимоги

| | |
|---|---|
| **Консоль** | Будь-яка PSP, включно з PSP-1000, з кастомною прошивкою; або емулятор PPSSPP |
| **Місце** | Близько 4 ГБ на карті пам'яті, майже все — відео |

## Встановлення

1. Завантажте останній реліз на [сторінці релізів](https://git.entitybtw.ru/entitybtw/mcsm_portable/releases/latest) (або [на GitHub](https://github.com/entitybtw/mcsm_portable/releases/)).
2. Скопіюйте папку гри в `PSP/GAME/` на карті пам'яті, щоб файл опинився в `PSP/GAME/<папка>/EBOOT.PBP`.
3. Запустіть гру з XMB або відкрийте `EBOOT.PBP` у PPSSPP.

<details>
<summary><b>Запуск із джерел</b></summary>

<br>

Склонуйте репозиторій з установленим [Git LFS](https://git-lfs.com/) і виконайте `git lfs pull`: відео та субтитри зберігаються в LFS. Потім так само скопіюйте `EBOOT.PBP`, файли `.lua` та `assets/` на карту пам'яті.

</details>

## Спільнота

### Stoat (основна)

[![Join on Stoat](https://img.shields.io/badge/join%20on-Stoat-8b5cf6)](https://stoat.entitybtw.ru/invite/b2ATGEb9)

Спільнота проєкту живе в **Stoat**: новини, релізи, повідомлення про помилки та спілкування.

Stoat — це месенджер з відкритим кодом, дуже схожий на Discord: сервери, канали, голосові чати, ролі, усе прямо в браузері або в застосунку. Наш сервер працює на власному інстансі — це форк Stoat, у якому все те саме, а багато помилок виправлено. Що варто знати:

- **Це окремий сайт.** Обліковий запис Discord там не підійде: зареєструйтеся один раз на [stoat.entitybtw.ru](https://stoat.entitybtw.ru), це займе хвилину.
- **Запрошення** одразу веде на сервер: https://stoat.entitybtw.ru/invite/b2ATGEb9
- **Де користуватися.** У браузері, нічого не встановлюючи, або в десктопному клієнті [stoat-desktop](https://git.entitybtw.ru/entitybtw/stoat-desktop). Мобільний клієнт, [stoatgram](https://git.entitybtw.ru/entitybtw/stoatgram), у розробці.
- **Джерела інстансу** відкриті: [git.entitybtw.ru/entitybtw/stoat-selfhosted](https://git.entitybtw.ru/entitybtw/stoat-selfhosted)

### Discord (покинутий)

[![Discord](https://img.shields.io/badge/Discord-abandoned-57606a)](https://discord.gg/5R7YEe4q2G)

Старий сервер Discord більше не ведеться, нового там не з'являється; приходьте в Stoat. Він залишається відкритим як архів: https://discord.gg/5R7YEe4q2G

## Розробникам

Документація лежить у [`docs/`](docs/README.md) (англійською):

| Сторінка | Про що |
|---|---|
| [ENGINE.md](docs/ENGINE.md) | Движок та його Lua API |
| [GAME.md](docs/GAME.md) | Граф сюжету, вибори, збереження, меню, як робляться відео |
| [LANGUAGES.md](docs/LANGUAGES.md) | Мови, субтитри, глосарій імен і термінів |
| [TESTING.md](docs/TESTING.md) | Тести в PPSSPP і на PSP через PSPLink |

Движок — **LuaPlayerYT-MCSM**, Lua-плеєр для PSP, що лежить в окремому репозиторії: він відтворює відео PMP із субтитрами, малює через GPU і виконує Lua-скрипти гри. `EBOOT.PBP` — збірка для XMB, `EBOOT_dev.prx` — для PSPLink. Для збірки движка потрібен [pspdev](https://github.com/pspdev/pspdev); скрипти й асети збирати не потрібно.

<details>
<summary><b>Мови та мовні паки</b></summary>

<br>

Кожна мова — це папка в `assets/langs/`, і вбудовані, і паки: гра знаходить їх під час запуску і показує в Налаштування > Мова. Паку потрібні лише `lang.json` і ті файли, які він перекладає; усе, чого в ньому немає, показується його базовою мовою. Формат описано в [`assets/langs/README.txt`](assets/langs/README.txt).

</details>

## Репозиторій

Основний репозиторій — на [git.entitybtw.ru](https://git.entitybtw.ru/entitybtw/mcsm_portable) (власний сервер). [GitHub](https://github.com/entitybtw/mcsm_portable) — його дзеркало; скарги та пул-реквести там я досі читаю.

## Подяка

| | |
|---|---|
| **pox1016** | за адаптацію Minecraft: Story Mode Netflix Interactive для YouTube |
| **Antim** | за купу порад і виправлення помилок |
| **dntrnk** | за покращення меню та великі оптимізації |

А також усім контриб'юторам і кожному, хто дає поради та допомагає в розробці.

<br>

<div align="center">

Дякую за підтримку проєкту. Допомога та повідомлення про помилки вітаються.

</div>
