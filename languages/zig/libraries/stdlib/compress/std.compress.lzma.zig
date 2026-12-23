const std = @import("std");

/// Access `std.compress.lzma` after `const std = @import("std");`.
pub const lzma = struct {

  /// The `std.compress.lzma.RangeDecoder` struct in `std.compress.lzma`.
  pub const RangeDecoder = struct {

    /// Field of `std.compress.lzma.RangeDecoder` with type `u32`.
    range: u32,

    /// Field of `std.compress.lzma.RangeDecoder` with type `u32`.
    code: u32,

    /// Call `std.compress.lzma.RangeDecoder.init(reader: *Reader)`. The result type is `!RangeDecoder`.
    pub fn init(reader: *Reader) !RangeDecoder { unreachable; }

    /// Call `std.compress.lzma.RangeDecoder.initCounting(reader: *Reader, n_read: *u64)`. The result type is `!RangeDecoder`.
    pub fn initCounting(reader: *Reader, n_read: *u64) !RangeDecoder { unreachable; }

    /// Call `std.compress.lzma.RangeDecoder.isFinished(self: RangeDecoder)`. The result type is `bool`.
    pub fn isFinished(self: RangeDecoder) bool { unreachable; }

    /// Call `std.compress.lzma.RangeDecoder.get(self: *RangeDecoder, reader: *Reader, count: usize, n_read: *u64)`. The result type is `!u32`.
    pub fn get(self: *RangeDecoder, reader: *Reader, count: usize, n_read: *u64) !u32 { unreachable; }

    /// Call `std.compress.lzma.RangeDecoder.decodeBit(self: *RangeDecoder, reader: *Reader, prob: *u16, n_read: *u64)`. The result type is `!bool`.
    pub fn decodeBit(self: *RangeDecoder, reader: *Reader, prob: *u16, n_read: *u64) !bool { unreachable; }

    /// Call `std.compress.lzma.RangeDecoder.parseReverseBitTree(self: *RangeDecoder, reader: *Reader, num_bits: u5, probs: []u16, offset: usize, n_read: *u64)`. The result type is `!u32`.
    pub fn parseReverseBitTree(self: *RangeDecoder, reader: *Reader, num_bits: u5, probs: []u16, offset: usize, n_read: *u64) !u32 { unreachable; }
  };

  /// The `std.compress.lzma.Decode` struct in `std.compress.lzma`.
  pub const Decode = struct {

    /// Field of `std.compress.lzma.Decode` with type `Properties`.
    properties: Properties,

    /// Field of `std.compress.lzma.Decode` with type `Vec2d`.
    literal_probs: Vec2d,

    /// Field of `std.compress.lzma.Decode` with type `[4]BitTree(6)`.
    pos_slot_decoder: [4]BitTree(6),

    /// Field of `std.compress.lzma.Decode` with type `BitTree(4)`.
    align_decoder: BitTree(4),

    /// Field of `std.compress.lzma.Decode` with type `[115]u16`.
    pos_decoders: [115]u16,

    /// Field of `std.compress.lzma.Decode` with type `[192]u16`.
    is_match: [192]u16,

    /// Field of `std.compress.lzma.Decode` with type `[12]u16`.
    is_rep: [12]u16,

    /// Field of `std.compress.lzma.Decode` with type `[12]u16`.
    is_rep_g0: [12]u16,

    /// Field of `std.compress.lzma.Decode` with type `[12]u16`.
    is_rep_g1: [12]u16,

    /// Field of `std.compress.lzma.Decode` with type `[12]u16`.
    is_rep_g2: [12]u16,

    /// Field of `std.compress.lzma.Decode` with type `[192]u16`.
    is_rep_0long: [192]u16,

    /// Field of `std.compress.lzma.Decode` with type `usize`.
    state: usize,

    /// Field of `std.compress.lzma.Decode` with type `[4]usize`.
    rep: [4]usize,

    /// Field of `std.compress.lzma.Decode` with type `LenDecoder`.
    len_decoder: LenDecoder,

    /// Field of `std.compress.lzma.Decode` with type `LenDecoder`.
    rep_len_decoder: LenDecoder,

    /// Call `std.compress.lzma.Decode.init(gpa: Allocator, properties: Properties)`. The result type is `!Decode`.
    pub fn init(gpa: Allocator, properties: Properties) !Decode { unreachable; }

    /// Call `std.compress.lzma.Decode.deinit(self: *Decode, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(self: *Decode, gpa: Allocator) void { unreachable; }

    /// Call `std.compress.lzma.Decode.resetState(self: *Decode, gpa: Allocator, new_props: Properties)`. The result type is `!void`.
    pub fn resetState(self: *Decode, gpa: Allocator, new_props: Properties) !void { unreachable; }

    /// Call `std.compress.lzma.Decode.process(self: *Decode, reader: *Reader, allocating: *Writer.Allocating, buffer: anytype, decoder: *RangeDecoder, n_read: *u64)`. The result type is `!ProcessingStatus`.
    pub fn process(self: *Decode, reader: *Reader, allocating: *Writer.Allocating, buffer: anytype, decoder: *RangeDecoder, n_read: *u64) !ProcessingStatus { unreachable; }

    /// A circular buffer for LZ sequences
    pub const CircularBuffer = struct {

      /// Circular buffer
      buf: ArrayList(u8),

      /// Length of the buffer
      dict_size: usize,

      /// Buffer memory limit
      mem_limit: usize,

      /// Current position
      cursor: usize,

      /// Total number of bytes sent through the buffer
      len: usize,

      /// Call `std.compress.lzma.Decode.CircularBuffer.init(dict_size: usize, mem_limit: usize)`. The result type is `CircularBuffer`.
      pub fn init(dict_size: usize, mem_limit: usize) CircularBuffer { unreachable; }

      /// Call `std.compress.lzma.Decode.CircularBuffer.get(self: CircularBuffer, index: usize)`. The result type is `u8`.
      pub fn get(self: CircularBuffer, index: usize) u8 { unreachable; }

      /// Call `std.compress.lzma.Decode.CircularBuffer.set(self: *CircularBuffer, gpa: Allocator, index: usize, value: u8)`. The result type is `!void`.
      pub fn set(self: *CircularBuffer, gpa: Allocator, index: usize, value: u8) !void { unreachable; }

      /// Retrieve the last byte or return a default
      pub fn lastOr(self: CircularBuffer, lit: u8) u8 { unreachable; }

      /// Retrieve the n-th last byte
      pub fn lastN(self: CircularBuffer, dist: usize) !u8 { unreachable; }

      /// Append a literal
      pub fn appendLiteral(self: *CircularBuffer, gpa: Allocator, lit: u8, writer: *Writer) !void { unreachable; }

      /// Fetch an LZ sequence (length, distance) from inside the buffer
      pub fn appendLz(self: *CircularBuffer, gpa: Allocator, len: usize, dist: usize, writer: *Writer) !void { unreachable; }

      /// Call `std.compress.lzma.Decode.CircularBuffer.finish(self: *CircularBuffer, writer: *Writer)`. The result type is `!void`.
      pub fn finish(self: *CircularBuffer, writer: *Writer) !void { unreachable; }

      /// Call `std.compress.lzma.Decode.CircularBuffer.deinit(self: *CircularBuffer, gpa: Allocator)`. The result type is `void`.
      pub fn deinit(self: *CircularBuffer, gpa: Allocator) void { unreachable; }
    };

    /// Call `std.compress.lzma.Decode.BitTree(comptime num_bits: usize)`. The result type is `type`.
    pub fn BitTree(comptime num_bits: usize) type { unreachable; }

    /// The `std.compress.lzma.Decode.LenDecoder` struct in `std.compress.lzma.Decode`.
    pub const LenDecoder = struct {

      /// Field of `std.compress.lzma.Decode.LenDecoder` with type `u16`. Defaults to `0x400`.
      choice: u16,

      /// Field of `std.compress.lzma.Decode.LenDecoder` with type `u16`. Defaults to `0x400`.
      choice2: u16,

      /// Field of `std.compress.lzma.Decode.LenDecoder` with type `[16]BitTree(3)`. Defaults to `@splat(.{})`.
      low_coder: [16]BitTree(3),

      /// Field of `std.compress.lzma.Decode.LenDecoder` with type `[16]BitTree(3)`. Defaults to `@splat(.{})`.
      mid_coder: [16]BitTree(3),

      /// Field of `std.compress.lzma.Decode.LenDecoder` with type `BitTree(8)`. Defaults to `.{}`.
      high_coder: BitTree(8),

      /// Call `std.compress.lzma.Decode.LenDecoder.decode(self: *LenDecoder, reader: *Reader, decoder: *RangeDecoder, pos_state: usize, n_read: *u64)`. The result type is `!usize`.
      pub fn decode(self: *LenDecoder, reader: *Reader, decoder: *RangeDecoder, pos_state: usize, n_read: *u64) !usize { unreachable; }

      /// Call `std.compress.lzma.Decode.LenDecoder.reset(self: *LenDecoder)`. The result type is `void`.
      pub fn reset(self: *LenDecoder) void { unreachable; }
    };

    /// The `std.compress.lzma.Decode.Vec2d` struct in `std.compress.lzma.Decode`.
    pub const Vec2d = struct {

      /// Field of `std.compress.lzma.Decode.Vec2d` with type `[]u16`.
      data: []u16,

      /// Field of `std.compress.lzma.Decode.Vec2d` with type `usize`.
      cols: usize,

      /// Call `std.compress.lzma.Decode.Vec2d.init(gpa: Allocator, value: u16, w: usize, h: usize)`. The result type is `!Vec2d`.
      pub fn init(gpa: Allocator, value: u16, w: usize, h: usize) !Vec2d { unreachable; }

      /// Call `std.compress.lzma.Decode.Vec2d.deinit(v: *Vec2d, gpa: Allocator)`. The result type is `void`.
      pub fn deinit(v: *Vec2d, gpa: Allocator) void { unreachable; }

      /// Call `std.compress.lzma.Decode.Vec2d.fill(v: *Vec2d, value: u16)`. The result type is `void`.
      pub fn fill(v: *Vec2d, value: u16) void { unreachable; }
    };

    /// The `std.compress.lzma.Decode.Options` struct in `std.compress.lzma.Decode`.
    pub const Options = struct {

      /// Field of `std.compress.lzma.Decode.Options` with type `UnpackedSize`. Defaults to `.read_from_header`.
      unpacked_size: UnpackedSize,

      /// Field of `std.compress.lzma.Decode.Options` with type `?usize`. Defaults to `null`.
      mem_limit: ?usize,

      /// Field of `std.compress.lzma.Decode.Options` with type `bool`. Defaults to `false`.
      allow_incomplete: bool,
    };

    /// The `std.compress.lzma.Decode.UnpackedSize` union in `std.compress.lzma.Decode`.
    pub const UnpackedSize = union {

      /// Use `.read_from_header` when a `std.compress.lzma.Decode.UnpackedSize` value is expected.
      read_from_header,

      /// Use `.read_header_but_use_provided` when a `std.compress.lzma.Decode.UnpackedSize` value is expected.
      read_header_but_use_provided,

      /// Use `.use_provided` when a `std.compress.lzma.Decode.UnpackedSize` value is expected.
      use_provided,
    };

    /// The `std.compress.lzma.Decode.Properties` struct in `std.compress.lzma.Decode`.
    pub const Properties = struct {

      /// Field of `std.compress.lzma.Decode.Properties` with type `u4`.
      lc: u4,

      /// Field of `std.compress.lzma.Decode.Properties` with type `u3`.
      lp: u3,

      /// Field of `std.compress.lzma.Decode.Properties` with type `u3`.
      pb: u3,
    };

    /// The `std.compress.lzma.Decode.Params` struct in `std.compress.lzma.Decode`.
    pub const Params = struct {

      /// Field of `std.compress.lzma.Decode.Params` with type `Properties`.
      properties: Properties,

      /// Field of `std.compress.lzma.Decode.Params` with type `u32`.
      dict_size: u32,

      /// Field of `std.compress.lzma.Decode.Params` with type `?u64`.
      unpacked_size: ?u64,

      /// Call `std.compress.lzma.Decode.Params.readHeader(reader: *Reader, options: Options)`. The result type is `!Params`.
      pub fn readHeader(reader: *Reader, options: Options) !Params { unreachable; }
    };
  };

  /// The `std.compress.lzma.Decompress` struct in `std.compress.lzma`.
  pub const Decompress = struct {

    /// Field of `std.compress.lzma.Decompress` with type `Allocator`.
    gpa: Allocator,

    /// Field of `std.compress.lzma.Decompress` with type `*Reader`.
    input: *Reader,

    /// Field of `std.compress.lzma.Decompress` with type `Reader`.
    reader: Reader,

    /// Field of `std.compress.lzma.Decompress` with type `Decode.CircularBuffer`.
    buffer: Decode.CircularBuffer,

    /// Field of `std.compress.lzma.Decompress` with type `RangeDecoder`.
    range_decoder: RangeDecoder,

    /// Field of `std.compress.lzma.Decompress` with type `Decode`.
    decode: Decode,

    /// Field of `std.compress.lzma.Decompress` with type `?Error`.
    err: ?Error,

    /// Field of `std.compress.lzma.Decompress` with type `?u64`.
    unpacked_size: ?u64,

    /// Use `std.compress.lzma.Decompress.Error` from `std.compress.lzma.Decompress`. See `lzma.zig` for the target-specific definition.
    pub const Error = undefined;

    /// Takes ownership of `buffer` which may be resized with `gpa`.
    ///
    /// LZMA was explicitly designed to take advantage of large heap memory
    /// being available, with a dictionary size anywhere from 4K to 4G. Thus,
    /// this API dynamically allocates the dictionary as-needed.
    pub fn initParams(input: *Reader, gpa: Allocator, buffer: []u8, params: Decode.Params, mem_limit: usize) !Decompress { unreachable; }

    /// Takes ownership of `buffer` which may be resized with `gpa`.
    ///
    /// LZMA was explicitly designed to take advantage of large heap memory
    /// being available, with a dictionary size anywhere from 4K to 4G. Thus,
    /// this API dynamically allocates the dictionary as-needed.
    pub fn initOptions(input: *Reader, gpa: Allocator, buffer: []u8, options: Decode.Options, mem_limit: usize) !Decompress { unreachable; }

    /// Reclaim ownership of the buffer passed to `init`.
    pub fn takeBuffer(d: *Decompress) []u8 { unreachable; }

    /// Call `std.compress.lzma.Decompress.deinit(d: *Decompress)`. The result type is `void`.
    pub fn deinit(d: *Decompress) void { unreachable; }
  };
};
