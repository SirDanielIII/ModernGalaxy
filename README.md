# Modern Galaxy

A *Space Invaders*-inspired shooter for the **Galaxy Game** assignment in my Grade 10 Introduction to Computer Science class (ICS2O1-01, 2019–2020).

![Modern Galaxy title screen with Play Game, Controls and Settings](docs/title-screen.png)

![How to play Modern Galaxy, including controls, power-ups and scoring](data/How%20To%20Play.png)

## Embed the game on a website

Extract the [v1.03 web ZIP](https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.03/ModernGalaxy-1.03-web.zip) into `/games/modern-galaxy/` on your site. If you cloned the repository, you can also copy the contents of [releases/1.03/web](releases/1.03/web/) there. Keep `index.html`, `data/` and the other files together. Serve the game over HTTP or HTTPS, with `.wasm` as `application/wasm` and `.js` and `.mjs` as JavaScript.

```html
<iframe
  title="Modern Galaxy"
  src="/games/modern-galaxy/"
  loading="lazy"
  allow="autoplay; fullscreen"
  allowfullscreen
  style="display:block;width:100%;aspect-ratio:8/5;border:0">
</iframe>
```

The browser scales the 1536 × 960 playfield to fit the iframe. Click inside the game to focus it, then press any key to reach the main menu. Browsers may delay the startup sound until the first interaction. During play, switching away pauses the game. The web pause menu has **Return To Game**, **Controls** and **Settings**. After Game Over, click **To Main Menu** to start another run.

### Build and preview

Use the [web build tools on main](https://github.com/SirDanielIII/Modern_Galaxy/tree/main/web) to build the game with the original Processing intro. Use Python 3.10 or newer and the Emscripten SDK. The builder looks for `EMSDK` and defaults to `C:\Tools\emsdk`. Run these commands from the repository root.

```powershell
python web/build.py
python -m http.server 8737 --bind 127.0.0.1 --directory web
```

Open the [iframe preview](http://127.0.0.1:8737/preview.html) or the [standalone game](http://127.0.0.1:8737/dist/). The builder translates the Processing tabs into a temporary C++ file, compiles the game logic to WebAssembly and copies the original images, audio and fonts unchanged into `web/dist/`.

With Node.js installed, run `node web/test.mjs` in a second terminal to check the copied assets, all 47 explosion frames, the pause menu and shots still in flight when a weapon runs out. See the [web build guide](web/README.md) for more detail.

## Run the Processing game (v1.03)

1. Extract [ModernGalaxy-1.03.zip](https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.03/ModernGalaxy-1.03.zip) or clone the repository into a folder named `ModernGalaxy`. Keep all 16 `.pde` tabs and the `data/` folder together.
2. Open **Processing 3.5.4** in Java mode. Go to **Sketch → Import Library → Add Library…** and install **Minim** for music and sound effects.
3. Open [ModernGalaxy.pde](ModernGalaxy.pde), click **Run** and press any key to reach the main menu.
