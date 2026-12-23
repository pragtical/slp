// Use `import image.decoders.webp` for webp support. The module provides `decode`, `decode_animation`, `decode_with` and `new_webp_player`.
module webp
  // Frame count using the `image.decoders.webp` API. Use `WebPAnimation.frame_count` with the web p animation state.
  pub fn (s WebPAnimation) frame_count() int

  // frame_index_at maps an elapsed time to the frame to display. loop_count 0
  // wraps forever; a finite loop clamps to the last frame at the end.
  pub fn (s WebPAnimation) frame_index_at(elapsed_ms int) int
  // Test whether the receiver is animated for `WebPAnimation`.
  pub fn (s WebPAnimation) is_animated() bool
  // Total duration milliseconds using the `image.decoders.webp` API. Use `WebPAnimation.total_duration_ms` with the web p animation state.
  pub fn (s WebPAnimation) total_duration_ms() int

  // canvas_height returns the animation canvas height.
  pub fn (s WebpPlayer) canvas_height() int

  // canvas_width returns the animation canvas width.
  pub fn (s WebpPlayer) canvas_width() int

  // delay_ms returns the display duration of frame `i` in milliseconds.
  pub fn (s WebpPlayer) delay_ms(i int) int

  // frame_count returns the number of frames in the animation.
  pub fn (s WebpPlayer) frame_count() int

  // free releases every frame buffer and the frames array, mirroring
  // gif.GifPlayer.free (the player struct itself is freed by the caller).
  pub fn (s WebpPlayer) free()

  // loop_count returns the ANIM loop count (0 = forever, >=1 finite).
  pub fn (s WebpPlayer) loop_count() int

  // reset rewinds the cursor so the next step() renders frame 0. The
  // frames are pre-composited, so there is no canvas to clear.
  pub fn (s WebpPlayer) reset()

  // step returns the fully composited RGBA of the next frame in sequence.
  // The buffer is owned by the player and stays valid until free(); the
  // caller must copy it (e.g. upload to a texture) if it needs to outlive
  // the player.
  pub fn (s WebpPlayer) step() ![]u8

  // decode decodes a WEBP file into a common.Image (RGBA).
  pub fn decode(data []u8) !common.Image

  // decode_animation decodes an animated WEBP into fully composited frames.
  // The caller owns each frame's rgba buffer and the frames array and must free
  // them; the decoder's arena is released before returning.
  pub fn decode_animation(data []u8) !WebPAnimation

  // decode_with decodes a WEBP file and applies the output geometry in opts
  // (crop first, then scale) before producing the RGBA image.
  pub fn decode_with(data []u8, opts Options) !common.Image

  // new_webp_player decodes and composites every frame up front and rewinds
  // the cursor before frame 0.
  pub fn new_webp_player(data []u8) !&WebpPlayer

  // Options controls the output geometry applied after decoding.
  pub struct Options {
  pub:
    // Controls crop for `Options`. Example initializer: `crop: true`.
    crop bool
    // Set crop h when constructing `Options`. Example initializer: `crop_h: 99`.
    crop_h int
    // Set crop w when constructing `Options`. Example initializer: `crop_w: 99`.
    crop_w int
    // Set crop x when constructing `Options`. Example initializer: `crop_x: 1`.
    crop_x int
    // Set crop y when constructing `Options`. Pass to `webp.decode_with()`.
    crop_y int

    // 0 = preserve aspect ratio
    scale_h int

    // 0 = preserve aspect ratio
    scale_w int
  }

  // WebPAnimation is a decoded, composited animation ready for a viewer to
  // play: full-canvas frames plus loop, timing, and background helpers that
  // mirror the GIF animation API.
  pub struct WebPAnimation {
  pub:
    // Bg a of `WebPAnimation`. Returned by `webp.decode_animation()`.
    bg_a int
    // Bg b of `WebPAnimation`. Returned by `webp.decode_animation()`.
    bg_b int
    // Bg g of `WebPAnimation`. Returned by `webp.decode_animation()`.
    bg_g int
    // Bg r of `WebPAnimation`. Returned by `webp.decode_animation()`.
    bg_r int
    // Frames of `WebPAnimation`. Used by `frame_count()` and `total_duration_ms()`.
    frames []WebPFrame
    // Height of `WebPAnimation`. Returned by `webp.decode_animation()`.
    height int
    // Loop count of `WebPAnimation`. Used by `frame_index_at()`.
    loop_count int
    // Width of `WebPAnimation`. Returned by `webp.decode_animation()`.
    width int
  }

  // WebPFrame is one fully composited animation frame. The rgba buffer is the
  // complete canvas after drawing this frame; the caller owns it and must free
  // it (same rule as common.Image.rgba).
  pub struct WebPFrame {
  pub:
    // Flag indicating blend for `WebPFrame`.
    blend bool
    // Flag indicating dispose bg for `WebPFrame`.
    dispose_bg bool
    // Duration for `WebPFrame` in milliseconds.
    duration_ms int
    // Frame height of `WebPFrame`. WebPFrame is one fully composited animation frame. The rgba buffer is the complete canvas after drawing this frame; the caller owns it and must free it (same rule as common.Image.rgba).
    frame_height int
    // Frame width of `WebPFrame`. WebPFrame is one fully composited animation frame. The rgba buffer is the complete canvas after drawing this frame; the caller owns it and must free it (same rule as common.Image.rgba).
    frame_width int
    // Height of `WebPFrame`. WebPFrame is one fully composited animation frame. The rgba buffer is the complete canvas after drawing this frame; the caller owns it and must free it (same rule as common.Image.rgba).
    height int
    // RGBA of `WebPFrame`. Iterate over `obj.rgba` or inspect `obj.rgba.len` before indexing.
    rgba []u8
    // Width of `WebPFrame`. WebPFrame is one fully composited animation frame. The rgba buffer is the complete canvas after drawing this frame; the caller owns it and must free it (same rule as common.Image.rgba).
    width int
    // X of `WebPFrame`. WebPFrame is one fully composited animation frame. The rgba buffer is the complete canvas after drawing this frame; the caller owns it and must free it (same rule as common.Image.rgba).
    x int
    // Y of `WebPFrame`. WebPFrame is one fully composited animation frame. The rgba buffer is the complete canvas after drawing this frame; the caller owns it and must free it (same rule as common.Image.rgba).
    y int
  }

  // WebpPlayer steps through a fully composited animated WEBP one frame at
  // a time, mirroring the viewer-facing API of gif.GifPlayer. Unlike the
  // GIF player (which composites incrementally), WEBP frames are already
  // composited by decode_animation, so the player only owns the frame
  // buffers and a cursor.
  pub struct WebpPlayer {
  }
