// Use `import image.decoders.tiff` for tiff support. The module provides `decode` and `decode_pages`.
module tiff

  // decode decodes the first page of a TIFF into an 8-bit RGBA image.
  pub fn decode(data []u8) !common.Image

  // decode_pages decodes every page of a TIFF into a common.Animation.
  pub fn decode_pages(data []u8) !common.Animation
