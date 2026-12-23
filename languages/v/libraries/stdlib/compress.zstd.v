// `compress.zstd` is a module that assists in the compression and decompression of binary data using `zstd` compression.
module zstd
  // Select one of the c parameter alternatives in `compress.zstd`. Pass to `zstd.CCtx.set()`.
  pub enum CParameter
  // Select one of the d parameter alternatives in `compress.zstd`. Pass to `zstd.DCtx.set()`.
  pub enum DParameter
  // Select one of the end directive alternatives in `compress.zstd`. Pass to `zstd.CCtx.compress_stream2()`.
  pub enum EndDirective
  // Select one of the reset directive alternatives in `compress.zstd`. Use the named variants when matching a value.
  pub enum ResetDirective

  // note : new strategies _might_ be added in the future. Only the order (from fast to strong) is guaranteed
  pub enum Strategy

  // compress_stream2 do stream compress on `input`, and store compressed data in `output`.
  // `mode` can be:
  // - `.zstd_e_continue` => continue stream compression.
  // - `.zstd_e_flush` => flush data
  // - `.zstd_e_end` => it is the last frame
  pub fn (s CCtx) compress_stream2(output &OutBuffer, input &InBuffer, mode EndDirective) !uint

  // free_cctx free a compression context.
  pub fn (s CCtx) free_cctx() uint

  // set_parameter set compression parameter `c_param` to value `val`
  pub fn (s CCtx) set(c_param CParameter, val int) !

  // decompress_stream do stream decompress on `input`, and store decompressed data in `output`.
  // return remaining bytes in `input` stream
  pub fn (s DCtx) decompress_stream(output &OutBuffer, input &InBuffer) !uint

  // free_cctx free a compression context
  pub fn (s DCtx) free_dctx() uint

  // set_parameter sets decompression parameter `d_param` to value `val`
  pub fn (s DCtx) set(d_param DParameter, val int) !

  // check_zstd checks the zstd error code, and return a error string.
  pub fn check_error(code uint) !

  // compresses an array of bytes using zstd and returns the compressed bytes in a new array.
  // Extra compression parameters can be set by `params`.
  // Example: b := 'abcdef'.repeat(1000).bytes(); cmpr := zstd.compress(b, compression_level: 10)!; assert cmpr.len < b.len; dc := zstd.decompress(cmpr)!; assert b == dc
  pub fn compress(data []u8, params CompressParams) ![]u8

  // decompresses an array of bytes using zstd and returns the decompressed bytes in a new array.
  // Extra decompression parameters can be set by `params`.
  // Example: b := 'abcdef'.repeat(1000).bytes(); cmpr := zstd.compress(b, compression_level: 10)!; assert cmpr.len < b.len; dc := zstd.decompress(cmpr)!; assert b == dc
  pub fn decompress(data []u8, params DecompressParams) ![]u8

  // default_c_level returns default compression level.
  pub fn default_c_level() int

  // get_error_name provides readable string from an error code.
  pub fn get_error_name(code uint) string

  // is_error tells if a `uint` function result is an error code.
  pub fn is_error(code uint) bool

  // load_array return an array which data is decompressed from a file `fname`.
  // extra decompression parameters can be set by `params`
  pub fn load_array(fname string, params DecompressParams) ![]T

  // max_c_level returns maximum compression level available.
  pub fn max_c_level() int

  // min_c_level returns minimum negative compression level allowed.
  pub fn min_c_level() int

  // new_cctx create a compression context.
  // extra compression parameters can be set by `params`
  pub fn new_cctx(params CompressParams) !&CCtx

  // new_dctx creates a decompression context.
  // extra decompression parameters can be set by `params`
  pub fn new_dctx(params DecompressParams) !&DCtx

  // store_array compress an `array`'s data, and store it to file `fname`.
  // Extra compression parameters can be set by `params`.
  // WARNING: Because struct padding, some data in struct may be marked unused.
  // So, when `store_array`, it will cause memory fsanitize fail with 'use-of-uninitialized-value'.
  // It can be safely ignored.
  // For example, following struct may cause memory fsanitize fail:
  // ```v ignore
  // struct MemoryTrace {
  // 	operation u8
  // 	address   u64
  // 	size      u8
  // }
  // ```
  // By changing it into following, you can pass the memory fsanitize check:
  // ```v ignore
  // struct MemoryTrace {
  // 	operation u64
  // 	address   u64
  // 	size      u64
  // }
  // ```
  pub fn store_array(fname string, array []T, params CompressParams) !

  // version_number returns runtime library version, the value is (MAJOR*100*100 + MINOR*100 + RELEASE).
  pub fn version_number() u32

  // version_string returns runtime library version, like "1.5.7".
  pub fn version_string() string
  // Represents bounds in `compress.zstd`. Inspect `error`, `lower_bound` and `upper_bound` on an instance.
  pub struct Bounds {
  pub:
    // Error stored as `uint` on `Bounds`.
    error uint
    // Lower bound of `Bounds`.
    lower_bound int
    // Upper bound of `Bounds`.
    upper_bound int
  }
  // Represents c context in `compress.zstd`. Returned by `zstd.new_cctx()`.
  pub struct CCtx {
  }
  // Options for compress in `compress.zstd`. Pass to `zstd.compress()` and `zstd.new_cctx()`.
  pub struct CompressParams {
  pub:

    // Defaults to `true` when omitted from the `CompressParams` initializer.
    checksum_flag bool

    // 1~22
    compression_level int

    // how many threads will be spawned to compress in parallel
    nb_threads int
    // Set strategy when constructing `CompressParams`. Defaults to `.default`. Used by `new_cctx()`.
    strategy Strategy
  }
  // Represents d context in `compress.zstd`. Returned by `zstd.new_dctx()`.
  pub struct DCtx {
  }
  // Options for decompress in `compress.zstd`. Pass to `zstd.decompress()` and `zstd.load_array()`.
  pub struct DecompressParams {
  pub:
    // Set window log maximum when constructing `DecompressParams`. Used by `new_dctx()`.
    window_log_max int
  }

  // streaming compression
  pub struct InBuffer {
  pub:
    // Position of `InBuffer`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
    pos uint
    // Size of `InBuffer`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
    size uint
    // Source of `InBuffer`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
    src voidptr
  }
  // Represents out buffer in `compress.zstd`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
  pub struct OutBuffer {
  pub:
    // Destination of `OutBuffer`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
    dst voidptr
    // Position of `OutBuffer`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
    pos uint
    // Size of `OutBuffer`. Pass to `zstd.CCtx.compress_stream2()` and `zstd.DCtx.decompress_stream()`.
    size uint
  }
