# Modern Galaxy web build

## Build and preview

Run these commands from the repository root with Python 3.10 or newer. The builder uses the Emscripten SDK at `C:\Tools\emsdk` by default. Set `EMSDK` to use another installation.

```sh
python web/build.py
python -m http.server 8737 --bind 127.0.0.1 --directory web
```

Open the [iframe preview](http://127.0.0.1:8737/preview.html) or [standalone game](http://127.0.0.1:8737/dist/). Click inside the iframe to focus it, then press any key to continue. Browsers may delay the startup sound until the first interaction. The game pauses when the canvas loses focus during play.

After building, run `node web/test.mjs` from the repository root to compare the deployed assets with the originals and check the intro, rocket explosion, pause menu, resume action and power-up shots after ammo runs out.

## Deploy

Copy the contents of `web/dist/` to a static web directory. Keep the filenames, spaces, capitalization and `data/` subfolder intact. Use the [iframe snippet](../README.md#embed-the-game-on-a-website) with the path you chose. The canvas scales from 1536 × 960 to fit its container.

Serve over HTTP or HTTPS with `.wasm` as `application/wasm`, `.mjs` and `.js` as JavaScript, and `.json` as JSON. Make sure the host serves assets directly and does not rewrite them to a landing page. No archive, compression step, CDN, Java installation or Processing plugin is required to play. Images, fonts and audio are copied unchanged. Audio loads on demand.

## How it works

`build.py` adapts the syntax of this project's Processing tabs into a temporary C++ include under `.build/`. The web game uses the original `StartScreen.pde` and omits the Quit control in the pause menu. Rebuild after editing the desktop tabs. New Processing APIs or changes to the menu code may require matching changes to the builder and `game.cpp`.

Emscripten compiles the sketch and its Processing compatibility code to `galaxy.wasm`. The browser supplies Canvas drawing, the two original VLW bitmap fonts, input and browser audio in place of desktop Minim. The game updates at 60 steps per second.
