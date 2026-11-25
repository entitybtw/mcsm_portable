# Languages and subtitles

Every language, built-in or a language pack, is a folder of `assets/langs/`. The game finds them at start (`scanLanguages` in `assets/misc/lang.lua`), and nothing about a language is hard-coded. The format for pack authors is in `assets/langs/README.txt`.

| Code | Name | Base | Notes |
|---|---|---|---|
| `en` | English | none | The reference and the last fallback; must always exist |
| `ru` | Русский | en | Cyrillic; episode 1 is a human translation with its own line split in 17 files |
| `ua` | Українська | en | Cyrillic; was `uk`, a saved `uk` is migrated |
| `es` | Español | en | Latin American ("ustedes") |
| `pt_br` | Português (Brasil) | en | Was `pt`; a saved `pt` is migrated |
| `pt_pt` | Português (Portugal) | pt_br | European Portuguese |
| `de` | Deutsch | en | Menus write "ss" for "ß"; the font carries "ß" as well (`work/font_nearest/add_sz.py` drew it, the subtitles use it) |

## How a language is chosen

**First launch.** `getlang()` takes the saved language if it exists, else the PSP system language (`US→en, ES→es, RU→ru, PT→pt_br, DE→de`), else English. Ukrainian does not exist as a PSP system language.

**Fallbacks**, so a partial language still works:

- Subtitles: `ResolveSubs(path)` (called by `PMP.playExt`) uses the file of the current language, or of its `base`, and so on.
- Strings: `loadStrings(code)` loads English, then each language of the base chain, then the language itself, key by key. Only the globals `ui` and `choices_one` to `choices_five` are read from a `ui_strings.lua`.
- Fonts: `script: "cyrillic"` gets unifont (16 px menus and subtitles, 12 px small text); Latin gets `assets/mcgrid12.ttf` for the menus, minecraft.ttf at 16 px for the subtitles (twice the design, so crisp and the same height as unifont) and 8 px for the small text. `IsCyrillic(code)` is the only switch.
- `mcgrid12.ttf` is minecraft.ttf at 12 px moved onto the pixels of the screen: the same letterforms, every cell of the render a rectangle of 80 units (upem 960) that covers a part of one pixel. minecraft.ttf is drawn on an 8 px em, so at 12 px a design pixel is 1.5 px and every edge is antialiased; the font takes that 12 px render and keeps its grey: a cell is drawn at the level three prints of the source would give it — the atlas of intraFont keeps the top 4 bits of a glyph, `a = v >> 4`, a print paints `17 * a`, and three prints paint `t = 255 * (1 - (1 - 17 * a / 255)^3)` — and the cell takes the level `L` whose `17 * L` is nearest to `t`. Working from the 8 bits of the render instead of from `a` and letting the width of the rectangle land in the next bin of the atlas made the cells too bright by up to 17 of 255 and threw away the light grey that softens every curve: that was the staircase. A 1.5 px stem is then one solid pixel and one grey one — the weight and the soft edges of the old three prints, but every edge inside a pixel and no staircase. A binary mask cannot do that: at 128 the half cells become full pixels and the curves are a staircase of 1 px steps (ragged); at 76 (the cells the prints show as 167 of 255) it is the closest mask, but the grey build carries the prints' levels. 16 levels cannot hold the prints' values exactly (the prints of the levels 119, 153, 204, 221, 238 are 124, 154, 200, 229, 239), so a cell may be 8 of 255 off — checked on the whole font, no cell is further; the shadow is printed once from the same cells and is therefore a crisp version of the prints' (its half cells are darker than theirs, up to 40 of 255 on a grey button).
- The grey needs no auto-hinter: `lang.lua` loads this font as `intraFont.load("assets/mcgrid12.ttf", 12, true)`, and the third argument makes the engine rasterise it with `FT_LOAD_NO_AUTOHINT`. Otherwise FreeType snaps the edges of every rectangle (255/221 comes out 192/192) and the text is a flat grey. The flag is per font: unifont keeps the auto-hinter (519 of its 533 glyphs would change at 12 px without it), so every ru/ua screen stays byte-identical.
- The cells come from FreeType's own raster of minecraft.ttf at 12 px with the flags the engine uses (`FT_LOAD_RENDER | FT_LOAD_TARGET_NORMAL`), placed by the bitmap left and top, and the left side bearing of each glyph is its ink, so every glyph lands on the same rows and columns as the source, accents and cedilla included. 281 codes, cell for cell equal to the three prints. Ascender and descender are 11 px and -2 px, the numbers of minecraft.ttf at 12 px, because intraFont places the text by `advancey - bitmap_top`; the advances are the source's as FreeType hints them at 12 px (the auto-hinter rounds 9.5 px to 10, so a rounded design advance would make every string with `T`, `z`, `I`, `-`, `_` or an accent shorter), so `textW` of every string of the five Latin bundles equals the three prints: 2906 of 2906 in PPSSPP. Built by `work/font_nearest/build_grid12.py alpha --fix` (not committed in `work/`), which also verifies itself: it rasterises the saved font with the flags of the engine and fails unless every one of the 11 347 cells is the level the prints make. The `raw` variant keeps the level of the source instead of the prints' one and is printed three times, like minecraft.ttf was: that build is the three prints byte for byte (`work/font_nearest/mcgrid12_raw_fix.ttf`, checked on the sample lines in PPSSPP).
- `printSoftText` (`assets/misc/lang.lua`) is still the one way a line of the UI is drawn (the menus shadowed by `drawShadowedText`, the answers of the choices on their black pill without a shadow): the grid font takes one print with nearest sampling, every other font one print.
- The font files themselves, where each comes from and the terms it comes with: [`assets/FONTS.md`](../assets/FONTS.md).

