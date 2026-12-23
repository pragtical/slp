const std = @import("std");

/// Access `std.process.Args` after `const std = @import("std");`.
pub const Args = struct {

  /// On WASI without libc, this is `void` because the environment has to be
  /// queried and heap-allocated at runtime.
  pub const Vector = undefined;

  /// Cross-platform access to command line one argument at a time.
  pub const Iterator = struct {

    /// Field of `std.process.Args.Iterator` with type `Inner`.
    inner: Inner,

    /// Initialize the args iterator. Consider using `initAllocator` instead
    /// for cross-platform compatibility.
    pub fn init(a: Args) Iterator { unreachable; }

    /// Use `std.process.Args.Iterator.InitError` from `std.process.Args.Iterator`. Defined as `Inner.InitError`.
    pub const InitError = Inner.InitError;

    /// You must deinitialize iterator's internal buffers by calling `deinit` when done.
    pub fn initAllocator(a: Args, gpa: Allocator) InitError!Iterator { unreachable; }

    /// Return subsequent argument, or `null` if no more remaining.
    ///
    /// Returned slice is pointing to the iterator's internal buffer.
    /// On Windows, the result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
    /// On other platforms, the result is an opaque sequence of bytes with no particular encoding.
    pub fn next(it: *Iterator) ?[:0]const u8 { unreachable; }

    /// Parse past 1 argument without capturing it.
    /// Returns `true` if skipped an arg, `false` if we are at the end.
    pub fn skip(it: *Iterator) bool { unreachable; }

    /// Required to release resources if the iterator was initialized with
    /// `initAllocator` function.
    pub fn deinit(it: *Iterator) void { unreachable; }

    /// Iterator that implements the Windows command-line parsing algorithm.
    ///
    /// The implementation is intended to be compatible with the post-2008 C runtime,
    /// but is *not* intended to be compatible with `CommandLineToArgvW` since
    /// `CommandLineToArgvW` uses the pre-2008 parsing rules.
    ///
    /// This iterator faithfully implements the parsing behavior observed from the C runtime with
    /// one exception: if the command-line string is empty, the iterator will immediately complete
    /// without returning any arguments (whereas the C runtime will return a single argument
    /// representing the name of the current executable).
    ///
    /// The essential parts of the algorithm are described in Microsoft's documentation:
    ///
    /// - https://learn.microsoft.com/en-us/cpp/cpp/main-function-command-line-args?view=msvc-170#parsing-c-command-line-arguments
    ///
    /// David Deley explains some additional undocumented quirks in great detail:
    ///
    /// - https://daviddeley.com/autohotkey/parameters/parameters.htm#WINCRULES
    pub const Windows = struct {

      /// Field of `std.process.Args.Iterator.Windows` with type `Allocator`.
      allocator: Allocator,

      /// Encoded as WTF-16 LE.
      cmd_line: []const u16,

      /// Field of `std.process.Args.Iterator.Windows` with type `usize`. Defaults to `0`.
      index: usize,

      /// Owned by the iterator. Long enough to hold contiguous NUL-terminated slices
      /// of each argument encoded as WTF-8.
      buffer: []u8,

      /// Field of `std.process.Args.Iterator.Windows` with type `usize`. Defaults to `0`.
      start: usize,

      /// Field of `std.process.Args.Iterator.Windows` with type `usize`. Defaults to `0`.
      end: usize,

      /// Use `std.process.Args.Iterator.Windows.InitError` from `std.process.Args.Iterator.Windows`. Defined as `error{OutOfMemory}`.
      pub const InitError = error{OutOfMemory};

      /// `cmd_line_w` *must* be a WTF16-LE-encoded string.
      ///
      /// The iterator stores and uses `cmd_line_w`, so its memory must be valid for
      /// at least as long as the returned Windows.
      pub fn init(gpa: Allocator, cmd_line_w: []const u16) Windows.InitError!Windows { unreachable; }

      /// Returns the next argument and advances the iterator. Returns `null` if at the end of the
      /// command-line string. The iterator owns the returned slice.
      /// The result is encoded as [WTF-8](https://wtf-8.codeberg.page/).
      pub fn next(self: *Windows) ?[:0]const u8 { unreachable; }

      /// Skips the next argument and advances the iterator. Returns `true` if an argument was
      /// skipped, `false` if at the end of the command-line string.
      pub fn skip(self: *Windows) bool { unreachable; }

      /// Frees the iterator's copy of the command-line string and all previously returned
      /// argument slices.
      pub fn deinit(self: *Windows) void { unreachable; }
    };

    /// The `std.process.Args.Iterator.Posix` struct in `std.process.Args.Iterator`.
    pub const Posix = struct {

      /// Field of `std.process.Args.Iterator.Posix` with type `Vector`.
      remaining: Vector,

      /// Use `std.process.Args.Iterator.Posix.InitError` from `std.process.Args.Iterator.Posix`. Defined as `error{}`.
      pub const InitError = error{};

      /// Call `std.process.Args.Iterator.Posix.init(a: Args)`. The result type is `Posix`.
      pub fn init(a: Args) Posix { unreachable; }

      /// Call `std.process.Args.Iterator.Posix.next(it: *Posix)`. The result type is `?[:0]const u8`.
      pub fn next(it: *Posix) ?[:0]const u8 { unreachable; }

      /// Call `std.process.Args.Iterator.Posix.skip(it: *Posix)`. The result type is `bool`.
      pub fn skip(it: *Posix) bool { unreachable; }
    };

    /// The `std.process.Args.Iterator.Wasi` struct in `std.process.Args.Iterator`.
    pub const Wasi = struct {

      /// Field of `std.process.Args.Iterator.Wasi` with type `Allocator`.
      allocator: Allocator,

      /// Field of `std.process.Args.Iterator.Wasi` with type `usize`.
      index: usize,

      /// Field of `std.process.Args.Iterator.Wasi` with type `[][:0]u8`.
      args: [][:0]u8,

      /// Use `std.process.Args.Iterator.Wasi.InitError` from `std.process.Args.Iterator.Wasi`. Defined as `error{OutOfMemory} || std.posix.UnexpectedError`.
      pub const InitError = error{OutOfMemory} || std.posix.UnexpectedError;

      /// You must call deinit to free the internal buffer of the
      /// iterator after you are done.
      pub fn init(allocator: Allocator) Wasi.InitError!Wasi { unreachable; }

      /// Call `std.process.Args.Iterator.Wasi.next(self: *Wasi)`. The result type is `?[:0]const u8`.
      pub fn next(self: *Wasi) ?[:0]const u8 { unreachable; }

      /// Call `std.process.Args.Iterator.Wasi.skip(self: *Wasi)`. The result type is `bool`.
      pub fn skip(self: *Wasi) bool { unreachable; }

      /// Call to free the internal buffer of the iterator.
      pub fn deinit(self: *Wasi) void { unreachable; }
    };
  };

  /// Holds the command-line arguments, with the program name as the first entry.
  /// Use `iterateAllocator` for cross-platform code.
  pub fn iterate(a: Args) Iterator { unreachable; }

  /// You must deinitialize iterator's internal buffers by calling `deinit` when
  /// done.
  pub fn iterateAllocator(a: Args, gpa: Allocator) Iterator.InitError!Iterator { unreachable; }

  /// Use `std.process.Args.ToSliceError` from `std.process.Args`. Defined as `Iterator.Windows.InitError || Iterator.Wasi.InitError`.
  pub const ToSliceError = Iterator.Windows.InitError || Iterator.Wasi.InitError;

  /// Returned value may reference several allocations and may point into `a`.
  /// Thefore, an arena-style allocator must be used.
  ///
  /// * On Windows, the result is encoded as
  ///   [WTF-8](https://wtf-8.codeberg.page/).
  /// * On other platforms, the result is an opaque sequence of bytes with no
  ///   particular encoding.
  ///
  /// See also:
  /// * `iterate`
  /// * `iterateAllocator`
  pub fn toSlice(a: Args, arena: Allocator) ToSliceError![]const [:0]const u8 { unreachable; }

  /// Optional parameters for `IteratorGeneral`
  pub const IteratorGeneralOptions = struct {

    /// Field of `std.process.Args.IteratorGeneralOptions` with type `bool`. Defaults to `false`.
    comments: bool,

    /// Field of `std.process.Args.IteratorGeneralOptions` with type `bool`. Defaults to `false`.
    single_quotes: bool,
  };

  /// A general Iterator to parse a string into a set of arguments
  pub fn IteratorGeneral(comptime options: IteratorGeneralOptions) type { unreachable; }
};
