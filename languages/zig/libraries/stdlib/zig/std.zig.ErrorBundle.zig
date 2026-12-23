const std = @import("std");

/// To support incremental compilation, errors are stored in various places
/// so that they can be created and destroyed appropriately. This structure
/// is used to collect all the errors from the various places into one
/// convenient place for API users to consume.
///
/// There is one special encoding for this data structure. If both arrays are
/// empty, it means there are no errors. This special encoding exists so that
/// heap allocation is not needed in the common case of no errors.
pub const ErrorBundle = struct {

  /// Index into `string_bytes`.
  pub const String = u32;

  /// Index into `string_bytes`, or null.
  pub const OptionalString = u32;

  /// Special encoding when there are no errors.
  pub const empty: ErrorBundle = undefined;

  /// The `std.zig.ErrorBundle.MessageIndex` enum in `std.zig.ErrorBundle`.
  pub const MessageIndex = enum {
  };

  /// The `std.zig.ErrorBundle.SourceLocationIndex` enum in `std.zig.ErrorBundle`.
  pub const SourceLocationIndex = enum {

    /// Use `.none` when a `std.zig.ErrorBundle.SourceLocationIndex` value is expected.
    none,
  };

  /// There will be a MessageIndex for each len at start.
  pub const ErrorMessageList = struct {

    /// Field of `std.zig.ErrorBundle.ErrorMessageList` with type `u32`.
    len: u32,

    /// Field of `std.zig.ErrorBundle.ErrorMessageList` with type `u32`.
    start: u32,

    /// null-terminated string index. 0 means no compile log text.
    compile_log_text: OptionalString,
  };

  /// Trailing:
  /// * ReferenceTrace for each reference_trace_len
  pub const SourceLocation = struct {

    /// Field of `std.zig.ErrorBundle.SourceLocation` with type `String`.
    src_path: String,

    /// Field of `std.zig.ErrorBundle.SourceLocation` with type `u32`.
    line: u32,

    /// Field of `std.zig.ErrorBundle.SourceLocation` with type `u32`.
    column: u32,

    /// byte offset of starting token
    span_start: u32,

    /// byte offset of main error location
    span_main: u32,

    /// byte offset of end of last token
    span_end: u32,

    /// Does not include the trailing newline.
    source_line: OptionalString,

    /// Field of `std.zig.ErrorBundle.SourceLocation` with type `u32`. Defaults to `0`.
    reference_trace_len: u32,
  };

  /// Trailing:
  /// * MessageIndex for each notes_len.
  pub const ErrorMessage = struct {

    /// Field of `std.zig.ErrorBundle.ErrorMessage` with type `String`.
    msg: String,

    /// Usually one, but incremented for redundant messages.
    count: u32,

    /// Field of `std.zig.ErrorBundle.ErrorMessage` with type `SourceLocationIndex`. Defaults to `.none`.
    src_loc: SourceLocationIndex,

    /// Field of `std.zig.ErrorBundle.ErrorMessage` with type `u32`. Defaults to `0`.
    notes_len: u32,
  };

  /// The `std.zig.ErrorBundle.ReferenceTrace` struct in `std.zig.ErrorBundle`.
  pub const ReferenceTrace = struct {

    /// null terminated string index
    /// Except for the sentinel ReferenceTrace element, in which case:
    /// * 0 means remaining references hidden
    /// * >0 means N references hidden
    decl_name: String,

    /// Index into extra of a SourceLocation
    /// If this is 0, this is the sentinel ReferenceTrace element.
    src_loc: SourceLocationIndex,
  };

  /// Call `std.zig.ErrorBundle.deinit(eb: *ErrorBundle, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(eb: *ErrorBundle, gpa: Allocator) void { unreachable; }

  /// Call `std.zig.ErrorBundle.errorMessageCount(eb: ErrorBundle)`. The result type is `u32`.
  pub fn errorMessageCount(eb: ErrorBundle) u32 { unreachable; }

  /// Call `std.zig.ErrorBundle.getErrorMessageList(eb: ErrorBundle)`. The result type is `ErrorMessageList`.
  pub fn getErrorMessageList(eb: ErrorBundle) ErrorMessageList { unreachable; }

  /// Call `std.zig.ErrorBundle.getMessages(eb: ErrorBundle)`. The result type is `[]const MessageIndex`.
  pub fn getMessages(eb: ErrorBundle) []const MessageIndex { unreachable; }

  /// Call `std.zig.ErrorBundle.getErrorMessage(eb: ErrorBundle, index: MessageIndex)`. The result type is `ErrorMessage`.
  pub fn getErrorMessage(eb: ErrorBundle, index: MessageIndex) ErrorMessage { unreachable; }

  /// Call `std.zig.ErrorBundle.getSourceLocation(eb: ErrorBundle, index: SourceLocationIndex)`. The result type is `SourceLocation`.
  pub fn getSourceLocation(eb: ErrorBundle, index: SourceLocationIndex) SourceLocation { unreachable; }

  /// Call `std.zig.ErrorBundle.getNotes(eb: ErrorBundle, index: MessageIndex)`. The result type is `[]const MessageIndex`.
  pub fn getNotes(eb: ErrorBundle, index: MessageIndex) []const MessageIndex { unreachable; }

  /// Call `std.zig.ErrorBundle.getCompileLogOutput(eb: ErrorBundle)`. The result type is `[:0]const u8`.
  pub fn getCompileLogOutput(eb: ErrorBundle) [:0]const u8 { unreachable; }

  /// Given an index into `string_bytes` returns the null-terminated string found there.
  pub fn nullTerminatedString(eb: ErrorBundle, index: String) [:0]const u8 { unreachable; }

  /// The `std.zig.ErrorBundle.RenderOptions` struct in `std.zig.ErrorBundle`.
  pub const RenderOptions = struct {

    /// Field of `std.zig.ErrorBundle.RenderOptions` with type `bool`. Defaults to `true`.
    include_reference_trace: bool,

    /// Field of `std.zig.ErrorBundle.RenderOptions` with type `bool`. Defaults to `true`.
    include_source_line: bool,

    /// Field of `std.zig.ErrorBundle.RenderOptions` with type `bool`. Defaults to `true`.
    include_log_text: bool,
  };

  /// Use `std.zig.ErrorBundle.RenderToStderrError` from `std.zig.ErrorBundle`. Defined as `Io.Cancelable || Io.File.Writer.Error`.
  pub const RenderToStderrError = Io.Cancelable || Io.File.Writer.Error;

  /// Call `std.zig.ErrorBundle.renderToStderr(eb: ErrorBundle, io: Io, options: RenderOptions, color: std.zig.Color)`. The result type is `RenderToStderrError!void`.
  pub fn renderToStderr(eb: ErrorBundle, io: Io, options: RenderOptions, color: std.zig.Color) RenderToStderrError!void { unreachable; }

  /// Call `std.zig.ErrorBundle.renderToWriter(eb: ErrorBundle, options: RenderOptions, w: *Writer)`. The result type is `Writer.Error!void`.
  pub fn renderToWriter(eb: ErrorBundle, options: RenderOptions, w: *Writer) Writer.Error!void { unreachable; }

  /// Call `std.zig.ErrorBundle.renderToTerminal(eb: ErrorBundle, options: RenderOptions, t: Io.Terminal)`. The result type is `Io.Terminal.SetColorError!void`.
  pub fn renderToTerminal(eb: ErrorBundle, options: RenderOptions, t: Io.Terminal) Io.Terminal.SetColorError!void { unreachable; }

  /// Call `std.zig.ErrorBundle.readAlloc(r: *Io.Reader, gpa: Allocator, extra_len: u32, string_bytes_len: u32)`. The result type is `Io.Reader.ReadAllocError!ErrorBundle`.
  pub fn readAlloc(r: *Io.Reader, gpa: Allocator, extra_len: u32, string_bytes_len: u32) Io.Reader.ReadAllocError!ErrorBundle { unreachable; }

  /// The `std.zig.ErrorBundle.Wip` struct in `std.zig.ErrorBundle`.
  pub const Wip = struct {

    /// Field of `std.zig.ErrorBundle.Wip` with type `Allocator`.
    gpa: Allocator,

    /// Field of `std.zig.ErrorBundle.Wip` with type `std.ArrayList(u8)`.
    string_bytes: std.ArrayList(u8),

    /// The first thing in this array is a ErrorMessageList.
    extra: std.ArrayList(u32),

    /// Field of `std.zig.ErrorBundle.Wip` with type `std.ArrayList(MessageIndex)`.
    root_list: std.ArrayList(MessageIndex),

    /// Call `std.zig.ErrorBundle.Wip.init(gpa: Allocator)`. The result type is `!Wip`.
    pub fn init(gpa: Allocator) !Wip { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.deinit(wip: *Wip)`. The result type is `void`.
    pub fn deinit(wip: *Wip) void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.toOwnedBundle(wip: *Wip, compile_log_text: []const u8)`. The result type is `!ErrorBundle`.
    pub fn toOwnedBundle(wip: *Wip, compile_log_text: []const u8) !ErrorBundle { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.tmpBundle(wip: Wip)`. The result type is `ErrorBundle`.
    pub fn tmpBundle(wip: Wip) ErrorBundle { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addString(wip: *Wip, s: []const u8)`. The result type is `Allocator.Error!String`.
    pub fn addString(wip: *Wip, s: []const u8) Allocator.Error!String { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.printString(wip: *Wip, comptime fmt: []const u8, args: anytype)`. The result type is `Allocator.Error!String`.
    pub fn printString(wip: *Wip, comptime fmt: []const u8, args: anytype) Allocator.Error!String { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addRootErrorMessage(wip: *Wip, em: ErrorMessage)`. The result type is `Allocator.Error!void`.
    pub fn addRootErrorMessage(wip: *Wip, em: ErrorMessage) Allocator.Error!void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addRootErrorMessageWithNotes(wip: *Wip, msg: ErrorMessage, notes: []const ErrorMessage)`. The result type is `!void`.
    pub fn addRootErrorMessageWithNotes(wip: *Wip, msg: ErrorMessage, notes: []const ErrorMessage) !void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addErrorMessage(wip: *Wip, em: ErrorMessage)`. The result type is `Allocator.Error!MessageIndex`.
    pub fn addErrorMessage(wip: *Wip, em: ErrorMessage) Allocator.Error!MessageIndex { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addErrorMessageAssumeCapacity(wip: *Wip, em: ErrorMessage)`. The result type is `MessageIndex`.
    pub fn addErrorMessageAssumeCapacity(wip: *Wip, em: ErrorMessage) MessageIndex { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addSourceLocation(wip: *Wip, sl: SourceLocation)`. The result type is `Allocator.Error!SourceLocationIndex`.
    pub fn addSourceLocation(wip: *Wip, sl: SourceLocation) Allocator.Error!SourceLocationIndex { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addReferenceTrace(wip: *Wip, rt: ReferenceTrace)`. The result type is `Allocator.Error!void`.
    pub fn addReferenceTrace(wip: *Wip, rt: ReferenceTrace) Allocator.Error!void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addBundleAsNotes(wip: *Wip, other: ErrorBundle)`. The result type is `Allocator.Error!void`.
    pub fn addBundleAsNotes(wip: *Wip, other: ErrorBundle) Allocator.Error!void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addBundleAsRoots(wip: *Wip, other: ErrorBundle)`. The result type is `!void`.
    pub fn addBundleAsRoots(wip: *Wip, other: ErrorBundle) !void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.reserveNotes(wip: *Wip, notes_len: u32)`. The result type is `!u32`.
    pub fn reserveNotes(wip: *Wip, notes_len: u32) !u32 { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addZirErrorMessages(eb: *ErrorBundle.Wip, zir: std.zig.Zir, tree: std.zig.Ast, source: [:0]const u8, src_path: []const u8)`. The result type is `!void`.
    pub fn addZirErrorMessages(eb: *ErrorBundle.Wip, zir: std.zig.Zir, tree: std.zig.Ast, source: [:0]const u8, src_path: []const u8) !void { unreachable; }

    /// Call `std.zig.ErrorBundle.Wip.addZoirErrorMessages(eb: *ErrorBundle.Wip, zoir: std.zig.Zoir, tree: std.zig.Ast, source: [:0]const u8, src_path: []const u8)`. The result type is `!void`.
    pub fn addZoirErrorMessages(eb: *ErrorBundle.Wip, zoir: std.zig.Zoir, tree: std.zig.Ast, source: [:0]const u8, src_path: []const u8) !void { unreachable; }
  };
};
