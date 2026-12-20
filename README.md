# Modern Galaxy

I made this *Space Invaders*-inspired shooter for the **Galaxy Game** assignment in my Grade 10 Introduction to Computer Science class (ICS2O1-01, 2019–2020). It's the second game in my *Modern* series.

We started with three templates for [shooting bullets](Bullets.pde), dropping balls from the top of the screen, and checking for collisions. I turned the balls into aliens, gave the ship a minigun, and made the shotgun fire lightsabers. The aliens still live in [Balls.pde](Balls.pde).

<p align="center">
  <img src="docs/title-screen.png" width="680" alt="Modern Galaxy title screen with Play Game, Controls and Settings over a blue and purple galaxy">
</p>

<p align="center">
  <a href="https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.02/ModernGalaxy-1.02.zip"><strong>Download the Processing project</strong></a> ·
  <a href="https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.02/ModernGalaxy-1.02-web.zip"><strong>Download the web game</strong></a> ·
  <a href="https://github.com/SirDanielIII/Modern_Galaxy/releases/tag/v1.02">What's new in v1.02</a>
</p>

## How to play

Click **Play Game** and wait for the three-second countdown. You start with three lives and 100 shots. Dodge the aliens and see how long you can survive.

[![Modern Galaxy's Controls screen showing keyboard and mouse controls, how to catch or shoot each power-up, and alien point values](data/How%20To%20Play.png)](data/How%20To%20Play.png)

<details>
<summary>Read the controls and power-up guide as text</summary>

Use the mouse for menus. A hit costs one life and gives you about two seconds of invulnerability.

Select **Mouse Controls** in **Settings** if you'd like the ship to follow the pointer. You still use the keyboard to reload and switch weapons.

| Action | Keyboard (default) | Mouse controls |
| --- | --- | --- |
| Move | W / A / S / D | Move the pointer |
| Fire | Space | Click |
| Reload the primary weapon | R | R |
| Equip the secondary weapon | Q | Q |
| Switch back to the primary weapon | E | E |
| Pause | P or the top-right pause button | P or the top-right pause button |

Tap fire for each shot with the primary weapon. Hold it down for the minigun. You can reload the primary weapon early, so use a gap between aliens to top it up. Click **Return To Game** to resume.

### Catch it or shoot it?

Every [power-up](Powerups.pde) comes down on a parachute. Flying into a drop earns 20 points and a defensive bonus. Shooting it triggers an explosion or gives you a secondary weapon.

| Drop | Fly into it | Shoot it |
| --- | --- | --- |
| Red bomb | Gain a life, even if you already have three | Destroy aliens within 500 pixels of the blast for 10 points each |
| Minigun | Become invulnerable for about five seconds | Get a 200-round automatic weapon |
| Shotgun | Halve alien speed for about four seconds | Get six lightsaber shots |

You can carry one secondary weapon at a time. If you already have a minigun and want to keep it, catch the shotgun for the slowdown.

</details>

### Stages, scoring and themes

Small, medium and large aliens are worth **10, 15 and 20 points** when shot. The first stage starts with 50 aliens in rotation. That number rises to 100 after one minute and 150 after two. They get faster every minute until you reach stage five at **4:00**. The game keeps going until you run out of lives.

Under **Settings → Music**, choose **Modern Galaxy**, **Epic Tetris**, **Starry Memes** or **YouTube Mode**. The music selection also changes your ship and projectiles. For an extra challenge, **Cracked Mode** doubles alien speed.

## Embed the game on a website

Extract the [v1.02 web ZIP](https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.02/ModernGalaxy-1.02-web.zip) into `/games/modern-galaxy/` on your site. If you cloned the repository, you can also copy the contents of [releases/1.02/web](releases/1.02/web/) there. Keep `index.html`, `data/` and the other files together. Serve the game over HTTP or HTTPS, with `.wasm` as `application/wasm` and `.js` and `.mjs` as JavaScript.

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

The browser scales the 1536 × 960 playfield to fit the iframe. Click inside the game to focus the keyboard and enable sound. During play, switching away pauses the game. The web pause menu has **Return To Game**, **Controls** and **Settings**. After Game Over, click **To Main Menu** to start another run.

### Build and preview

The [v1.02 Processing project](https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.02/ModernGalaxy-1.02.zip) includes the web build tools. Use Python 3.10 or newer and the Emscripten SDK. The builder looks for `EMSDK` and defaults to `C:\Tools\emsdk`. Run these commands from the `ModernGalaxy` folder.

```powershell
python web/build.py
python -m http.server 8737 --bind 127.0.0.1 --directory web
```

Open the [iframe preview](http://127.0.0.1:8737/preview.html) or the [standalone game](http://127.0.0.1:8737/dist/). The builder translates the Processing tabs into a temporary C++ file, compiles the game logic to WebAssembly and copies the original images, audio and fonts unchanged into `web/dist/`.

With Node.js installed, run `node web/test.mjs` in a second terminal to check the copied assets, all 47 explosion frames and the pause menu. See the [web build guide](web/README.md) for more detail.

## Run the Processing game (v1.02)

1. Extract [ModernGalaxy-1.02.zip](https://github.com/SirDanielIII/Modern_Galaxy/releases/download/v1.02/ModernGalaxy-1.02.zip) or clone the repository into a folder named `ModernGalaxy`. Keep all 16 `.pde` tabs and the `data/` folder together.
2. Open **Processing 3.5.4** in Java mode. Go to **Sketch → Import Library → Add Library…** and install **Minim** for music and sound effects.
3. Open [ModernGalaxy.pde](ModernGalaxy.pde), click **Run** and press any key to reach the main menu.

The desktop game uses Processing's P2D renderer at 1536 × 960. Its pause menu includes **Quit Game**, which returns you to the main menu.

## Original classroom version

The [v1.01 release](https://github.com/SirDanielIII/Modern_Galaxy/releases/tag/v1.01) preserves the original Processing project by Daniel Zhuo (Sir Daniel III). The [v1.01 branch](https://github.com/SirDanielIII/Modern_Galaxy/tree/v1.01) contains the source before the web port and explosion fix.

The `data/` folder includes third-party artwork, fonts, music and sound effects from the school project. No redistribution license is provided for those assets.
