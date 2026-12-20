// Processing 3 VLW files contain big-endian glyph metrics followed by alpha masks.
function readFont(bytes) {
  const view = new DataView(bytes);
  const count = view.getInt32(0);
  const size = view.getInt32(8);
  const ascent = view.getInt32(16);
  const descent = view.getInt32(20);
  const glyphs = new Map();
  const cell = size * 2;
  const atlas = document.createElement('canvas');
  atlas.width = 16 * cell;
  atlas.height = Math.ceil(count / 16) * cell;
  const ctx = atlas.getContext('2d');
  let offset = 24 + count * 28;
  for (let i = 0; i < count; i++) {
    const metric = n => view.getInt32(24 + i * 28 + n * 4);
    const char = String.fromCodePoint(metric(0));
    const h = metric(1), w = metric(2);
    const x = i % 16 * cell, y = Math.floor(i / 16) * cell;
    glyphs.set(char, { x, y, w, h, advance: metric(3), top: metric(4), left: metric(5) });
    if (!w || !h) continue;
    const image = ctx.createImageData(w, h);
    image.data.fill(255);
    for (let p = 0; p < w * h; p++) image.data[4 * p + 3] = view.getUint8(offset++);
    ctx.putImageData(image, x, y);
  }
  const colors = new Map([[0xffffffff, atlas]]);
  function tinted(color) {
    if (colors.has(color)) return colors.get(color);
    const copy = atlas.cloneNode();
    const brush = copy.getContext('2d');
    brush.drawImage(atlas, 0, 0);
    brush.globalCompositeOperation = 'source-in';
    brush.fillStyle = css(color);
    brush.fillRect(0, 0, copy.width, copy.height);
    colors.set(color, copy);
    return copy;
  }
  return { glyphs, size, ascent, descent, tinted, space: glyphs.get('i').advance };
}

const css = color => '#' + (color >>> 0).toString(16).padStart(8, '0');

export async function graphics(canvas, files) {
  const ctx = canvas.getContext('2d', { alpha: false });
  const images = [], fonts = [];
  await Promise.all(files.map(async (name, i) => {
    const url = 'data/' + encodeURIComponent(name);
    if (name.endsWith('.png')) {
      const image = new Image();
      image.src = url;
      await image.decode();
      images[i] = image;
    }
    if (name.endsWith('.vlw')) {
      const response = await fetch(url);
      if (!response.ok) throw Error('Missing font ' + name);
      fonts[i] = readFont(await response.arrayBuffer());
    }
  }));

  return {
    images,
    sprite(id, x, y, w, h) {
      ctx.drawImage(images[id], x, y, w, h);
    },
    box(x, y, w, h, fill, stroke, weight) {
      if (fill) {
        ctx.fillStyle = css(fill);
        ctx.fillRect(x, y, w, h);
      }
      if (stroke && weight) {
        ctx.strokeStyle = css(stroke);
        ctx.lineWidth = weight;
        ctx.strokeRect(x, y, w, h);
      }
    },
    label(value, x, y, id, pixels, horizontal, vertical, color) {
      const f = fonts[id];
      const atlas = f.tinted(color >>> 0);
      const scale = pixels / f.size;
      if (horizontal) {
        let width = 0;
        for (const char of value) width += f.glyphs.get(char)?.advance ?? f.space;
        x -= width * scale * horizontal / 2;
      }
      if (vertical === 1) y += (f.ascent - f.descent) * scale / 2;
      for (const char of value) {
        const g = f.glyphs.get(char);
        if (!g) { x += f.space * scale; continue; }
        ctx.drawImage(atlas, g.x, g.y, g.w, g.h,
          x + g.left * scale, y - g.top * scale, g.w * scale, g.h * scale);
        x += g.advance * scale;
      }
    },
  };
}
