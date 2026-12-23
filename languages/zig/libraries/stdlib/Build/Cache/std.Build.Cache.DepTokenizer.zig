const std = @import("std");

/// Access `std.Build.Cache.DepTokenizer` after `const std = @import("std");`.
pub const DepTokenizer = struct {

  /// Call `std.Build.Cache.DepTokenizer.next(self: *Tokenizer)`. The result type is `?Token`.
  pub fn next(self: *Tokenizer) ?Token { unreachable; }

  /// The `std.Build.Cache.DepTokenizer.Token` union in `std.Build.Cache.DepTokenizer`.
  pub const Token = union {

    /// Use `.target` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    target,

    /// Use `.target_must_resolve` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    target_must_resolve,

    /// Use `.prereq` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    prereq,

    /// Use `.prereq_must_resolve` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    prereq_must_resolve,

    /// Use `.incomplete_quoted_prerequisite` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    incomplete_quoted_prerequisite,

    /// Use `.incomplete_target` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    incomplete_target,

    /// Use `.invalid_target` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    invalid_target,

    /// Use `.bad_target_escape` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    bad_target_escape,

    /// Use `.expected_dollar` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    expected_dollar,

    /// Use `.continuation_eol` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    continuation_eol,

    /// Use `.incomplete_escape` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    incomplete_escape,

    /// Use `.expected_colon` when a `std.Build.Cache.DepTokenizer.Token` value is expected.
    expected_colon,

    /// The `std.Build.Cache.DepTokenizer.Token.IndexAndChar` struct in `std.Build.Cache.DepTokenizer.Token`.
    pub const IndexAndChar = struct {

      /// Field of `std.Build.Cache.DepTokenizer.Token.IndexAndChar` with type `usize`.
      index: usize,

      /// Field of `std.Build.Cache.DepTokenizer.Token.IndexAndChar` with type `u8`.
      char: u8,
    };

    /// The `std.Build.Cache.DepTokenizer.Token.IndexAndBytes` struct in `std.Build.Cache.DepTokenizer.Token`.
    pub const IndexAndBytes = struct {

      /// Field of `std.Build.Cache.DepTokenizer.Token.IndexAndBytes` with type `usize`.
      index: usize,

      /// Field of `std.Build.Cache.DepTokenizer.Token.IndexAndBytes` with type `[]const u8`.
      bytes: []const u8,
    };

    /// Resolve escapes in target or prereq. Only valid with .target_must_resolve or .prereq_must_resolve.
    pub fn resolve(self: Token, gpa: Allocator, list: *std.ArrayList(u8)) error{OutOfMemory}!void { unreachable; }

    /// Call `std.Build.Cache.DepTokenizer.Token.format(token: Token, w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
    pub fn format(token: Token, w: *Io.Writer) Io.Writer.Error!void { unreachable; }
  };
};
