// Use `import image.decoders.bmp` for bmp support. The module provides `decode`.
module bmp

  // decode decodes BMP bytes into a common.Image.
  pub fn decode(data []u8) !common.Image
