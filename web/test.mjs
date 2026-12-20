// Exercise the compiled game without a browser or an audio device.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import createGalaxy from './dist/galaxy.mjs';

const read = name => readFileSync(new URL(name, import.meta.url));
const files = JSON.parse(read('dist/assets.json'));
const images = files.map(file => {
  const data = read('dist/data/' + file);
  assert.ok(data.equals(read('../data/' + file)), file + ' changed during build');
  if (file.endsWith('.png')) return { width: data.readUInt32BE(16), height: data.readUInt32BE(20) };
});

const explosions = [], labels = [];
const sprites = [], boxes = [], sounds = [];
let prompt;
assert.doesNotMatch(read('dist/index.html').toString(), /Main%20Menu|Loading Modern Galaxy|Click or press/i);
const game = await createGalaxy({
  instantiateWasm(imports, ready) {
    const module = new WebAssembly.Module(read('dist/galaxy.wasm'));
    ready(new WebAssembly.Instance(module, imports), module);
  },
  host: {
    images,
    id(name) {
      assert.ok(files.includes(name), 'Missing ' + name);
      return files.indexOf(name);
    },
    sprite(id, x, y, w, h) {
      sprites.push(files[id]);
      if (files[id].startsWith('ShipExplosion')) {
        assert.equal(w, 1200);
        assert.equal(h, 1200);
        explosions.push(files[id]);
      }
    },
    label(value, x, y, font, size, horizontal, vertical, color) {
      labels.push(value);
      if (value === 'Press Any Key To Continue') {
        prompt = [x, y, files[font], size, horizontal, vertical, color >>> 0];
      }
    },
    box(x, y, w, h, fill) { boxes.push([x, y, w, h, fill]); },
    sound(id, action) { sounds.push([files[id], action]); return false; },
  },
});

// Align a red drop with the primary gun and keep the first wave above the screen.
const originalRandom = Math.random;
Math.random = () => 0.49;
let tick = 0;
function frame(x = 0, y = 0, click = false, anyKey = false) {
  labels.length = sprites.length = boxes.length = sounds.length = 0;
  return game._frame(Math.round(tick++ * 1000 / 60), x, y, click, click, anyKey);
}
try {
  game._setupGame();
  // StartScreen.pde draws only the centered text and a fading black overlay.
  for (let i = 1; i <= 64; i++) {
    assert.equal(frame(), 1);
    assert.deepEqual(sprites, []);
    assert.deepEqual(labels, ['Press Any Key To Continue']);
    assert.deepEqual(prompt, [768, 480, 'Arcadepix-48.vlw', 75, 1, 1, 0xffffffff]);
    assert.deepEqual(boxes, [[0, 0, 1536, 960, 255], [0, 0, 1536, 960, Math.max(0, 255 - 4 * i)]]);
    assert.deepEqual(sounds, [['Windows 7 Boot Sound.wav', 'play']]);
  }
  assert.equal(frame(768, 375, true), 1, 'Clicking the intro should only focus the canvas');
  assert.equal(frame(0, 0, false, true), 2);
  assert.ok(sprites.includes('Main Menu.png') && labels.includes('Play Game'));
  assert.equal(frame(768, 375, true), 5);
  for (let i = 0; i < 290; i++) frame();
  game._keyboard(32, 1);
  frame();
  game._keyboard(32, 0);
  for (let i = 0; i < 100; i++) frame();
  assert.deepEqual(explosions, Array.from({ length: 47 }, (_, i) => 'ShipExplosion' + (i + 2) + '.png'));
  game._keyboard(112, 1);
  assert.equal(frame(), 7);
  game._keyboard(112, 0);
  assert.ok(labels.includes('Return To Game') && !labels.includes('Quit Game'));
  assert.equal(frame(768, 700, true), 7, 'Former Quit area must be inactive');
  assert.equal(frame(768, 400, true), 5);
  console.log('Passed asset, intro, explosion and pause menu checks.');
} finally {
  Math.random = originalRandom;
}