**Menus.** `assets/misc/language.lua` (settings) and `pause_language.lua` use `assets/misc/langmenu.lua`: a scrolling list of 5 visible buttons, with a scrollbar when there are more languages. A long name scrolls on the selected button.

## Subtitle files

`assets/langs/<code>/subtitles/episodeN/<same path as the video>.srt`, in UTF-8. English is the reference; the other languages translate it line by line with the same timings.

What the engine accepts (`parseSRT`):

- The usual block: number, `00:00:01,000 --> 00:00:02,500`, text lines, an empty line.
- **A space on both sides of `-->`.** Without it the parser stops and the rest of the file is lost.
- An empty line between blocks is required. A block without text swallows the next block.
- At most 256 cues per file and 512 bytes of text per cue.
- A cue with `end <= start`, or one that starts after the end of the video, never shows.
- Timestamps use a comma. Loose forms like `0:01:52,000` or `00:00:7,807` read correctly.
- Files use CRLF in places: turn `\r\n` into `\n` before parsing them in a script.

## Timing rules

- Timings made by a person are the reference: the English base of episodes 1 to 4 and the Russian of episode 1. **Never retime in bulk.** An AI commit once changed about 580 timings this way (208bd0585).
- Change a timing only when it is measured against the speech, and only for lines off by more than about a second.
- A line may be extended to the end of its speech, but never past the start of the next line.
- **A cue must last long enough to be typed.** `playExt` types a cue at 0.01 s per byte and the engine drops the cue at its end time, so a cue shorter than its own text stops mid-word. Every cue therefore lasts at least `bytes of text × 0.01 s + 0.25 s` of reading, taken from the free time after it; when that is not enough, the next cue's start moves later by what that cue can spare (it keeps its own typing time plus 0.25 s). Nothing else moves. This is the one mechanical pass allowed over the timings, and it was run once over ru, ua, pt_br, pt_pt and de: about 1.4 thousand cues were lengthened, and no text was lost — a stub that repeated a neighbouring line word for word was dropped only when the same words still play within 1.5 s. Cues under 0.4 s take the free time after them too: 0.1 s is three frames and cannot be read. Ten or so cues per language stay shorter because the next cue starts immediately after them.
- A cue that plays in one language and not in another is a hole in the pack, not a timing: fill it at the English time with the word the same language already uses for that line, and only for lines the corpus already translates (interjections, a few short sentences). Nothing is invented.
- The one exception, decided by the maintainer: the English and the Spanish are replaced by the Netflix subtitles with their own timings (made by people, placed on our clips by the speech, "The Netflix subtitles" below). The other languages keep their timings. Their cues whose English changed in meaning were translated again from the Netflix English, and the lines they lacked were added at the Netflix times where no cue of theirs is; the Russian of episode 1 was changed only where it was wrong in meaning.

## The Netflix subtitles

The subtitles of the Netflix version (English CC and Spanish MX, one file per episode) are the source of the English and Spanish being made now. A file holds every segment of the interactive episode on one timeline of 7 to 19 hours: both Jesses, every branch, so one line is there several times, in several copies of a segment that differ in their lines or in their pace. The Spanish file is on the same timeline as the English one. The English has CC markup to remove: sound tags (`[groans]`), speaker names (`[Jesse] He's still down there!`), and two speakers in one cue as `-line` / `-line`. A clip of ours is not always one segment: it can join two (a fight shared by the branches, then the branch). It is placed by its own speech, not by our old subtitles (their timings are coarse in places, seconds off in episode 2): each Netflix line heard in the clip gives an offset, and the copy that belongs to our video keeps one offset over its lines.

