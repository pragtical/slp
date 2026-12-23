const std = @import("std");

/// Access `std.compress.zstd.Decompress` after `const std = @import("std");`.
pub const Decompress = struct {

  /// The `std.compress.zstd.Decompress.Options` struct in `std.compress.zstd.Decompress`.
  pub const Options = struct {

    /// Verifying checksums is not implemented yet and will cause a panic if
    /// you set this to true.
    verify_checksum: bool,

    /// The output buffer is asserted to have capacity for `window_len` plus
    /// `zstd.block_size_max`.
    ///
    /// If `window_len` is too small, then some streams will fail to decompress
    /// with `error.OutputBufferUndersize`.
    window_len: u32,
  };

  /// Use `std.compress.zstd.Decompress.Error` from `std.compress.zstd.Decompress`. See `Decompress.zig` for the target-specific definition.
  pub const Error = undefined;

  /// When connecting `reader` to a `Writer`, `buffer` should be empty, and
  /// `Writer.buffer` capacity has requirements based on `Options.window_len`.
  ///
  /// Otherwise, `buffer` has those requirements.
  pub fn init(input: *Reader, buffer: []u8, options: Options) Decompress { unreachable; }

  /// The `std.compress.zstd.Decompress.Frame` struct in `std.compress.zstd.Decompress`.
  pub const Frame = struct {

    /// Field of `std.compress.zstd.Decompress.Frame` with type `?std.hash.XxHash64`.
    hasher_opt: ?std.hash.XxHash64,

    /// Field of `std.compress.zstd.Decompress.Frame` with type `usize`.
    window_size: usize,

    /// Field of `std.compress.zstd.Decompress.Frame` with type `bool`.
    has_checksum: bool,

    /// Field of `std.compress.zstd.Decompress.Frame` with type `usize`.
    block_size_max: usize,

    /// Field of `std.compress.zstd.Decompress.Frame` with type `?usize`.
    content_size: ?usize,

    /// The `std.compress.zstd.Decompress.Frame.Magic` enum in `std.compress.zstd.Decompress.Frame`.
    pub const Magic = enum {

      /// Use `.zstandard` when a `std.compress.zstd.Decompress.Frame.Magic` value is expected.
      zstandard,

      /// Call `std.compress.zstd.Decompress.Frame.Magic.kind(m: Magic)`. The result type is `?Kind`.
      pub fn kind(m: Magic) ?Kind { unreachable; }

      /// Call `std.compress.zstd.Decompress.Frame.Magic.isSkippable(m: Magic)`. The result type is `bool`.
      pub fn isSkippable(m: Magic) bool { unreachable; }
    };

    /// Use `std.compress.zstd.Decompress.Frame.Kind` from `std.compress.zstd.Decompress.Frame`. Defined as `enum { zstandard, skippable }`.
    pub const Kind = enum { zstandard, skippable };

    /// The `std.compress.zstd.Decompress.Frame.Zstandard` struct in `std.compress.zstd.Decompress.Frame`.
    pub const Zstandard = struct {

      /// Use `std.compress.zstd.Decompress.Frame.Zstandard.magic` from `std.compress.zstd.Decompress.Frame.Zstandard`. Defined as `.zstandard`.
      pub const magic: Magic = .zstandard;

      /// Field of `std.compress.zstd.Decompress.Frame.Zstandard` with type `Header`.
      header: Header,

      /// Field of `std.compress.zstd.Decompress.Frame.Zstandard` with type `[]Block`.
      data_blocks: []Block,

      /// Field of `std.compress.zstd.Decompress.Frame.Zstandard` with type `?u32`.
      checksum: ?u32,

      /// The `std.compress.zstd.Decompress.Frame.Zstandard.Header` struct in `std.compress.zstd.Decompress.Frame.Zstandard`.
      pub const Header = struct {

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header` with type `Descriptor`.
        descriptor: Descriptor,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header` with type `?u8`.
        window_descriptor: ?u8,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header` with type `?u32`.
        dictionary_id: ?u32,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header` with type `?u64`.
        content_size: ?u64,

        /// The `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` struct in `std.compress.zstd.Decompress.Frame.Zstandard.Header`.
        pub const Descriptor = struct {

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` with type `u2`.
          dictionary_id_flag: u2,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` with type `bool`.
          content_checksum_flag: bool,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` with type `bool`.
          reserved: bool,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` with type `bool`.
          unused: bool,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` with type `bool`.
          single_segment_flag: bool,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Header.Descriptor` with type `u2`.
          content_size_flag: u2,
        };

        /// Use `std.compress.zstd.Decompress.Frame.Zstandard.Header.DecodeError` from `std.compress.zstd.Decompress.Frame.Zstandard.Header`. Defined as `Reader.Error || error{ReservedBitSet}`.
        pub const DecodeError = Reader.Error || error{ReservedBitSet};

        /// Call `std.compress.zstd.Decompress.Frame.Zstandard.Header.decode(in: *Reader)`. The result type is `DecodeError!Header`.
        pub fn decode(in: *Reader) DecodeError!Header { unreachable; }

        /// Returns the window size required to decompress a frame, or `null` if it
        /// cannot be determined (which indicates a malformed frame header).
        pub fn windowSize(header: Header) ?u64 { unreachable; }
      };

      /// The `std.compress.zstd.Decompress.Frame.Zstandard.Block` struct in `std.compress.zstd.Decompress.Frame.Zstandard`.
      pub const Block = struct {

        /// The `std.compress.zstd.Decompress.Frame.Zstandard.Block.Header` struct in `std.compress.zstd.Decompress.Frame.Zstandard.Block`.
        pub const Header = struct {

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Block.Header` with type `bool`.
          last: bool,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Block.Header` with type `Type`.
          type: Type,

          /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Block.Header` with type `u21`.
          size: u21,
        };

        /// The `std.compress.zstd.Decompress.Frame.Zstandard.Block.Type` enum in `std.compress.zstd.Decompress.Frame.Zstandard.Block`.
        pub const Type = enum {

          /// Use `.raw` when a `std.compress.zstd.Decompress.Frame.Zstandard.Block.Type` value is expected.
          raw,

          /// Use `.rle` when a `std.compress.zstd.Decompress.Frame.Zstandard.Block.Type` value is expected.
          rle,

          /// Use `.compressed` when a `std.compress.zstd.Decompress.Frame.Zstandard.Block.Type` value is expected.
          compressed,

          /// Use `.reserved` when a `std.compress.zstd.Decompress.Frame.Zstandard.Block.Type` value is expected.
          reserved,
        };
      };

      /// The `std.compress.zstd.Decompress.Frame.Zstandard.Decode` struct in `std.compress.zstd.Decompress.Frame.Zstandard`.
      pub const Decode = struct {

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `[3]u32`.
        repeat_offsets: [3]u32,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `StateData(8)`.
        offset: StateData(8),

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `StateData(9)`.
        match: StateData(9),

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `StateData(9)`.
        literal: StateData(9),

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `[zstd.table_size_max.literal]Table.Fse`.
        literal_fse_buffer: [zstd.table_size_max.literal]Table.Fse,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `[zstd.table_size_max.match]Table.Fse`.
        match_fse_buffer: [zstd.table_size_max.match]Table.Fse,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `[zstd.table_size_max.offset]Table.Fse`.
        offset_fse_buffer: [zstd.table_size_max.offset]Table.Fse,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `bool`.
        fse_tables_undefined: bool,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `ReverseBitReader`.
        literal_stream_reader: ReverseBitReader,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `usize`.
        literal_stream_index: usize,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `LiteralsSection.Streams`.
        literal_streams: LiteralsSection.Streams,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `LiteralsSection.Header`.
        literal_header: LiteralsSection.Header,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `?LiteralsSection.HuffmanTree`.
        huffman_tree: ?LiteralsSection.HuffmanTree,

        /// Field of `std.compress.zstd.Decompress.Frame.Zstandard.Decode` with type `usize`.
        literal_written_count: usize,

        /// Use `std.compress.zstd.Decompress.Frame.Zstandard.Decode.PrepareError` from `std.compress.zstd.Decompress.Frame.Zstandard.Decode`. See `Decompress.zig` for the target-specific definition.
        pub const PrepareError = undefined;

        /// Prepare the decoder to decode a compressed block. Loads the
        /// literals stream and Huffman tree from `literals` and reads the
        /// FSE tables from `in`.
        pub fn prepare(self: *Decode, in: *Reader, remaining: *Limit, literals: LiteralsSection, sequences_header: SequencesSection.Header) PrepareError!void { unreachable; }

        /// Read initial FSE states for sequence decoding.
        pub fn readInitialFseState(self: *Decode, bit_reader: *ReverseBitReader) error{EndOfStream}!void { unreachable; }
      };
    };

    /// The `std.compress.zstd.Decompress.Frame.Skippable` struct in `std.compress.zstd.Decompress.Frame`.
    pub const Skippable = struct {

      /// Use `std.compress.zstd.Decompress.Frame.Skippable.magic_min` from `std.compress.zstd.Decompress.Frame.Skippable`. Defined as `@fromBackingInt(@intCast(0x184D2A50))`.
      pub const magic_min: Magic = @fromBackingInt(@intCast(0x184D2A50));

      /// Use `std.compress.zstd.Decompress.Frame.Skippable.magic_max` from `std.compress.zstd.Decompress.Frame.Skippable`. Defined as `@fromBackingInt(@intCast(0x184D2A5F))`.
      pub const magic_max: Magic = @fromBackingInt(@intCast(0x184D2A5F));

      /// The `std.compress.zstd.Decompress.Frame.Skippable.Header` struct in `std.compress.zstd.Decompress.Frame.Skippable`.
      pub const Header = struct {

        /// Field of `std.compress.zstd.Decompress.Frame.Skippable.Header` with type `u32`.
        magic_number: u32,

        /// Field of `std.compress.zstd.Decompress.Frame.Skippable.Header` with type `u32`.
        frame_size: u32,
      };
    };

    /// Validates `frame_header` and returns the associated `Frame`.
    pub fn init(frame_header: Frame.Zstandard.Header, window_size_max: usize, verify_checksum: bool) InitError!Frame { unreachable; }
  };

  /// The `std.compress.zstd.Decompress.LiteralsSection` struct in `std.compress.zstd.Decompress`.
  pub const LiteralsSection = struct {

    /// Field of `std.compress.zstd.Decompress.LiteralsSection` with type `Header`.
    header: Header,

    /// Field of `std.compress.zstd.Decompress.LiteralsSection` with type `?HuffmanTree`.
    huffman_tree: ?HuffmanTree,

    /// Field of `std.compress.zstd.Decompress.LiteralsSection` with type `Streams`.
    streams: Streams,

    /// The `std.compress.zstd.Decompress.LiteralsSection.Streams` union in `std.compress.zstd.Decompress.LiteralsSection`.
    pub const Streams = union {

      /// Use `.one` when a `std.compress.zstd.Decompress.LiteralsSection.Streams` value is expected.
      one,

      /// Use `.four` when a `std.compress.zstd.Decompress.LiteralsSection.Streams` value is expected.
      four,
    };

    /// The `std.compress.zstd.Decompress.LiteralsSection.Header` struct in `std.compress.zstd.Decompress.LiteralsSection`.
    pub const Header = struct {

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.Header` with type `BlockType`.
      block_type: BlockType,

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.Header` with type `u2`.
      size_format: u2,

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.Header` with type `u20`.
      regenerated_size: u20,

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.Header` with type `?u18`.
      compressed_size: ?u18,

      /// Decode a literals section header.
      pub fn decode(in: *Reader, remaining: *Limit) !Header { unreachable; }
    };

    /// The `std.compress.zstd.Decompress.LiteralsSection.BlockType` enum in `std.compress.zstd.Decompress.LiteralsSection`.
    pub const BlockType = enum {

      /// Use `.raw` when a `std.compress.zstd.Decompress.LiteralsSection.BlockType` value is expected.
      raw,

      /// Use `.rle` when a `std.compress.zstd.Decompress.LiteralsSection.BlockType` value is expected.
      rle,

      /// Use `.compressed` when a `std.compress.zstd.Decompress.LiteralsSection.BlockType` value is expected.
      compressed,

      /// Use `.treeless` when a `std.compress.zstd.Decompress.LiteralsSection.BlockType` value is expected.
      treeless,
    };

    /// The `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree` struct in `std.compress.zstd.Decompress.LiteralsSection`.
    pub const HuffmanTree = struct {

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree` with type `u4`.
      max_bit_count: u4,

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree` with type `u8`.
      symbol_count_minus_one: u8,

      /// Field of `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree` with type `[256]PrefixedSymbol`.
      nodes: [256]PrefixedSymbol,

      /// The `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.PrefixedSymbol` struct in `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree`.
      pub const PrefixedSymbol = struct {

        /// Field of `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.PrefixedSymbol` with type `u8`.
        symbol: u8,

        /// Field of `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.PrefixedSymbol` with type `u16`.
        prefix: u16,

        /// Field of `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.PrefixedSymbol` with type `u4`.
        weight: u4,
      };

      /// The `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.Result` union in `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree`.
      pub const Result = union {

        /// Use `.symbol` when a `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.Result` value is expected.
        symbol,

        /// Use `.index` when a `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.Result` value is expected.
        index,
      };

      /// Call `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.query(self: HuffmanTree, index: usize, prefix: u16)`. The result type is `error{HuffmanTreeIncomplete}!Result`.
      pub fn query(self: HuffmanTree, index: usize, prefix: u16) error{HuffmanTreeIncomplete}!Result { unreachable; }

      /// Call `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.weightToBitCount(weight: u4, max_bit_count: u4)`. The result type is `u4`.
      pub fn weightToBitCount(weight: u4, max_bit_count: u4) u4 { unreachable; }

      /// Use `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.DecodeError` from `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree`. See `Decompress.zig` for the target-specific definition.
      pub const DecodeError = undefined;

      /// Call `std.compress.zstd.Decompress.LiteralsSection.HuffmanTree.decode(in: *Reader, remaining: *Limit)`. The result type is `HuffmanTree.DecodeError!HuffmanTree`.
      pub fn decode(in: *Reader, remaining: *Limit) HuffmanTree.DecodeError!HuffmanTree { unreachable; }
    };

    /// Use `std.compress.zstd.Decompress.LiteralsSection.StreamCount` from `std.compress.zstd.Decompress.LiteralsSection`. Defined as `enum { one, four }`.
    pub const StreamCount = enum { one, four };

    /// Call `std.compress.zstd.Decompress.LiteralsSection.streamCount(size_format: u2, block_type: BlockType)`. The result type is `StreamCount`.
    pub fn streamCount(size_format: u2, block_type: BlockType) StreamCount { unreachable; }

    /// Use `std.compress.zstd.Decompress.LiteralsSection.DecodeError` from `std.compress.zstd.Decompress.LiteralsSection`. See `Decompress.zig` for the target-specific definition.
    pub const DecodeError = undefined;

    /// Call `std.compress.zstd.Decompress.LiteralsSection.decode(in: *Reader, remaining: *Limit, buffer: []u8)`. The result type is `DecodeError!LiteralsSection`.
    pub fn decode(in: *Reader, remaining: *Limit, buffer: []u8) DecodeError!LiteralsSection { unreachable; }
  };

  /// The `std.compress.zstd.Decompress.SequencesSection` struct in `std.compress.zstd.Decompress`.
  pub const SequencesSection = struct {

    /// Field of `std.compress.zstd.Decompress.SequencesSection` with type `Header`.
    header: Header,

    /// Field of `std.compress.zstd.Decompress.SequencesSection` with type `Table`.
    literals_length_table: Table,

    /// Field of `std.compress.zstd.Decompress.SequencesSection` with type `Table`.
    offset_table: Table,

    /// Field of `std.compress.zstd.Decompress.SequencesSection` with type `Table`.
    match_length_table: Table,

    /// The `std.compress.zstd.Decompress.SequencesSection.Header` struct in `std.compress.zstd.Decompress.SequencesSection`.
    pub const Header = struct {

      /// Field of `std.compress.zstd.Decompress.SequencesSection.Header` with type `u24`.
      sequence_count: u24,

      /// Field of `std.compress.zstd.Decompress.SequencesSection.Header` with type `Mode`.
      match_lengths: Mode,

      /// Field of `std.compress.zstd.Decompress.SequencesSection.Header` with type `Mode`.
      offsets: Mode,

      /// Field of `std.compress.zstd.Decompress.SequencesSection.Header` with type `Mode`.
      literal_lengths: Mode,

      /// The `std.compress.zstd.Decompress.SequencesSection.Header.Mode` enum in `std.compress.zstd.Decompress.SequencesSection.Header`.
      pub const Mode = enum {

        /// Use `.predefined` when a `std.compress.zstd.Decompress.SequencesSection.Header.Mode` value is expected.
        predefined,

        /// Use `.rle` when a `std.compress.zstd.Decompress.SequencesSection.Header.Mode` value is expected.
        rle,

        /// Use `.fse` when a `std.compress.zstd.Decompress.SequencesSection.Header.Mode` value is expected.
        fse,

        /// Use `.repeat` when a `std.compress.zstd.Decompress.SequencesSection.Header.Mode` value is expected.
        repeat,
      };

      /// Use `std.compress.zstd.Decompress.SequencesSection.Header.DecodeError` from `std.compress.zstd.Decompress.SequencesSection.Header`. See `Decompress.zig` for the target-specific definition.
      pub const DecodeError = undefined;

      /// Call `std.compress.zstd.Decompress.SequencesSection.Header.decode(in: *Reader, remaining: *Limit)`. The result type is `DecodeError!Header`.
      pub fn decode(in: *Reader, remaining: *Limit) DecodeError!Header { unreachable; }
    };
  };

  /// The `std.compress.zstd.Decompress.Table` union in `std.compress.zstd.Decompress`.
  pub const Table = union {

    /// Use `.fse` when a `std.compress.zstd.Decompress.Table` value is expected.
    fse,

    /// Use `.rle` when a `std.compress.zstd.Decompress.Table` value is expected.
    rle,

    /// The `std.compress.zstd.Decompress.Table.Fse` struct in `std.compress.zstd.Decompress.Table`.
    pub const Fse = struct {

      /// Field of `std.compress.zstd.Decompress.Table.Fse` with type `u8`.
      symbol: u8,

      /// Field of `std.compress.zstd.Decompress.Table.Fse` with type `u16`.
      baseline: u16,

      /// Field of `std.compress.zstd.Decompress.Table.Fse` with type `u8`.
      bits: u8,
    };

    /// Call `std.compress.zstd.Decompress.Table.decode(bit_reader: *BitReader, expected_symbol_count: usize, max_accuracy_log: u4, entries: []Table.Fse)`. The result type is `!usize`.
    pub fn decode(bit_reader: *BitReader, expected_symbol_count: usize, max_accuracy_log: u4, entries: []Table.Fse) !usize { unreachable; }

    /// Call `std.compress.zstd.Decompress.Table.build(values: []const u16, entries: []Table.Fse)`. The result type is `!void`.
    pub fn build(values: []const u16, entries: []Table.Fse) !void { unreachable; }

    /// Use `std.compress.zstd.Decompress.Table.predefined_literal` from `std.compress.zstd.Decompress.Table`. See `Decompress.zig` for the target-specific definition.
    pub const predefined_literal: Table = undefined;

    /// Use `std.compress.zstd.Decompress.Table.predefined_match` from `std.compress.zstd.Decompress.Table`. See `Decompress.zig` for the target-specific definition.
    pub const predefined_match: Table = undefined;

    /// Use `std.compress.zstd.Decompress.Table.predefined_offset` from `std.compress.zstd.Decompress.Table`. See `Decompress.zig` for the target-specific definition.
    pub const predefined_offset: Table = undefined;
  };
};
