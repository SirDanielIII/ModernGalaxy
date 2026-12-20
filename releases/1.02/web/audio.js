// Stream long tracks. Decode short Minim samples once so repeated shots can overlap.
export function audio(files) {
  const tracks = new Map(), buffers = new Map();
  // Start the boot sound on the intro when autoplay is allowed.
  const context = new AudioContext();
  let interacted = false;
  const url = id => 'data/' + encodeURIComponent(files[id]);

  function unlock() {
    interacted = true;
    if (context.state === 'suspended') context.resume();
  }

  function trigger(id) {
    if (!buffers.has(id)) {
      buffers.set(id, fetch(url(id)).then(r => r.arrayBuffer())
        .then(bytes => context.decodeAudioData(bytes))
        .catch(error => console.warn('Cannot decode', files[id], error)));
    }
    buffers.get(id).then(buffer => {
      if (!buffer) return;
      const source = context.createBufferSource();
      source.buffer = buffer;
      source.connect(context.destination);
      source.start();
    });
  }

  function sound(id, action) {
    if (!interacted && context.state !== 'running') return false;
    if (action === 'trigger') { trigger(id); return; }
    if (!tracks.has(id)) {
      if (action !== 'play') return false;
      const player = new Audio(url(id));
      context.createMediaElementSource(player).connect(context.destination);
      tracks.set(id, player);
    }
    const player = tracks.get(id);
    switch (action) {
      case 'playing': return !player.paused && !player.ended;
      case 'rewind': if (player.currentTime) player.currentTime = 0; break;
      case 'pause': if (!player.paused) player.pause(); break;
      case 'play':
        if (player.paused && !player.ended && !player.error) {
          player.play().catch(error => {
            if (error.name !== 'AbortError') console.warn('Cannot play', files[id], error);
          });
        }
        break;
    }
  }
  return { unlock, sound, suspend: () => context.suspend() };
}
