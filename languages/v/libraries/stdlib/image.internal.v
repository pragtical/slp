// Shared implementation helpers for `image.png` and `image.jpeg`, using the bundled stb library. Applications should use the codec modules directly.
module internal

  // decode reads an eight-bit PNG or JPEG into an independent NRGBA pixel buffer.
  pub fn decode(reader io.Reader, magic string) !image.Image

  // decode_config reads a PNG or JPEG header without decompressing its pixels.
  pub fn decode_config(reader io.Reader, magic string) !image.Config

  // encode converts an image to PNG, or JPEG with the given quality when jpeg is true.
  pub fn encode(img image.Image, jpeg bool, quality int) ![]u8

  // encode_png converts an image to PNG.
  pub fn encode_png(img image.Image) ![]u8

  // write_encoded writes every encoded byte, including when the writer accepts partial writes.
  pub fn write_encoded(mut writer io.Writer, bytes []u8) !
