// `compress.deflate` is a pure V DEFLATE compression and decompression module.
module deflate

  // CompressFormat selects the output container around the RFC 1951 payload.
  pub enum CompressFormat

  // compress compresses data as zlib, gzip, or raw DEFLATE.
  pub fn compress(data []u8, format CompressParams) ![]u8

  // compress_gzip compresses data into a gzip stream (RFC 1952).
  pub fn compress_gzip(data []u8) ![]u8

  // compress_raw compresses data to a raw RFC 1951 DEFLATE stream.
  pub fn compress_raw(data []u8) ![]u8
  // Compress zlib using the `compress.deflate` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn compress_zlib(data []u8) ![]u8

  // decompress decompresses a zlib (RFC 1950), gzip (RFC 1952), or raw DEFLATE (RFC 1951) stream.
  // The format is auto-detected.
  pub fn decompress(data []u8) ![]u8

  // decompress_gzip decompresses all members of a gzip stream (RFC 1952).
  // It returns the concatenated decompressed bytes in a new array.
  pub fn decompress_gzip(data []u8) ![]u8

  // decompress_raw_with_consumed decompresses raw RFC 1951 DEFLATE data and tracks consumed bytes.
  pub fn decompress_raw_with_consumed(data []u8) !RawInflateResult

  // decompress_with_callback decompresses a zlib/gzip/raw stream (RFC 1950, RFC 1952) using a callback for chunked delivery.
  // The callback receives chunks of decompressed data and should return the chunk length to continue, or 0 to abort.
  // Returns the number of bytes delivered. If the callback aborts, unread data and trailers are not validated.
  pub fn decompress_with_callback(data []u8, cb ChunkCallback, userdata voidptr) !int

  // decompress_zlib decompresses a zlib stream (RFC 1950).
  // It returns the decompressed bytes in a new array.
  pub fn decompress_zlib(data []u8) ![]u8

  // max_safe_inflate_output_len returns the largest DEFLATE output limit that can be
  // enforced by the callback before the history array reaches an unsafe size.
  pub fn max_safe_inflate_output_len() int

  // validate_gzip_header validates a RFC 1952 gzip header and returns parsed fields.
  pub fn validate_gzip_header(data []u8) !GzipHeader

  // validate_zlib_header validates a RFC 1950 zlib header.
  pub fn validate_zlib_header(data []u8) !ZlibHeader
  // Options for compress in `compress.deflate`. Pass to `deflate.compress()`.
  pub struct CompressParams {
  pub:
    // Set format when constructing `CompressParams`. Defaults to `.zlib`. Used by `compress()`.
    format CompressFormat
  }
  // Represents gzip header in `compress.deflate`. Returned by `deflate.validate_gzip_header()`.
  pub struct GzipHeader {
  pub:
    // Comment of `GzipHeader`. Iterate over `obj.comment` or inspect `obj.comment.len` before indexing.
    comment []u8
    // Extra of `GzipHeader`. Iterate over `obj.extra` or inspect `obj.extra.len` before indexing.
    extra []u8
    // Filename supplied for this entry. When writing a received file, choose a trusted destination directory independently. Iterate over `obj.filename` or inspect `obj.filename.len` before indexing.
    filename []u8
    // Flags of `GzipHeader`. Returned by `deflate.validate_gzip_header()`.
    flags u8
    // Modification time of `GzipHeader`. Returned by `deflate.validate_gzip_header()`.
    modification_time u32
    // Operating system of `GzipHeader`. Returned by `deflate.validate_gzip_header()`.
    operating_system u8
    // Payload start of `GzipHeader`. Example initializer: `payload_start: 10`.
    payload_start int
  }
  // Represents raw inflate result in `compress.deflate`. Returned by `deflate.decompress_raw_with_consumed()`.
  pub struct RawInflateResult {
  pub:
    // Consumed of `RawInflateResult`. Returned by `deflate.decompress_raw_with_consumed()`.
    consumed int
    // Decoded of `RawInflateResult`. Iterate over `obj.decoded` or inspect `obj.decoded.len` before indexing.
    decoded []u8
  }
  // Represents zlib header in `compress.deflate`. Returned by `deflate.validate_zlib_header()`.
  pub struct ZlibHeader {
  pub:

    // Defaults to `2` when omitted from the `ZlibHeader` initializer.
    payload_start int
  }
  // Represents chunk callback in `compress.deflate`. Pass to `deflate.decompress_with_callback()`.
  pub type ChunkCallback
