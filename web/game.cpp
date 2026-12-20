#include <emscripten.h>
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <string>

// Processing operations used by the sketch. The browser owns textures, fonts and audio.
using String = std::string;
using boolean = bool;
using PFont = int;
using Color = uint32_t;
enum { LEFT, CENTER, RIGHT, CORNER, CORNERS, P2D, RGB };

EM_JS(int, asset, (const char* name), { return Module.host.id(UTF8ToString(name)); });
EM_JS(int, imageWidth, (int id), { return Module.host.images[id].width; });
EM_JS(int, imageHeight, (int id), { return Module.host.images[id].height; });
EM_JS(void, sprite, (int id, int x, int y, int w, int h), {
    Module.host.sprite(id, x, y, w, h);
});
EM_JS(void, box, (int x, int y, int w, int h, Color fill, Color stroke, int weight), {
    Module.host.box(x, y, w, h, fill, stroke, weight);
});
EM_JS(void, label, (const char* value, int x, int y, int font, int pixels,
                    int horizontal, int vertical, Color color), {
    Module.host.label(UTF8ToString(value), x, y, font, pixels, horizontal, vertical, color);
});
EM_JS(int, sound, (int id, const char* action), {
    return Module.host.sound(id, UTF8ToString(action));
});

struct AudioPlayer {
    int id;
    void play() { sound(id, "play"); }
    void pause() { sound(id, "pause"); }
    void rewind() { sound(id, "rewind"); }
    void trigger() { sound(id, "trigger"); }
    bool isPlaying() { return sound(id, "playing"); }
};
using AudioSample = AudioPlayer;
struct Minim {
    AudioPlayer loadFile(const String& name) { return {asset(name.c_str())}; }
    AudioSample loadSample(const String& name, int = 0) { return loadFile(name); }
};

struct PImage {
    int id, width, height;
    void resize(int w, int h) {
        width = w ? w : width * h / height;
        height = h;
    }
};

struct Processing {
    int width, height, mouseX, mouseY, now, resumeAt;
    char key;
    bool mousePressed, keyPressed;
    int imageOrigin, rectOrigin, weight, font, pixels, horizontal, vertical;
    Color ink = 0xffffffff, outline = 0;

    void size(int w, int h, int) { width = w; height = h; }
    void smooth() {}  // Canvas smoothing and RGB are defaults.
    void colorMode(int) {}
    void tint(int, int) {}  // The sketch uses only opaque white.
    void textMode(int) {}
    int millis() { return now; }
    void delay(int duration) { resumeAt = now + duration; }
    float random(float low, float high) { return low + emscripten_random() * (high - low); }
    float call_dist(int x, int y, int a, int b) { return std::hypot(float(x-a), float(y-b)); }
    String str(int n) { return std::to_string(n); }
    String nf(int n, int count) {
        String s = str(n);
        return String(std::max(0, count - int(s.size())), '0') + s;
    }

    PImage loadImage(const String& name) {
        int id = asset(name.c_str());
        return {id, imageWidth(id), imageHeight(id)};
    }
    void imageMode(int mode) { imageOrigin = mode; }
    void image(PImage img, int x, int y, int w, int h) {
        if (imageOrigin == CENTER) { x -= w / 2; y -= h / 2; }
        sprite(img.id, x, y, w, h);
    }
    void image(PImage img, int x, int y) { image(img, x, y, img.width, img.height); }
    Color rgba(int r, int g, int b, int a) {
        return (Color(r) << 24) | (g << 16) | (b << 8) | std::clamp(a, 0, 255);
    }
    void fill(int gray, int a = 255) { ink = rgba(gray, gray, gray, a); }
    void fill(int r, int g, int b, int a = 255) { ink = rgba(r, g, b, a); }
    void stroke(int gray, int a = 255) { outline = rgba(gray, gray, gray, a); }
    void stroke(int r, int g, int b, int a = 255) { outline = rgba(r, g, b, a); }
    void noFill() { ink = 0; }
    void noStroke() { outline = 0; }
    void strokeWeight(int n) { weight = n; }
    void rectMode(int mode) { rectOrigin = mode; }
    void rect(int x, int y, int w, int h) {
        if (rectOrigin == CORNERS) { w -= x; h -= y; }
        if (rectOrigin == CENTER) { x -= w / 2; y -= h / 2; }
        box(x, y, w, h, ink, outline, weight);
    }
    void background(int gray) { box(0, 0, width, height, rgba(gray,gray,gray,255), 0, 0); }
    void clear() { background(0); }
    PFont loadFont(const String& name) { return asset(name.c_str()); }
    void textFont(PFont f) { font = f; pixels = 48; }
    void textSize(int n) { pixels = n; }
    void textAlign(int h, int v = LEFT) { horizontal = h; vertical = v; }
    void text(const String& s, int x, int y) {
        label(s.c_str(), x, y, font, pixels, horizontal, vertical, ink);
    }
    void text(int n, int x, int y) { text(str(n), x, y); }
};

struct Galaxy : Processing {
    #include "sketch.inc"
};
static Galaxy game;

extern "C" {
EMSCRIPTEN_KEEPALIVE void setupGame() { game.setup(); }
EMSCRIPTEN_KEEPALIVE void keyboard(int key, bool down) {
    game.key = key;
    if (down) game.call_keyPressed();
    else game.keyReleased();
}
EMSCRIPTEN_KEEPALIVE void unfocus() {
    std::fill_n(game.keys, 10, false);
    game.mousePressed = false;
    if (game.state == 5 && game.time <= 0) game.pause = true;
}
EMSCRIPTEN_KEEPALIVE int frame(int now, int x, int y, bool click, bool held, bool anyKey) {
    game.now = now;
    if (now >= game.resumeAt) {
        game.mouseX = x;
        game.mouseY = y;
        game.mousePressed = click;
        game.keyPressed = anyKey;
        if (held) game.call_mousePressed();
        else game.mouseReleased();
        game.draw();
    }
    return game.pause && game.state == 5 ? 7 : game.state;
}
}
