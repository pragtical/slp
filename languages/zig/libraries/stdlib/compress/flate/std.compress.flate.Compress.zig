const std = @import("std");

/// Deflate is a lossless data compression file format that uses a combination
/// of LZ77 and Huffman coding.
pub const Compress = struct {

  /// Trades between speed and compression size.
  ///
  /// Default paramaters are [taken from zlib]
  /// (https://github.com/madler/zlib/blob/v1.3.1/deflate.c#L112)
  pub const Options = struct {

    /// Perform less lookups when a match of at least this length has been found.
    good: u16,

    /// Stop when a match of at least this length has been found.
    nice: u16,

    /// Don't attempt a lazy match find when a match of at least this length has been found.
    lazy: u16,

    /// Check this many previous locations with the same hash for longer matches.
    chain: u16,

    /// Use `std.compress.flate.Compress.Options.level_1` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  4, .nice =   8, .lazy =   0, .chain =    4 }`.
    pub const level_1: Options = .{ .good =  4, .nice =   8, .lazy =   0, .chain =    4 };

    /// Use `std.compress.flate.Compress.Options.level_2` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  4, .nice =  16, .lazy =   0, .chain =    8 }`.
    pub const level_2: Options = .{ .good =  4, .nice =  16, .lazy =   0, .chain =    8 };

    /// Use `std.compress.flate.Compress.Options.level_3` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  4, .nice =  32, .lazy =   0, .chain =   32 }`.
    pub const level_3: Options = .{ .good =  4, .nice =  32, .lazy =   0, .chain =   32 };

    /// Use `std.compress.flate.Compress.Options.level_4` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  4, .nice =  16, .lazy =   4, .chain =   16 }`.
    pub const level_4: Options = .{ .good =  4, .nice =  16, .lazy =   4, .chain =   16 };

    /// Use `std.compress.flate.Compress.Options.level_5` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  8, .nice =  32, .lazy =  16, .chain =   32 }`.
    pub const level_5: Options = .{ .good =  8, .nice =  32, .lazy =  16, .chain =   32 };

    /// Use `std.compress.flate.Compress.Options.level_6` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  8, .nice = 128, .lazy =  16, .chain =  128 }`.
    pub const level_6: Options = .{ .good =  8, .nice = 128, .lazy =  16, .chain =  128 };

    /// Use `std.compress.flate.Compress.Options.level_7` from `std.compress.flate.Compress.Options`. Defined as `.{ .good =  8, .nice = 128, .lazy =  32, .chain =  256 }`.
    pub const level_7: Options = .{ .good =  8, .nice = 128, .lazy =  32, .chain =  256 };

    /// Use `std.compress.flate.Compress.Options.level_8` from `std.compress.flate.Compress.Options`. Defined as `.{ .good = 32, .nice = 258, .lazy = 128, .chain = 1024 }`.
    pub const level_8: Options = .{ .good = 32, .nice = 258, .lazy = 128, .chain = 1024 };

    /// Use `std.compress.flate.Compress.Options.level_9` from `std.compress.flate.Compress.Options`. Defined as `.{ .good = 32, .nice = 258, .lazy = 258, .chain = 4096 }`.
    pub const level_9: Options = .{ .good = 32, .nice = 258, .lazy = 258, .chain = 4096 };

    /// Use `std.compress.flate.Compress.Options.fastest` from `std.compress.flate.Compress.Options`. Defined as `level_1`.
    pub const fastest = level_1;

    /// Use `std.compress.flate.Compress.Options.default` from `std.compress.flate.Compress.Options`. Defined as `level_6`.
    pub const default = level_6;

    /// Use `std.compress.flate.Compress.Options.best` from `std.compress.flate.Compress.Options`. Defined as `level_9`.
    pub const best = level_9;
  };

  /// It is asserted `buffer` is least `flate.max_window_len` bytes.
  /// It is asserted `output` has a capacity of at least 8 bytes.
  pub fn init(output: *Writer, buffer: []u8, container: flate.Container, opts: Options) Writer.Error!Compress { unreachable; }

  /// Call `std.compress.flate.Compress.finish(c: *Compress)`. The result type is `Writer.Error!void`.
  pub fn finish(c: *Compress) Writer.Error!void { unreachable; }

  /// Use `std.compress.flate.Compress.rebase_min_preserve` from `std.compress.flate.Compress`. Defined as `flate.history_len`.
  pub const rebase_min_preserve = flate.history_len;

  /// Use `std.compress.flate.Compress.rebase_reserved_capacity` from `std.compress.flate.Compress`. Defined as `(token.max_length + 1) + seq_bytes`.
  pub const rebase_reserved_capacity = (token.max_length + 1) + seq_bytes;

  /// Does not compress data
  pub const Raw = struct {

    /// After `finish` is called, all vtable calls with result in `error.WriteFailed`.
    writer: Writer,

    /// Field of `std.compress.flate.Compress.Raw` with type `*Writer`.
    output: *Writer,

    /// Field of `std.compress.flate.Compress.Raw` with type `flate.Container.Hasher`.
    hasher: flate.Container.Hasher,

    /// While there is no minimum buffer size, it is recommended
    /// to be at least `flate.max_window_len` for optimal output.
    pub fn init(output: *Writer, buffer: []u8, container: flate.Container) Writer.Error!Raw { unreachable; }

    /// Call `std.compress.flate.Compress.Raw.finish(r: *Raw)`. The result type is `Writer.Error!void`.
    pub fn finish(r: *Raw) Writer.Error!void { unreachable; }
  };

  /// Only performs huffman compression on data, does no matching.
  pub const Huffman = struct {

    /// After `finish` is called, all vtable calls with result in `error.WriteFailed`.
    writer: Writer,

    /// Field of `std.compress.flate.Compress.Huffman` with type `BitWriter`.
    bit_writer: BitWriter,

    /// Field of `std.compress.flate.Compress.Huffman` with type `flate.Container.Hasher`.
    hasher: flate.Container.Hasher,

    /// While there is no minimum buffer size, it is recommended
    /// to be at least `flate.max_window_len` to improve compression.
    ///
    /// It is asserted `output` has a capacity of at least 8 bytes.
    pub fn init(output: *Writer, buffer: []u8, container: flate.Container) Writer.Error!Huffman { unreachable; }

    /// Call `std.compress.flate.Compress.Huffman.finish(h: *Huffman)`. The result type is `Writer.Error!void`.
    pub fn finish(h: *Huffman) Writer.Error!void { unreachable; }
  };
};
