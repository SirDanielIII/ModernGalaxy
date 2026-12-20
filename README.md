# Modern Galaxy

**v1.02** · A Processing arcade shooter by Daniel Zhuo (Sir Daniel III)

Start with three lives and a 100-shot magazine. Dodge descending aliens, shoot the larger ones for more points, and decide whether to catch each power-up or shoot it. Catching a bomb gives you an extra life. Shooting it clears nearby aliens.

## Run the game

1. Extract `ModernGalaxy-1.02.zip` or clone the repository. The sketch folder must be named `ModernGalaxy` to match [ModernGalaxy.pde](ModernGalaxy.pde). Keep all the `.pde` files and the `data/` folder together.
2. Open the sketch in [Processing](https://processing.org/) in **Java mode**. The original project targets Processing 3.5.4 and uses the P2D renderer at 1536 × 960.
3. In **Sketch → Import Library → Add Library**, search for **Minim** and install it for music and sound effects.
4. Click **Run**, press any key at the welcome screen, then click **Play Game**. The countdown lasts three seconds.

## Embed on a website

Extract `ModernGalaxy-1.02-web.zip` into `/games/modern-galaxy/` on your static host and paste this into your page. The archive has `index.html` at its root. To build from source, run `python web/build.py` with Emscripten installed and deploy the contents of `web/dist/`.

```html
<iframe title="Modern Galaxy" src="/games/modern-galaxy/"
  loading="lazy" allow="autoplay; fullscreen" allowfullscreen
  style="display:block;width:100%;aspect-ratio:8/5;border:0"></iframe>
```

Click inside the game to focus it and enable sound. The web version keeps **Return To Game**, **Controls**, and **Settings** in the pause menu. The desktop version also has **Quit Game**.

See the [web build guide](web/README.md) for the local preview and hosting requirements.

## Controls

| Action | Keyboard | Mouse mode |
| --- | --- | --- |
| Move | W A S D | Move the pointer |
| Fire | Space | Click |
| Reload the primary weapon | R | R |
| Select the secondary weapon | Q | Q |
| Switch back to the primary weapon | E | E |
| Pause | P | Click the top-right square |

The primary weapon fires once per press. Hold fire for the minigun. To resume after pausing, click **Return To Game**.

## Power-ups

| Drop | Fly into it | Shoot it |
| --- | --- | --- |
| Bomb | Gain one life | Destroy aliens within 500 pixels |
| Minigun | Become temporarily invulnerable | Unlock a 200-round minigun |
| Shotgun | Slow down the aliens | Unlock six lightsaber shots |

Press **Q** to use an unlocked weapon. You can carry one secondary weapon at a time.

## Stages and settings

The game advances one stage per minute until stage five. The first stage starts with 50 aliens, the second raises the count to 100, and the third brings it to 150. Aliens get faster at every stage. **Cracked Mode** doubles their speed.

In **Settings**, switch between keyboard and mouse controls or choose a theme under **Music**. **Modern Galaxy**, **Epic Tetris**, **Starry Memes**, and **YouTube Mode** each pair a soundtrack with a ship and projectile design.

## From the classroom

Modern Galaxy was the second game in Daniel's *Modern* series. It began as the **Galaxy Game** assignment in Grade 10 Introduction to Computer Science (ICS2O1-01, 2019–2020).

The class worked through three templates covering bullets, falling balls, and collision detection. You can still see that structure in [Bullets.pde](Bullets.pde) and [Balls.pde](Balls.pde), where the falling balls became aliens. The finished game adds scrolling backgrounds, animated explosions, timed stages, and the two ways to use each drop in [Powerups.pde](Powerups.pde).

The `data/` folder preserves the original game's images, fonts, music, and sound effects, including third-party material. No redistribution license is provided for those assets.
