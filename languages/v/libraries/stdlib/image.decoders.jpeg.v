// Use `import image.decoders.jpeg` for JPEG support. The module provides `decode`.
module jpeg
  // Decode using the `image.decoders.jpeg` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn decode(data []u8) !common.Image
