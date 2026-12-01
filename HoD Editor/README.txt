HoD Level Editor and Mod Loader 0.6.0-SUPERALPHA
===================================

Install: put "HoD Tools.exe" and the "HoD Editor Files" folder in the game's folder, next to
harmonyrecomp.exe. Nothing else to install: no Python and no browser needed. The tools download only what you
ask for, after asking: SoundFonts for MIDI music, and for building cloned enemies in the Enemy Maker ("Set up clone
building…", Wrexxial's HarmonyRecomp) the build tools of the game's release from Wrexxial's GitHub (about 170 MB)
and, without Visual Studio, Microsoft's C++ components (300-500 MB, after you accept Microsoft's license).

  HoD Tools.exe            the Mod Loader, the level editor and the Enemy Maker, each in a tab of one window:
                             Mod Loader     install chapters made with the editor (.hodchapter files) and turn game
                                            mods (.hodmod files) on and off, then start the game with "Start the
                                            game": it puts the game mods in and checks your chapters loaded. Game
                                            mods work only when the game is started from there.
                             Level Editor   make and play your own chapters
                             Enemy Maker    make enemies of your own, usable in any level
                           It opens on the Mod Loader ("HoD Tools.exe editor" opens on the editor,
                           "HoD Tools.exe enemies" on the Enemy Maker). Closing the window stops the tools (not
                           the game). Keep it open while you play with game mods: the
                           Mod Loader puts them in at each stage start.

The tools find the game's files by themselves. The first start of the editor builds its library from
your game files (a few minutes). Start the game once before that, so its setup has imported your files.
Play and Install need at least one official DLC installed (any of them); without it you can still build and save
levels. Made for Wrexxial's HarmonyRecomp v0.6.0 (start it once first: it installs your DLC packages from its dlc
folder on that first start); Play's automatic start is confirmed on its v0.5.1 and v0.6.0. If Play
ever stops in the menus, start your chapter from the game's menu. Wrexxial's v0.3.2 and later delete, each time the game
starts, every DLC package missing from the dlc_packages.txt next to harmonyrecomp.exe: the editor and the Mod Loader
add their levels to that file. Start the game from the Mod Loader (Start the game): it puts the list right just before
the game starts and checks that your chapters loaded. If the game was started some other way after an update, reinstall
the levels from the loader's list. This covers the game the tools are set to: another Wrexxial v0.3.2+ install that
uses the same Documents\harmonyrecomp folder, started on its own, deletes them too.

On Linux (Steam Deck, or any Steam with Proton): add "HoD Tools.exe" to Steam as a non-Steam game and set it to
run with Proton (the same version as the game). Proton has no WebView2, so the tools open in your browser there
(keep the HoD Tools window open while you use them). If no browser opens, open them yourself:
http://localhost:8765/ for the editor, http://localhost:8765/enemies for the Enemy Maker and
http://localhost:8780/ for the Mod Loader. The tools work with the game's Windows build (under Proton
too); Wrexxial's native Linux build (v0.6.0 and later) is not supported by them.

Your levels are kept in "HoD Editor Files\projects". The guide is "HoD Level Editor Guide.pdf".

Updating: close HoD Tools, then unzip the new version over the old one, into the same place (let it replace the
files). Never delete or replace the "HoD Editor Files" folder: it holds your levels, tilesets and prefabs, the
editor's unsaved drafts, the Mod Loader's list, its copies of game files that game mods change, and your save backups.

Game mods change game files only while they are on: the Mod Loader keeps the game's own copy (in "HoD Editor Files",
one set per game) and puts it back when you turn them off. Turn such mods off before moving the game to another folder. A mod that changes a game file is made from your own copy of it (the tools carry none).

Playing online together takes the same chapters at the same numbers and the same game mods. The Mod Loader's top bar
shows your set code: players with the same code have the same setup. "Export list..." saves your setup as a .hodlist
file (with the files in it, if you like); the others use "Import list..." (or drop the file on the window) to set up
the same: every chapter and game mod is found by its SHA-256 hash, so it is exactly the same file.

The HoD proxy: Play's fast start, and levels with cloned enemies (made in the Enemy Maker) or custom enemies made
from base-game ones, need "dxgi.dll" (the HoD proxy) and a "hodmods" folder next to harmonyrecomp.exe; the tools put
them there and keep them up to date. An empty file "fastplay.off" in "hodmods" turns the fast start off. After
updating the game, open the Mod Loader or the editor once before playing such levels (until then a stage with
cloned enemies stops the game).

To remove the tools completely: uninstall your chapters in the Mod Loader and close the game. Then, next to
harmonyrecomp.exe: if there is a "dxgi.chain.dll" (another mod's dxgi.dll, such as ReShade, kept by the proxy),
delete "dxgi.dll" and rename "dxgi.chain.dll" to "dxgi.dll"; otherwise delete "dxgi.dll" only if you didn't put one
there yourself (ReShade and the like use that name too). Then delete the "hodmods" folder.

Optional: ffmpeg.exe in "HoD Editor Files" lets the editor import mp3/ogg/flac music (WAV and MIDI work
without it); VLC (videolan.org) renders MIDI with SoundFonts.

GNU GPL version 3 or later (LICENSE.txt), the docs CC BY-SA 4.0 (LICENSE-docs.txt); levels, music packs and mods you make with it are yours (NOTICE.txt). An unofficial fan tool, not affiliated with Konami; it contains no game files and works
with your own copy of the game. NOTICE.txt lists the third-party parts (Python, NumPy, Pillow, pefile, Nuitka, Lua, wasm3, WAMR and LLVM) and their licenses.
CHANGELOG.txt lists what changed in each version.
