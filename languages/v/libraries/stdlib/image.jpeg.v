// JPEG decoding, configuration inspection, and encoding with a quality setting from 1 to 100. Importing this module registers JPEG with `image.decode`. Alpha is discarded during encoding. See image for examples and limits.
module jpeg

  // decode reads a JPEG into an eight-bit, non-premultiplied NRGBA image.
  pub fn decode(reader io.Reader) !image.Image

  // decode_config reads the color model and dimensions without decompressing pixels.
  pub fn decode_config(reader io.Reader) !image.Config

  // encode writes img as a JPEG to writer; alpha is discarded.
  pub fn encode(mut writer io.Writer, img image.Image, options Options) !

  // encode_to_bytes encodes img as a JPEG; alpha is discarded.
  pub fn encode_to_bytes(img image.Image, options Options) ![]u8

  // Options selects JPEG encoding quality from 1 (smallest) to 100 (highest).
  pub struct Options {
  pub:

    // Defaults to `75` when omitted from the `Options` initializer.
    quality int
  }
