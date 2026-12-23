const std = @import("std");

/// Use `fromSlice`/`fromSliceNoAlloc` to parse a ZON string into a Zig value. Human readable
/// errors are written to an out parameter.
///
/// If your data is already available in tree form, consider `fromZoir`/`fromZoirNoAlloc`.
///
/// To parse into an existing value, see the `updateFrom*` variants. For lower level control over
/// parsing, see `std.zig.ZonGen`. For importing ZON at compile time, use `@import`.
pub const parse = struct {

  /// Errors encountered while parsing ZON. See `log` and `fatal` for reporting errors to the user.
  pub const Diagnostics = struct {

    /// Field of `std.zon.parse.Diagnostics` with type `[]const Error`.
    errors: []const Error,

    /// Log the failure with `std.log.err`.
    pub fn log(self: *const Diagnostics, path: []const u8) void { unreachable; }

    /// Log the failure with `std.log.err`, and then terminate the process with exit code 1.
    pub fn fatal(self: *const Diagnostics, path: []const u8) noreturn { unreachable; }

    /// Formats a human readable description of any errors.
    pub fn fmt(self: *const Diagnostics, path: []const u8) Formatter { unreachable; }

    /// The `std.zon.parse.Diagnostics.Formatter` struct in `std.zon.parse.Diagnostics`.
    pub const Formatter = struct {

      /// Field of `std.zon.parse.Diagnostics.Formatter` with type `[]const u8`.
      path: []const u8,

      /// Field of `std.zon.parse.Diagnostics.Formatter` with type `[]const Error`.
      errors: []const Error,

      /// Call `std.zon.parse.Diagnostics.Formatter.format(self: *const @This(), w: *std.Io.Writer)`. The result type is `std.Io.Writer.Error!void`.
      pub fn format(self: *const @This(), w: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
    };

    /// The `std.zon.parse.Diagnostics.Error` struct in `std.zon.parse.Diagnostics`.
    pub const Error = struct {

      /// Field of `std.zon.parse.Diagnostics.Error` with type `[]const u8`.
      msg: []const u8,

      /// Field of `std.zon.parse.Diagnostics.Error` with type `Ast.Location`.
      loc: Ast.Location,

      /// Field of `std.zon.parse.Diagnostics.Error` with type `Ast.OptionalTokenIndex`.
      token: Ast.OptionalTokenIndex,

      /// If `token == .none`, this is an `Ast.Node.Index`.
      /// Otherwise, this is a byte offset into `token`.
      node_or_offset: u32,

      /// Field of `std.zon.parse.Diagnostics.Error` with type `[]Note`.
      notes: []Note,
    };

    /// The `std.zon.parse.Diagnostics.Note` struct in `std.zon.parse.Diagnostics`.
    pub const Note = struct {

      /// Field of `std.zon.parse.Diagnostics.Note` with type `[]const u8`.
      msg: []const u8,

      /// Field of `std.zon.parse.Diagnostics.Note` with type `Ast.Location`.
      loc: Ast.Location,

      /// Field of `std.zon.parse.Diagnostics.Note` with type `Ast.OptionalTokenIndex`.
      token: Ast.OptionalTokenIndex,

      /// If `token == .none`, this is an `Ast.Node.Index`.
      /// Otherwise, this is a byte offset into `token`.
      node_or_offset: u32,
    };
  };

  /// The `std.zon.parse.Options` struct in `std.zon.parse`.
  pub const Options = struct {

    /// Used for scratch allocations.
    gpa: Allocator,

    /// Used for allocating diagnostics and results.
    arena: Allocator,

    /// The ZON source to parse.
    source: [:0]const u8,

    /// Initialized by the callee with a human readable description of any parse errors that
    /// occured.
    diagnostics: *Diagnostics,

    /// If true, unknown fields do not error.
    ignore_unknown_fields: bool,
  };

  /// Parses the given slice as ZON, writing any errors to `options.diagnostics`.
  pub fn fromSlice(T: type, options: Options) error{ OutOfMemory, ParseZon }!T { unreachable; }

  /// Like `fromSlice` but the result type may not contain pointers, allowing it to outlive
  /// `options.arena`.
  pub fn fromSliceNoAlloc(T: type, options: Options) error{ OutOfMemory, ParseZon }!T { unreachable; }

  /// Similar to `fromSlice`, but updates the existing contents of `value` in place. Fields
  /// unspecified by ZON are left unchanged.
  ///
  /// Assumes that `value` points to a fully initialized value prior to this call. Slices and untagged
  /// unions are replaced in their entirey when specified. On error, `value` remains valid, but may be
  /// partially updated.
  pub fn updateFromSlice(T: type, value: *T, options: Options) error{ OutOfMemory, ParseZon }!void { unreachable; }

  /// Like `updateFromSlice` but the `T` may not contain pointers, allowing `value` to outlive
  /// `options.arena`.
  pub fn updateFromSliceNoAlloc(T: type, value: *T, options: Options) error{ OutOfMemory, ParseZon }!void { unreachable; }

  /// The `std.zon.parse.FromZoirOptions` struct in `std.zon.parse`.
  pub const FromZoirOptions = struct {

    /// Used for allocating diagnostics and results.
    arena: Allocator,

    /// The AST for this ZON value.
    ast: *const Ast,

    /// The zig object intermediate representation of this ZON value.
    zoir: *const Zoir,

    /// The node to start parsing at.
    node: Zoir.Node.Index,

    /// Initialized by the callee with a human readable description of any parse errors that
    /// occured.
    diagnostics: *Diagnostics,

    /// If true, unknown fields do not error.
    ignore_unknown_fields: bool,
  };

  /// Like `fromSlice`, but operates on `Zoir` instead of ZON source.
  pub fn fromZoir(T: type, options: FromZoirOptions) error{ OutOfMemory, ParseZon }!T { unreachable; }

  /// Like `fromSliceNoAlloc`, but operates on `Zoir` instead of ZON source.
  pub fn fromZoirNoAlloc(T: type, options: FromZoirOptions) error{ OutOfMemory, ParseZon }!T { unreachable; }

  /// Like `updateFromSlice`, but operates on `Zoir` instead of ZON source.
  pub fn updateFromZoir(T: type, value: *T, options: FromZoirOptions) error{ OutOfMemory, ParseZon }!void { unreachable; }

  /// Like `updateFromSliceNoAlloc`, but operates on `Zoir` instead of ZON source.
  pub fn updateFromZoirNoAlloc(T: type, value: *T, options: FromZoirOptions) error{ OutOfMemory, ParseZon }!void { unreachable; }
};
