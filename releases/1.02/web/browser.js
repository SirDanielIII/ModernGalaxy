import createGalaxy from './galaxy.mjs';
import { graphics } from './graphics.js';
import { audio } from './audio.js';

const canvas = document.querySelector('#game');
const status = document.querySelector('#status');

async function start() {
  const files = await (await fetch('assets.json')).json();
  const mixer = audio(files);
  const host = await graphics(canvas, files);
  host.sound = mixer.sound;
  host.id = name => {
    const id = files.indexOf(name);
    if (id < 0) throw Error('Missing game asset: ' + name);
    return id;
  };
  const game = await createGalaxy({ host });
  game._setupGame();
  status.remove();

  const screens = ['', 'Press Any Key To Continue', 'Main menu', 'Controls', 'Settings', 'Playing', 'Game over', 'Paused'];
  const keys = new Set(), released = new Set();
  let x = 0, y = 0, held = false, click = false, anyKey = false;
  let screen = 0;

  // Preserve presses that begin and end between animation frames.
  canvas.addEventListener('keydown', event => {
    if (event.ctrlKey || event.metaKey || event.altKey || event.key === 'Tab') return;
    event.preventDefault();
    if (event.repeat) return;
    mixer.unlock();
    anyKey = true;
    if (screen === 1 || event.key.length !== 1) return;
    const code = event.key.toLowerCase().charCodeAt(0);
    released.delete(code);
    keys.add(code);
    game._keyboard(code, 1);
  });
  canvas.addEventListener('keyup', event => {
    const code = event.key.toLowerCase().charCodeAt(0);
    if (keys.has(code)) released.add(code);
  });

  function point(event) {
    const rect = canvas.getBoundingClientRect();
    x = Math.round((event.clientX - rect.left) * canvas.width / rect.width);
    y = Math.round((event.clientY - rect.top) * canvas.height / rect.height);
  }
  canvas.addEventListener('pointermove', point);
  canvas.addEventListener('pointerdown', event => {
    if (event.button !== 0) return;
    canvas.focus({ preventScroll: true });
    mixer.unlock();
    point(event);
    canvas.setPointerCapture(event.pointerId);
    held = click = true;
  });
  canvas.addEventListener('lostpointercapture', () => { held = false; });
  function unfocus() {
    click = held = anyKey = false;
    released.clear();
    keys.clear();
    game._unfocus();
  }
  canvas.addEventListener('blur', unfocus);
  window.addEventListener('blur', unfocus);
  document.addEventListener('visibilitychange', () => {
    if (document.hidden) { unfocus(); mixer.suspend(); }
    else if (screen > 1) mixer.unlock();
  });

  // Original movement and animation counters assume 60 updates per second.
  const step = 1000 / 60;
  let previous, elapsed = 0, pending = step;
  function animate(now) {
    pending += Math.min(3 * step, now - (previous ?? now));
    previous = now;
    while (pending >= step - 0.01) {
      const next = game._frame(Math.round(elapsed), x, y, click, held || click, anyKey);
      if (screen !== next) {
        screen = next;
        canvas.setAttribute('aria-label', 'Modern Galaxy — ' + screens[screen]);
        canvas.style.cursor = screen === 5 ? 'crosshair' : screen === 1 ? 'default' : 'pointer';
      }
      for (const code of released) {
        game._keyboard(code, 0);
        keys.delete(code);
      }
      released.clear();
      click = anyKey = false;
      pending -= step;
      elapsed += step;
    }
    requestAnimationFrame(animate);
  }
  // Embedding the game should not take keyboard focus away from the host page.
  if (window.self === window.top) canvas.focus({ preventScroll: true });
  requestAnimationFrame(animate);
}

start().catch(error => {
  console.error(error);
  status.textContent = 'Could not load Modern Galaxy. Check the game files and reload.';
});
