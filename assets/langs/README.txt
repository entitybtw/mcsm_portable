LANGUAGES / ЯЗЫКИ

Every language of the game is a folder here, the built-in ones and the
language packs alike. The game finds them when it starts and shows them in
Settings > Language (and in the pause menu).

Каждый язык игры — это папка здесь, встроенные и языковые паки одинаково.
Игра находит их при запуске и показывает в Настройки > Язык (и в меню
паузы).

assets/langs/<folder>/
    lang.json         required / обязателен
    ui_strings.lua    the interface strings / строки интерфейса (optional)
    subtitles/
        episode1/ ... episode5/
                      the .srt files, the same tree as en/subtitles/episode1.
                      Only the files you have: a missing one is shown in the
                      "base" language.
                      .srt в том же дереве, что и en/subtitles/episode1.
                      Только те файлы, что есть: недостающие показываются
                      на языке "base".

lang.json:
{
    "name": "leetspeak",
    "code": "l33t",
    "author": "Your name",
    "version": "1.0",
    "description": "leetspeak subtitles for episodes 1 and 2.",
    "script": "latin",
    "base": "en"
}
    name         the name in the language list (required)
    code         a short id, lower case (default: the folder name)
    script       "latin" or "cyrillic": the font of the text (default latin)
    base         the language for what this one does not have (default en);
                 any code of this folder: en, ru, es, ua, pt_br, pt_pt, ...
    author, version, description: for the people who make the packs
    order        the place in the list (the built-in languages use 1-6;
                 without it a language comes after them, by name)
    builtin      true only for the languages that come with the game

ui_strings.lua: the same tables as en/ui_strings.lua (ui = { ... },
choices_one = { ... }, ... choices_five = { ... }), only with the keys you
translate; the others stay in the base language. Keep %d / %s in the
strings. The files are UTF-8.

The .srt format: the usual one (number, "00:00:01,000 --> 00:00:02,500",
text, an empty line). Put a space on both sides of "-->". Copy the timings
of the English file of the same clip: they match the video.

English (en) must stay: it is the reference and the last fallback.
