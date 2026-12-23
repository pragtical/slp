// Use `import image.decoders.decoder` for decoder support. The module provides `decode`, `decode_animation`, `decode_file` and `sniff`.
module decoder

  // decode sniffs the buffer and dispatches to the matching decoder.
  pub fn decode(data []u8) !common.Image

  // decode_animation sniffs the buffer and dispatches to a format decoder
  // that can produce a multi-frame animation. The viewer uses this for
  // animated GIFs; other formats fall back to the static decode() path.
  pub fn decode_animation(data []u8) !common.Animation

  // decode_file reads a file from disk and decodes it.
  pub fn decode_file(path string) !common.Image

  // sniff returns a short format tag based on the file's magic bytes, or an
  // empty string when the format is not recognised.
  //
  // The checks are ordered so that the most specific signatures are tested
  // first (e.g. RIFF....WEBP needs bytes 0..3 AND 8..11).
  pub fn sniff(data []u8) string
