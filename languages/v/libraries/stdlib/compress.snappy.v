// Use `import compress.snappy` for snappy support. The module provides `compress`, `crc32c`, `decode_stream` and `decompress`.
module snappy

  // close marks the stream finished and validates its terminal state.
  // Returns an error if the stream was truncated or the identifier was never received.
  // The error is also stored internally so read() will surface it after draining output.
  pub fn (s StreamDecoder) close() !

  // read removes and returns decoded bytes.
  // When the output buffer is empty it surfaces any error recorded during write()/close().
  // Only then does it return io.Eof{} for a cleanly terminated stream.
  pub fn (s StreamDecoder) read(mut buf []u8) !int

  // write appends `buf` to the decoder's input buffer.
  // It processes as many complete chunks as possible and errors if the stream is malformed.
  pub fn (s StreamDecoder) write(buf []u8) !int

  // close flushes any remaining buffered bytes and returns the complete stream.
  // The encoder must not be used after this call.
  pub fn (s StreamEncoder) close()

  // peek returns the encoded bytes produced so far without flushing.
  pub fn (s StreamEncoder) peek() []u8
  // Fill the supplied buffer from the input. Use the returned count to limit the bytes consumed.
  pub fn (s StreamEncoder) read(mut buf []u8) !int

  // write appends `buf` to the encoder, flushing complete 64 KiB chunks.
  pub fn (s StreamEncoder) write(buf []u8) !int

  // compress compresses `input` and returns the compressed bytes.
  pub fn compress(input []u8) []u8

  // crc32c returns the CRC-32C checksum of `data`.
  pub fn crc32c(data []u8) u32

  // decode_stream decodes a Snappy framing stream.
  // It returns the concatenated uncompressed data, or an error if the stream is malformed.
  pub fn decode_stream(input []u8) ![]u8

  // decompress decompresses a Snappy-compressed slice.
  // It returns the original bytes, or an error if the data is malformed.
  pub fn decompress(input []u8) ![]u8

  // encode_stream wraps `input` in the Snappy framing format.
  // It returns the complete byte stream. Input is split into <=64 KiB blocks automatically.
  pub fn encode_stream(input []u8) []u8

  // StreamDecoder holds state for incremental framing-format decoding.
  // Call write() with successive chunks of compressed input, and call read() to read the decoded bytes.
  // The writer must call close() when it finishes writing the bytes.
  pub struct StreamDecoder {
  }

  // StreamEncoder holds state for incremental framing-format encoding.
  // Call write() one or more times, then close() to flush the final chunk.
  // Take the encoded bytes using read().
  pub struct StreamEncoder {
  }
