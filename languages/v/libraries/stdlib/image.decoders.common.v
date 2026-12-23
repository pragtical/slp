// Use `import image.decoders.common` for common support. The module provides `new_bitreader_lsb`, `new_bitreader_msb`, `Animation` and `BitReader`.
module common

  // align_bytes skips to the next byte boundary (no-op if already aligned).
  pub fn (s BitReader) align_bytes()

  // read_bits reads up to 32 bits and returns them as a u32.
  // Bits are assembled in the order they are read.
  pub fn (s BitReader) read_bits(n int) !u32

  // remaining returns the number of whole bytes left (approximate).
  pub fn (s BitReader) remaining() int

  // new_bitreader_lsb creates an LSB-first reader.
  pub fn new_bitreader_lsb(data []u8) BitReader

  // new_bitreader_msb creates an MSB-first reader.
  pub fn new_bitreader_msb(data []u8) BitReader

  // Animation is a sequence of frames with a loop count.
  pub struct Animation {
  pub:
    // Frames of `Animation`. Iterate over `obj.frames` or inspect `obj.frames.len` before indexing.
    frames []Frame

    // 0 = forever, >= 1 finite
    loop_count int
  }

  // BitReader reads bits from a byte buffer in either LSB-first (GIF/WebP)
  // or MSB-first (JPEG) order. Format-specific byte stuffing (e.g. JPEG
  // FF00) is handled by the caller.
  pub struct BitReader {
  }

  // Frame is one coalesced animation frame.
  pub struct Frame {
  pub:
    // Delay for `Frame` in milliseconds.
    delay_ms int
    // Disposal of `Frame`. Frame is one coalesced animation frame.
    disposal int
    // Image of `Frame`. Frame is one coalesced animation frame.
    image Image
  }

  // Image is a decoded, top-down RGBA image (straight, non-premultiplied alpha).
  pub struct Image {
  pub:
    // Height of `Image`. Image is a decoded, top-down RGBA image (straight, non-premultiplied alpha).
    height int

    // len == width * height * 4
    rgba []u8
    // Width of `Image`. Image is a decoded, top-down RGBA image (straight, non-premultiplied alpha).
    width int
  }
