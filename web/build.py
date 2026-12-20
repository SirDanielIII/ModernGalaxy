"""Compile this sketch to WebAssembly and stage a self-contained static site."""

import json
import os
from pathlib import Path
import re
import shutil
import subprocess

WEB = Path(__file__).resolve().parent
ROOT = WEB.parent
BUILD = WEB / ".build"
DIST = WEB / "dist"


def web_tab(tab):
    source = tab.read_text(encoding="utf-8")
    if tab.name == "Pause.pde":
        # Keep the three navigation buttons and remove both the Quit label and hit area.
        controls, marker, _ = source.partition("//Quit Game")
        if not marker:
            raise ValueError("Check the pause menu layout before building")
        source = controls.replace("986, 760", "986, 660") + "\n  }\n}\n"
    if tab.name == "ModernGalaxy.pde":
        source = re.sub(r"int (stage\dAH);", r"int \1 = 0;", source)
        source = source.replace("boolean[] keys;", "boolean keys[10];")
        source = source.replace("keys=new boolean[10];", "")
        source = source.replace("minim = new Minim(this);", "")
        source = source.replace("if (keyPressed == true)", "if (keyPressed || mousePressed)")
        # A tap on the welcome screen should never click through to Play.
        source = source.replace("EnterGame.trigger();\n      state = 2;",
                                "EnterGame.trigger();\n      state = 2;\n      return;")
    if tab.name == "StartScreen.pde":
        source = source.replace("textFont(Retro);", "imageMode(CORNER);\n  image(MainMenu, 0, 0);\n  textFont(Retro);")
        source = source.replace('textSize(75)', 'textSize(48)')
        source = source.replace('text("Press Any Key To Continue", width/2, height/2);',
                                'image(RetroShip, 708, 420);\n  text("Click or press any key", 768, 650);')
        source = source.replace("Windows7.play();", "if (keyPressed || mousePressed) Windows7.play();")
    if tab.name == "GameOver.pde":
        source = source.replace('"Your Highscore:" + " " + Highscore', '"Your Highscore: " + str(Highscore)')
        source = source.replace('"You Lasted:" + " " + minutes', '"You Lasted: " + minutes')

    # Processing Java and C++ share the control flow. Adapt the syntax used by these tabs.
    source = re.sub(r"^import .*?;", "", source, flags=re.M)
    source = re.sub(r"(\w+)\s*\[\]\s*(\w+)\s*=\s*new\s+\1\s*\[(\d+)\];",
                    r"std::array<\1, \3> \2;", source)
    source = source.replace(".length", ".size()")
    # Processing permits a field and a method with the same name.
    source = re.sub(r"(?<!\.)\b(MainMenu|Settings|UI|pause|resetShotgun|keyPressed|mousePressed|dist)\(",
                    r"call_\1(", source)
    return f'#line 1 "{tab.name}"\n{source}\n'


def main():
    sdk = Path(os.environ.get("EMSDK", r"C:\Tools\emsdk"))
    compiler = sdk / "upstream/emscripten" / ("em++.exe" if os.name == "nt" else "em++")
    BUILD.mkdir(exist_ok=True)
    (DIST / "data").mkdir(parents=True, exist_ok=True)
    tabs = sorted(ROOT.glob("*.pde"), key=lambda f: (f.name != "ModernGalaxy.pde", f.name))
    sketch = "".join(map(web_tab, tabs))
    if '"Quit Game"' in sketch:
        raise ValueError("Unexpected Quit control")
    (BUILD / "sketch.inc").write_text(sketch, encoding="utf-8")
    subprocess.run([str(compiler), "game.cpp", "-I.build", "-std=c++17", "-O1", "-g2",
                    "--no-entry", "-sENVIRONMENT=web", "-sMODULARIZE", "-sEXPORT_ES6",
                    "-sFILESYSTEM=0", "-sALLOW_MEMORY_GROWTH", "-o", "dist/galaxy.mjs"],
                   cwd=WEB, check=True)

    # Originals stay as individual files, including the two Processing bitmap fonts.
    assets = []
    for file in sorted((ROOT / "data").iterdir()):
        if file.is_file() and file.suffix.lower() in {".png", ".vlw", ".mp3", ".wav"}:
            shutil.copy2(file, DIST / "data" / file.name)
            assets.append(file.name)
    (DIST / "assets.json").write_text(json.dumps(assets, indent=2), encoding="utf-8")
    for name in ["index.html", "browser.js", "graphics.js", "audio.js"]:
        shutil.copy2(WEB / name, DIST / name)
    print(f"Built {DIST} with {len(assets)} unmodified assets")


if __name__ == "__main__":
    main()
