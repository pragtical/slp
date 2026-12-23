// PNG decoding, configuration inspection, and lossless eight-bit RGBA encoding. Importing this module registers PNG with `image.decode`. See image for examples and limits.
module png

  // decode reads a PNG into an eight-bit, non-premultiplied NRGBA image.
  pub fn decode(reader io.Reader) !image.Image

  // decode_config reads the color model and dimensions without decompressing pixels.
  pub fn decode_config(reader io.Reader) !image.Config

  // encode writes img as a lossless, eight-bit RGBA PNG to writer.
  pub fn encode(mut writer io.Writer, img image.Image) !

  // encode_to_bytes encodes img as a lossless, eight-bit RGBA PNG.
  pub fn encode_to_bytes(img image.Image) ![]u8