What the placement has to handle:

- Two copies of one line can both land in a clip, cut differently ("We need three stone ... to make one." and "and one pile of redstone dust to make one."): of two cues that overlap in time, the one whose words are in the other goes.
- A cue of another choice sits right next to ours on the timeline ("He's lost control of it!" before "Ivor, what are you doing?"): a cue not heard while three or more other words are clearly said is dropped, unless our old English has the same line there.
- Cues of sounds only, or only "Oh!" under a sheep, are no reason to stop following a segment past its last heard line.
- The Spanish has style markup (`<span style="style.default_1">`) that the engine would show as text.
- Ties between candidate lines must be broken in a fixed order: Python iterates sets of strings in a different order on every run.
- Our old lines that Netflix lacks are kept in the free time, only their sentences that Netflix does not have ("He was a great pig." where this copy of Netflix has only "I am so sorry.").

On screen, `playExt` wraps a line at 440 px and puts an empty row between the lines of a cue, and a Netflix line is up to about 50 characters, close to 440 px in minecraft.ttf at 16 px: a two-speaker cue takes 3 rows, 4 or 5 when a line wraps.

## Speech recognition

A second opinion, not the truth: in fights and under music two models can agree on the wrong words, so a verdict needs two measures that agree and a person reading it. With `faster-whisper`, do not use voice activity detection (`vad_filter=True`, or the batched mode): it takes speech over music for silence.

## Glossary

| English | ru | ua | es | pt_br | pt_pt | de |
|---|---|---|---|---|---|---|
| Wither Storm | Шторм Визера | Шторм Візера | Tormenta Wither | Tempestade de Wither | Tempestade de Wither | Wither-Sturm |
| Order of the Stone | Орден Камня | Орден Каменя | Orden de la Piedra | Ordem da Pedra | Ordem da Pedra | Orden des Steins |
| Formidi-Bomb | Гипербомба | Гіпербомба | Hiperbomba | Bomba Formidável | Formidi-Bomba | Formidi-Bombe |
| Command Block | командный блок | командний блок | bloque de comandos | bloco de comando | bloco de comando | Befehlsblock |
| Endercon | Крайкон | ЕндерКон | EnderCon | Endercon | Endercon | EnderCon |
| Far Lands | Чужедальние края | Далекі Краї | Tierras Lejanas | Terras Distantes | Terras Distantes | Ferne Lande |
| Eversource | Вечный источник | Вічне джерело | Fuente Eterna | Fonte Eterna | Fonte Eterna | Ewige Quelle |
| the Founder | Основательница | Засновниця | la Fundadora | a Fundadora | a Fundadora | die Gründerin |
| Sky City | Небесный город | Небесне місто | Ciudad del Cielo | Cidade do Céu | Cidade do Céu | Himmelsstadt |
| Ocelots | Оцелоты | Оцелоти | Ocelotes | Ocelotes | Ocelotes | Ozelots |
| crafting table | верстак | верстат | mesa de trabajo | bancada de trabalho | bancada | Werkbank |

Names: Jesse, Petra, Axel, Olivia, Lukas, Reuben, Gabriel, Ellegaard, Magnus, Soren, Ivor, Aiden, Milo, Gill.

- ru: Джесси, Петра, Аксель, Оливия, Лукас, Рубен, Габриэль, Эльгорд, Магнус, Сорен, Айвор, Айден, Майло.
- ua: Джессі, Петра, Аксель, Олівія, Лукас, Рубен, Габріель, Еллегард, Магнус, Сорен, Айвор, Айден, Майло. Vocatives like Рубене, Лукасе, Петро are right.
- de: the names stay as in English.
- Jesse is male; Petra, Olivia, Ellegaard and the Founder are female.

Style:

- es: neutral Latin American ("ustedes").
- pt_br: "você".
- de: "du" between friends, "Sie" only for strangers addressing Gabriel; Blaze Rods = Lohenruten, flint and steel = Feuerzeug, Build Club = Bauclub, Old Builders = die Alten Baumeister.
- pt_pt: "tu", "estar a + infinitivo", enclisis, PT vocabulary (fixe, pá, malta, equipa, miúdo, comboio, ecrã, ficheiro).
