const std = @import("std");

/// Access `std.compress.zstd` after `const std = @import("std");`.
pub const zstd = struct {

  /// Recommended amount by the standard. Lower than this may result in inability
  /// to decompress common streams.
  pub const default_window_len = 8 * 1024 * 1024;

  /// Use `std.compress.zstd.block_size_max` from `std.compress.zstd`. Defined as `1 << 17`.
  pub const block_size_max = 1 << 17;

  /// Use `std.compress.zstd.literals_length_default_distribution` from `std.compress.zstd`. See `zstd.zig` for the target-specific definition.
  pub const literals_length_default_distribution = undefined;

  /// Use `std.compress.zstd.match_lengths_default_distribution` from `std.compress.zstd`. See `zstd.zig` for the target-specific definition.
  pub const match_lengths_default_distribution = undefined;

  /// Use `std.compress.zstd.offset_codes_default_distribution` from `std.compress.zstd`. See `zstd.zig` for the target-specific definition.
  pub const offset_codes_default_distribution = undefined;

  /// Use `std.compress.zstd.start_repeated_offset_1` from `std.compress.zstd`. Defined as `1`.
  pub const start_repeated_offset_1 = 1;

  /// Use `std.compress.zstd.start_repeated_offset_2` from `std.compress.zstd`. Defined as `4`.
  pub const start_repeated_offset_2 = 4;

  /// Use `std.compress.zstd.start_repeated_offset_3` from `std.compress.zstd`. Defined as `8`.
  pub const start_repeated_offset_3 = 8;

  /// Use `std.compress.zstd.literals_length_code_table` from `std.compress.zstd`. See `zstd.zig` for the target-specific definition.
  pub const literals_length_code_table = undefined;

  /// Use `std.compress.zstd.match_length_code_table` from `std.compress.zstd`. See `zstd.zig` for the target-specific definition.
  pub const match_length_code_table = undefined;

  /// The `std.compress.zstd.table_accuracy_log_max` struct in `std.compress.zstd`.
  pub const table_accuracy_log_max = struct {

    /// Use `std.compress.zstd.table_accuracy_log_max.literal` from `std.compress.zstd.table_accuracy_log_max`. Defined as `9`.
    pub const literal = 9;

    /// Use `std.compress.zstd.table_accuracy_log_max.match` from `std.compress.zstd.table_accuracy_log_max`. Defined as `9`.
    pub const match = 9;

    /// Use `std.compress.zstd.table_accuracy_log_max.offset` from `std.compress.zstd.table_accuracy_log_max`. Defined as `8`.
    pub const offset = 8;
  };

  /// The `std.compress.zstd.table_symbol_count_max` struct in `std.compress.zstd`.
  pub const table_symbol_count_max = struct {

    /// Use `std.compress.zstd.table_symbol_count_max.literal` from `std.compress.zstd.table_symbol_count_max`. Defined as `36`.
    pub const literal = 36;

    /// Use `std.compress.zstd.table_symbol_count_max.match` from `std.compress.zstd.table_symbol_count_max`. Defined as `53`.
    pub const match = 53;

    /// Use `std.compress.zstd.table_symbol_count_max.offset` from `std.compress.zstd.table_symbol_count_max`. Defined as `32`.
    pub const offset = 32;
  };

  /// The `std.compress.zstd.default_accuracy_log` struct in `std.compress.zstd`.
  pub const default_accuracy_log = struct {

    /// Use `std.compress.zstd.default_accuracy_log.literal` from `std.compress.zstd.default_accuracy_log`. Defined as `6`.
    pub const literal = 6;

    /// Use `std.compress.zstd.default_accuracy_log.match` from `std.compress.zstd.default_accuracy_log`. Defined as `6`.
    pub const match = 6;

    /// Use `std.compress.zstd.default_accuracy_log.offset` from `std.compress.zstd.default_accuracy_log`. Defined as `5`.
    pub const offset = 5;
  };

  /// The `std.compress.zstd.table_size_max` struct in `std.compress.zstd`.
  pub const table_size_max = struct {

    /// Use `std.compress.zstd.table_size_max.literal` from `std.compress.zstd.table_size_max`. Defined as `1 << table_accuracy_log_max.literal`.
    pub const literal = 1 << table_accuracy_log_max.literal;

    /// Use `std.compress.zstd.table_size_max.match` from `std.compress.zstd.table_size_max`. Defined as `1 << table_accuracy_log_max.match`.
    pub const match = 1 << table_accuracy_log_max.match;

    /// Use `std.compress.zstd.table_size_max.offset` from `std.compress.zstd.table_size_max`. Defined as `1 << table_accuracy_log_max.offset`.
    pub const offset = 1 << table_accuracy_log_max.offset;
  };
};
