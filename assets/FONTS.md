# Fonts

The game prints with three TrueType fonts, all in this folder. The engine
(`intraFont`, see [ENGINE.md](../docs/ENGINE.md)) loads them, and
`assets/misc/lang.lua` picks them by language: Latin languages (en, es, pt,
de) get the grid font for the menus and minecraft for the subtitles, Cyrillic
(ru, uk) get Unifont for everything. Sizes are on purpose: 8, 12 and 16 px
are the sizes where minecraft's 8 px design lands on whole pixels or on the
1.5 px grid the prints were measured for ([LANGUAGES.md](../docs/LANGUAGES.md)).

| File | Codes | Size | Used for | Terms |
|---|---|---|---|---|
| `mcgrid12.ttf` | 281 | 119 KB | The Latin menus and every UI line, 12 px | A build of ours from `minecraft.ttf`; the terms of that file apply |
| `minecraft.ttf` | 282 | 22 KB | Latin subtitles at 16 px, small hints and the title at 8 px | No licence declared; a fan Cyrillic edition of the Minecraft typeface (BOGDAN Software) |
| `unifont.ttf` | 532 | 52 KB | ru/uk: menus and subtitles at 16 px, small text at 12 px | GNU Unifont: SIL OFL-1.1 and GPL-2.0-or-later with the font embedding exception |

`sha256`: `mcgrid12.ttf` `7829087c…`, `minecraft.ttf` `5752b2d6…`,
`unifont.ttf` `4b20d9d0…`.

The licence texts are in `assets/licenses/`: `unifont.txt` is the only one a
build has to carry; `minecraft.ttf` states no licence of its own (see below).

## mcgrid12.ttf

minecraft.ttf at 12 px moved onto the pixels of the screen: the same
letterforms, every cell of the render a rectangle that covers a part of one
pixel, at the grey the old three prints of the soft text gave it. Built from
`assets/minecraft.ttf` by a generator that is not in this repository (it lives
with the maintainer's work files); the build, what it does and how to check it
are in [LANGUAGES.md](../docs/LANGUAGES.md). Loaded as
`intraFont.load("assets/mcgrid12.ttf", 12, true)`: the third argument keeps
FreeType's auto-hinter off, or it snaps the cells and the text goes flat grey.

It is a derivative of minecraft.ttf, so the same terms: nothing here can
relicense it. Our own work on it (the grid build) adds no separate licence.

## minecraft.ttf

The `name` table of the file says: family "Minecraft Rus", version 1.1,
"Copyright © 2004-2012, BOGDAN Software", made with FontCreator 6.0. It is a
fan Cyrillic edition of the Minecraft typeface: 193 Latin and 74 Cyrillic
codes. The port uses it for the Latin subtitles (at 16 px, twice the design,
so every edge is a whole 2 px and the text is crisp) and for the 8 px hints;
the Cyrillic languages do not use it, they take Unifont.

Changed in this tree: two cells were drawn for the German and the subtitles,
`ß` and a non-breaking space (the script of that is with the maintainer's work
files too). Everything else is the file as it came.

**Terms.** No licence is declared in the file or in its history, and the
letterforms are Mojang's. The MIT [`License`](../License) of this repository
covers the code and the project's own files, not this font. It is kept here
for a non-commercial fan project; anything else (a store, a paid build, a
different project reusing `assets/`) needs the font cleared with its author
and with Mojang, or replaced.

## unifont.ttf

GNU Unifont (unifont.org; Roman Czyborra, Paul Hardy and contributors), the
bitmap font of the GNU Project, converted to TrueType. The copy in this tree
is a subset: 223 Latin, 256 Cyrillic and 53 punctuation and mark codes, the
ones the Russian and Ukrainian text of the game prints. Its `name` table is
stripped, so the version is not in the file; take it from unifont.org if an
exact version ever matters.

**Terms.** The compiled fonts of GNU Unifont are released under the SIL Open
Font License 1.1 and under the GNU GPL version 2 or later with the font
embedding exception. A build that carries this file carries those terms with
it: the licence text is in `assets/licenses/unifont.txt` (the `LICENSE.txt`
of unifoundry.com, fetched 2026-11-22, as is), and the MIT
[`License`](../License) of the project does not replace it. Our subset adds no
terms of its own.

## Not a font of the game

`assets/regular.pgf` is a PSP `.pgf` font (41 KB) that has been in the tree
since an early commit. Nothing loads it: the engine can read `.pgf`
(`intraFont.load`), but every screen uses the three TrueType fonts above. It
can be deleted.

## Replacing a font

1. Put the new file in this folder and point `assets/misc/lang.lua`
   (`applyFonts`, `smallFont`) at it, at the same sizes.
2. A Latin UI font must cover the codes of every Latin bundle of
   `assets/langs/` (the five are en, es, pt_br, pt_pt, de) and, if it is to
   stand in for the grid font, it must be crisp at 12 px: the sizes of the
   menus are fixed, nothing is scaled.
3. A Cyrillic font must cover ru and uk; `IsCyrillic(code)` is the only switch
   between the two routes.
4. Check the screens in PPSSPP ([TESTING.md](../docs/TESTING.md)) — and on a
   real PSP for the memory: every loaded font takes about 250 KB of the 32 MB
   (rule R7 of [AGENTS.md](../AGENTS.md)).
