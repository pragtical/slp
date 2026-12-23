// Use `import image.decoders.gif` for GIF support. The module provides `decode`, `decode_animation`, `new_gif_player` and `GifPlayer`.
module gif

  // canvas_height returns the GIF canvas height (interface parity with the
  // viewer's AnimPlayer).
  pub fn (s GifPlayer) canvas_height() int

  // canvas_width returns the GIF canvas width (interface parity with the
  // viewer's AnimPlayer).
  pub fn (s GifPlayer) canvas_width() int

  // delay_ms returns the display duration of frame `i` in milliseconds.
  pub fn (s GifPlayer) delay_ms(i int) int

  // frame_count returns the number of frames in the GIF.
  pub fn (s GifPlayer) frame_count() int

  // free releases the player's persistent canvas and the decoder's scratch.
  // The viewer must call this when it drops a player to avoid leaking the
  // long-lived canvas and arena.
  pub fn (s GifPlayer) free()

  // loop_count returns the NETSCAPE loop count (0 = forever, >=1 finite).
  pub fn (s GifPlayer) loop_count() int

  // reset clears the canvas to transparent and rewinds so the next step()
  // renders frame 0. Used when a loop restarts.
  pub fn (s GifPlayer) reset()

  // step composites the next frame in sequence onto the persistent canvas
  // and returns the full-canvas RGBA. The returned slice is the live
  // canvas; the caller must copy it (e.g. upload to a texture) before the
  // next step(), which mutates it in place.
  pub fn (s GifPlayer) step() ![]u8

  // decode decodes the first GIF frame into a top-down RGBA image.
  pub fn decode(data []u8) !common.Image

  // decode_animation coalesces every GIF frame into a viewer-ready animation.
  pub fn decode_animation(data []u8) !common.Animation

  // new_gif_player parses the GIF header/block stream (fast) and prepares
  // an empty canvas. No frame pixels are decoded until step() is called.
  pub fn new_gif_player(data []u8) !&GifPlayer

  // GifPlayer decodes and composites GIF frames one at a time onto a
  // persistent canvas, instead of coalescing every frame up front. This
  // keeps GIF loading O(1) per navigation (parse + one frame) so a large
  // animated GIF never blocks the UI thread, and it avoids holding every
  // frame's RGBA in memory at once.
  //
  // Frames must be stepped in order (0, 1, 2, ...). When a loop restarts,
  // call reset() to clear the canvas before stepping frame 0 again. The
  // disposal bookkeeping mirrors coalesce() exactly.
  pub struct GifPlayer {
  pub:
    // Height of `GifPlayer`. Used by `canvas_height()` and `step()`.
    height int
    // Width of `GifPlayer`. Used by `canvas_width()` and `step()`.
    width int
  }
