const std = @import("std");

/// Import the standard library with `const std = @import("std");`. Access modules through the imported name.
pub const std = struct {

  /// Use `std.AutoHashMap` from `std`. Defined as `hash_map.AutoHashMap`.
  pub const AutoHashMap = hash_map.AutoHashMap;

  /// Use `std.AutoHashMapUnmanaged` from `std`. Defined as `hash_map.AutoHashMapUnmanaged`.
  pub const AutoHashMapUnmanaged = hash_map.AutoHashMapUnmanaged;

  /// Use `std.BufMap` from `std`. Defined as `@import("buf_map.zig").BufMap`.
  pub const BufMap = @import("buf_map.zig").BufMap;

  /// Use `std.BufSet` from `std`. Defined as `@import("buf_set.zig").BufSet`.
  pub const BufSet = @import("buf_set.zig").BufSet;

  /// Use `std.StaticStringMap` from `std`. Defined as `static_string_map.StaticStringMap`.
  pub const StaticStringMap = static_string_map.StaticStringMap;

  /// Use `std.StaticStringMapWithEql` from `std`. Defined as `static_string_map.StaticStringMapWithEql`.
  pub const StaticStringMapWithEql = static_string_map.StaticStringMapWithEql;

  /// Use `std.Deque` from `std`. Defined as `@import("deque.zig").Deque`.
  pub const Deque = @import("deque.zig").Deque;

  /// Use `std.DynLib` from `std`. Defined as `@import("dynamic_library.zig").DynLib`.
  pub const DynLib = @import("dynamic_library.zig").DynLib;

  /// Deprecated: use `bit_set.DynamicManaged`.
  pub const DynamicBitSet = bit_set.DynamicBitSet;

  /// Deprecated: use `bit_set.Dynamic`.
  pub const DynamicBitSetUnmanaged = bit_set.DynamicBitSetUnmanaged;

  /// Use `std.EnumArray` from `std`. Defined as `enums.EnumArray`.
  pub const EnumArray = enums.EnumArray;

  /// Use `std.EnumMap` from `std`. Defined as `enums.EnumMap`.
  pub const EnumMap = enums.EnumMap;

  /// Use `std.EnumSet` from `std`. Defined as `enums.EnumSet`.
  pub const EnumSet = enums.EnumSet;

  /// Use `std.HashMap` from `std`. Defined as `hash_map.HashMap`.
  pub const HashMap = hash_map.HashMap;

  /// Use `std.HashMapUnmanaged` from `std`. Defined as `hash_map.HashMapUnmanaged`.
  pub const HashMapUnmanaged = hash_map.HashMapUnmanaged;

  /// Use `std.MultiArrayList` from `std`. Defined as `@import("multi_array_list.zig").MultiArrayList`.
  pub const MultiArrayList = @import("multi_array_list.zig").MultiArrayList;

  /// Use `std.PriorityQueue` from `std`. Defined as `@import("priority_queue.zig").PriorityQueue`.
  pub const PriorityQueue = @import("priority_queue.zig").PriorityQueue;

  /// Use `std.PriorityDequeue` from `std`. Defined as `@import("priority_dequeue.zig").PriorityDequeue`.
  pub const PriorityDequeue = @import("priority_dequeue.zig").PriorityDequeue;

  /// Deprecated: use `bit_set.Static`.
  pub const StaticBitSet = bit_set.StaticBitSet;

  /// Use `std.StringHashMap` from `std`. Defined as `hash_map.StringHashMap`.
  pub const StringHashMap = hash_map.StringHashMap;

  /// Use `std.StringHashMapUnmanaged` from `std`. Defined as `hash_map.StringHashMapUnmanaged`.
  pub const StringHashMapUnmanaged = hash_map.StringHashMapUnmanaged;

  /// Use `std.Treap` from `std`. Defined as `@import("treap.zig").Treap`.
  pub const Treap = @import("treap.zig").Treap;

  /// Use `std.Tz` from `std`. Defined as `tz.Tz`.
  pub const Tz = tz.Tz;

  /// Deprecated; use `array_hash_map.Custom`.
  pub const ArrayHashMapUnmanaged = array_hash_map.Custom;

  /// Deprecated; use `array_hash_map.Auto`.
  pub const AutoArrayHashMapUnmanaged = array_hash_map.Auto;

  /// Deprecated; use `array_hash_map.String`.
  pub const StringArrayHashMapUnmanaged = array_hash_map.String;

  /// A contiguous, growable list of items in memory. This is a wrapper around a
  /// slice of `T` values.
  ///
  /// The same allocator must be used throughout its entire lifetime. Initialize
  /// directly with `empty` or `initCapacity`, and deinitialize with `deinit` or
  /// `toOwnedSlice`.
  pub fn ArrayList(comptime T: type) type { unreachable; }

  /// Deprecated; use `array_list.Aligned`.
  pub const ArrayListAligned = array_list.Aligned;

  /// Deprecated; use `array_list.Aligned`.
  pub const ArrayListAlignedUnmanaged = array_list.Aligned;

  /// Deprecated; use `ArrayList`.
  pub const ArrayListUnmanaged = ArrayList;

  /// Deprecated; use `lang`.
  ///
  /// To be removed after Zig 0.17.0.
  pub const builtin = lang;

  /// Compile-time known settings overridable by the root source file.
  pub const options: Options = if (@hasDecl(root, "std_options")) root.std_options else .{};

  /// The `std.Options` struct in `std`.
  pub const Options = struct {

    /// Field of `std.Options` with type `bool`. Defaults to `debug.default_enable_segfault_handler`.
    enable_segfault_handler: bool,

    /// The current log level.
    log_level: log.Level,

    /// Field of `std.Options` with type `[]const log.ScopeLevel`. Defaults to `&.{}`.
    log_scope_levels: []const log.ScopeLevel,

    /// Overrides `std.heap.page_size_min`.
    page_size_min: ?usize,

    /// Overrides `std.heap.page_size_max`.
    page_size_max: ?usize,

    /// Overrides default implementation for determining OS page size at runtime.
    queryPageSize: fn () usize,

    /// Field of `std.Options` with type `usize`. Defaults to `fmt.default_max_depth`.
    fmt_max_depth: usize,

    /// By default, std.http.Client will support HTTPS connections.  Set this option to `true` to
    /// disable TLS support.
    ///
    /// This will likely reduce the size of the binary, but it will also make it impossible to
    /// make a HTTPS connection.
    http_disable_tls: bool,

    /// This enables `std.http.Client` to log ssl secrets to the file specified by the SSLKEYLOGFILE
    /// env var.  Creating such a log file allows other programs with access to that file to decrypt
    /// all `std.http.Client` traffic made by this program.
    http_enable_ssl_key_log_file: bool,

    /// Field of `std.Options` with type `crypto.SideChannelsMitigations`. Defaults to `crypto.default_side_channels_mitigations`.
    side_channels_mitigations: crypto.SideChannelsMitigations,

    /// Whether to allow capturing and writing stack traces. This affects the following functions:
    /// * `debug.captureCurrentStackTrace`
    /// * `debug.writeCurrentStackTrace`
    /// * `debug.dumpCurrentStackTrace`
    /// * `debug.writeStackTrace`
    /// * `debug.dumpStackTrace`
    /// * `debug.writeErrorReturnTrace`
    /// * `debug.dumpErrorReturnTrace`
    ///
    /// Stack traces can generally be collected and printed when debug info is stripped, but are
    /// often less useful since they usually cannot be mapped to source locations and/or have bad
    /// source locations. The stack tracing logic can also be quite large, which may be undesirable,
    /// particularly in ReleaseSmall.
    ///
    /// If this is `false`, then captured stack traces will always be empty, and attempts to write
    /// stack traces will just print an error to the relevant `Io.Writer` and return.
    allow_stack_tracing: bool,

    /// Allows disabling networking in std.Io implementations.
    networking: bool,

    /// TODO This is a separate decl instead of a field as a workaround around
    /// compilation errors due to zig not being lazy enough.
    pub const logTerminalMode: fn () Io.Terminal.Mode = log.defaultTerminalMode;

    /// TODO This is a separate decl instead of a field as a workaround around
    /// compilation errors due to zig not being lazy enough.
    pub const elf_debug_info_search_paths = undefined;

    /// Use `std.Options.debug_threaded_io` from `std.Options`. See `std.zig` for the target-specific definition.
    pub const debug_threaded_io: ?*Io.Threaded = undefined;

    /// The `Io` instance that `std.debug` uses for `std.debug.print`,
    /// capturing stack traces, loading debug info, finding the executable's
    /// own path, and environment variables that affect terminal mode
    /// detection. The default is to use statically initialized singleton that
    /// is independent from the application's `Io` instance in order to make
    /// debugging more straightforward. For example, while debugging an `Io`
    /// implementation based on coroutines, one likely wants `std.debug.print`
    /// to directly write to stderr without trying to interact with the code
    /// being debugged.
    pub const debug_io: Io = if (@hasDecl(root, "std_options_debug_io")) root.std_options_debug_io else debug_threaded_io.?.io();

    /// Overrides `std.Io.File.Permissions`.
    pub const FilePermissions: ?type = if (@hasDecl(root, "std_options_FilePermissions")) root.std_options_FilePermissions else null;

    /// Overrides `std.Io.Dir.cwd`.
    pub const cwd: ?fn () Io.Dir = if (@hasDecl(root, "std_options_cwd")) root.std_options_cwd else null;
  };
};
