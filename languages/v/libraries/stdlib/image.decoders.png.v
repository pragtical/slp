// Use `import image.decoders.png` for PNG support. The module provides `decode`, `decode_animation` and `decode_color_corrected`.
module png

  // decode decodes a PNG (or the first frame of an APNG) into an 8-bit RGBA image.
  pub fn decode(data []u8) !common.Image

  // decode_animation decodes an APNG into a common.Animation of 8-bit frames.
  pub fn decode_animation(data []u8) !common.Animation

  // decode_color_corrected decodes with gAMA/cHRM color correction applied.
  pub fn decode_color_corrected(data []u8, target_gamma f64) !common.Image
