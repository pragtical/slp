const std = @import("std");

/// This file is generated, do not edit manually! To generate, run:
/// zig build gen-parser-oracle
pub const parser_generated_oracle = struct {

  /// Returns true if the input source is in the language defined by
  /// the grammar.
  /// Returns error.MaxDepth if more than `max_depth` levels of recursion/iteration are reached.
  pub fn parse(source: []const u8) Error!bool { unreachable; }
};
