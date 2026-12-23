const std = @import("std");

/// This file is shared among Zig code running in wildly different contexts:
/// * The build runner, running on the host computer
/// * The build system web interface Wasm code, running in the browser
/// * `libfuzzer`, compiled alongside unit tests
///
/// All of these components interface to some degree via an ABI:
/// * The build runner communicates with the web interface over a WebSocket connection
/// * The build runner communicates with `libfuzzer` over a shared memory-mapped file
pub const abi = struct {

  /// All WebSocket messages sent by the server to the client begin with a `ToClientTag` byte. This
  /// enum is non-exhaustive only to avoid Illegal Behavior when malformed messages are sent over the
  /// socket; unnamed tags are an error condition and should terminate the connection.
  ///
  /// Every tag has a curresponding `extern struct` representing the full message (or a header of the
  /// message if it is variable-length). For instance, `.hello` corresponds to `Hello`.
  ///
  /// When introducing a tag, make sure to add a corresponding `extern struct` whose first field is
  /// this enum, and `check` its layout in the `comptime` block above.
  pub const ToClientTag = enum {

    /// Use `.hello` when a `std.Build.abi.ToClientTag` value is expected.
    hello,

    /// Use `.status_update` when a `std.Build.abi.ToClientTag` value is expected.
    status_update,

    /// Use `.step_update` when a `std.Build.abi.ToClientTag` value is expected.
    step_update,

    /// Use `.fuzz_source_index` when a `std.Build.abi.ToClientTag` value is expected.
    fuzz_source_index,

    /// Use `.fuzz_coverage_update` when a `std.Build.abi.ToClientTag` value is expected.
    fuzz_coverage_update,

    /// Use `.fuzz_entry_points` when a `std.Build.abi.ToClientTag` value is expected.
    fuzz_entry_points,

    /// Use `.time_report_generic_result` when a `std.Build.abi.ToClientTag` value is expected.
    time_report_generic_result,

    /// Use `.time_report_compile_result` when a `std.Build.abi.ToClientTag` value is expected.
    time_report_compile_result,

    /// Use `.time_report_run_test_result` when a `std.Build.abi.ToClientTag` value is expected.
    time_report_run_test_result,
  };

  /// Like `ToClientTag`, but for messages sent by the client to the server.
  pub const ToServerTag = enum {

    /// Use `.rebuild` when a `std.Build.abi.ToServerTag` value is expected.
    rebuild,
  };

  /// The current overall status of the build runner.
  /// Keep in sync with indices in web UI `main.js:updateBuildStatus`.
  pub const BuildStatus = enum {

    /// Use `.idle` when a `std.Build.abi.BuildStatus` value is expected.
    idle,

    /// Use `.watching` when a `std.Build.abi.BuildStatus` value is expected.
    watching,

    /// Use `.running` when a `std.Build.abi.BuildStatus` value is expected.
    running,

    /// Use `.fuzz_init` when a `std.Build.abi.BuildStatus` value is expected.
    fuzz_init,
  };

  /// WebSocket server->client.
  ///
  /// Sent by the server as the first message after a WebSocket connection opens to provide basic
  /// information about the server, the build graph, etc.
  ///
  /// Trailing:
  /// * `step_name_len: u32` for each `steps_len`
  /// * `step_name: [step_name_len]u8` for each `step_name_len`
  /// * `step_status: u8` for every 4 `steps_len`; every 2 bits is a `StepUpdate.Status`, LSBs first
  pub const Hello = struct {

    /// Field of `std.Build.abi.Hello` with type `ToClientTag`. Defaults to `.hello`.
    tag: ToClientTag,

    /// Field of `std.Build.abi.Hello` with type `BuildStatus`.
    status: BuildStatus,

    /// Field of `std.Build.abi.Hello` with type `Flags`.
    flags: Flags,

    /// Any message containing a timestamp represents it as a number of nanoseconds relative to when
    /// the build began. This field is the current timestamp, represented in that form.
    timestamp: i64 align(4),

    /// The number of steps in the build graph which are reachable from the top-level step[s] being
    /// run; in other words, the number of steps which will be executed by this build. The name of
    /// each step trails this message.
    steps_len: u32 align(1),

    /// The `std.Build.abi.Hello.Flags` struct in `std.Build.abi.Hello`.
    pub const Flags = struct {

      /// Whether time reporting is enabled.
      time_report: bool,

      /// Field of `std.Build.abi.Hello.Flags` with type `u15`. Defaults to `0`.
      _: u15,
    };
  };

  /// WebSocket server->client.
  ///
  /// Indicates that the build status has changed.
  pub const StatusUpdate = struct {

    /// Field of `std.Build.abi.StatusUpdate` with type `ToClientTag`. Defaults to `.status_update`.
    tag: ToClientTag,

    /// Field of `std.Build.abi.StatusUpdate` with type `BuildStatus`.
    new: BuildStatus,
  };

  /// WebSocket server->client.
  ///
  /// Indicates a change in a step's status.
  pub const StepUpdate = struct {

    /// Field of `std.Build.abi.StepUpdate` with type `ToClientTag`. Defaults to `.step_update`.
    tag: ToClientTag,

    /// Field of `std.Build.abi.StepUpdate` with type `u32 align(1)`.
    step_idx: u32 align(1),

    /// Keep in sync with indices in web UI `main.js:updateStepStatus`.
    pub const Status = enum {

      /// Use `.pending` when a `std.Build.abi.StepUpdate.Status` value is expected.
      pending,

      /// Use `.wip` when a `std.Build.abi.StepUpdate.Status` value is expected.
      wip,

      /// Use `.success` when a `std.Build.abi.StepUpdate.Status` value is expected.
      success,

      /// Use `.failure` when a `std.Build.abi.StepUpdate.Status` value is expected.
      failure,
    };
  };

  /// The `std.Build.abi.Rebuild` struct in `std.Build.abi`.
  pub const Rebuild = struct {

    /// Field of `std.Build.abi.Rebuild` with type `ToServerTag`. Defaults to `.rebuild`.
    tag: ToServerTag,
  };

  /// ABI bits specifically relating to the fuzzer interface.
  pub const fuzz = struct {

    /// Returns if `error.SkipZigTest` was indicated
    pub const TestOne = *const fn () callconv(.c) bool;

    /// A unique value to identify the related requests across runs
    pub const Uid = struct {

      /// Field of `std.Build.abi.fuzz.Uid` with type `enum(u1) { int, bytes }`.
      kind: enum(u1) { int, bytes },

      /// Field of `std.Build.abi.fuzz.Uid` with type `u31`.
      hash: u31,

      /// The `std.Build.abi.fuzz.Uid.hashmap_ctx` struct in `std.Build.abi.fuzz.Uid`.
      pub const hashmap_ctx = struct {

        /// Call `std.Build.abi.fuzz.Uid.hashmap_ctx.hash(_: @This(), u: Uid)`. The result type is `u32`.
        pub fn hash(_: @This(), u: Uid) u32 { unreachable; }

        /// Call `std.Build.abi.fuzz.Uid.hashmap_ctx.eql(_: @This(), a: Uid, b: Uid, _: usize)`. The result type is `bool`.
        pub fn eql(_: @This(), a: Uid, b: Uid, _: usize) bool { unreachable; }
      };
    };

    /// The `std.Build.abi.fuzz.Slice` struct in `std.Build.abi.fuzz`.
    pub const Slice = struct {

      /// Field of `std.Build.abi.fuzz.Slice` with type `[*]const u8`.
      ptr: [*]const u8,

      /// Field of `std.Build.abi.fuzz.Slice` with type `usize`.
      len: usize,

      /// Call `std.Build.abi.fuzz.Slice.toSlice(s: Slice)`. The result type is `[]const u8`.
      pub fn toSlice(s: Slice) []const u8 { unreachable; }

      /// Call `std.Build.abi.fuzz.Slice.fromSlice(s: []const u8)`. The result type is `Slice`.
      pub fn fromSlice(s: []const u8) Slice { unreachable; }
    };

    /// The `std.Build.abi.fuzz.MutSlice` struct in `std.Build.abi.fuzz`.
    pub const MutSlice = struct {

      /// Field of `std.Build.abi.fuzz.MutSlice` with type `[*]u8`.
      ptr: [*]u8,

      /// Field of `std.Build.abi.fuzz.MutSlice` with type `usize`.
      len: usize,

      /// Call `std.Build.abi.fuzz.MutSlice.toSlice(s: MutSlice)`. The result type is `[]u8`.
      pub fn toSlice(s: MutSlice) []u8 { unreachable; }

      /// Call `std.Build.abi.fuzz.MutSlice.fromSlice(s: []u8)`. The result type is `MutSlice`.
      pub fn fromSlice(s: []u8) MutSlice { unreachable; }
    };

    /// The `std.Build.abi.fuzz.Weights` struct in `std.Build.abi.fuzz`.
    pub const Weights = struct {

      /// Field of `std.Build.abi.fuzz.Weights` with type `[*]const Weight`.
      ptr: [*]const Weight,

      /// Field of `std.Build.abi.fuzz.Weights` with type `usize`.
      len: usize,

      /// Call `std.Build.abi.fuzz.Weights.toSlice(s: Weights)`. The result type is `[]const Weight`.
      pub fn toSlice(s: Weights) []const Weight { unreachable; }

      /// Call `std.Build.abi.fuzz.Weights.fromSlice(s: []const Weight)`. The result type is `Weights`.
      pub fn fromSlice(s: []const Weight) Weights { unreachable; }
    };

    /// Increases the probability of values being selected by the fuzzer.
    ///
    /// `weight` applies to each value in the range (i.e. not evenly across
    /// the range) and must be nonzero.
    ///
    /// In a set of weights, the total weight must not exceed 2^64 and be
    /// nonzero.
    pub const Weight = struct {

      /// Inclusive
      min: u64,

      /// Inclusive
      max: u64,

      /// Field of `std.Build.abi.fuzz.Weight` with type `u64`.
      weight: u64,

      /// `inline` to propogate comptimeness
      pub fn value(T: type, x: T, weight: u64) Weight { unreachable; }

      /// `inline` to propogate comptimeness
      pub fn rangeAtMost(T: type, at_least: T, at_most: T, weight: u64) Weight { unreachable; }

      /// `inline` to propogate comptimeness
      pub fn rangeLessThan(T: type, at_least: T, less_than: T, weight: u64) Weight { unreachable; }
    };

    /// Use `std.Build.abi.fuzz.LimitKind` from `std.Build.abi.fuzz`. Defined as `enum(u8) { forever, iterations }`.
    pub const LimitKind = enum(u8) { forever, iterations };

    /// libfuzzer uses this and its usize is the one that counts. To match the ABI,
    /// make the ints be the size of the target used with libfuzzer.
    ///
    /// Trailing:
    /// * 1 bit per pc_addr, usize elements
    /// * pc_addr: usize for each pcs_len
    pub const SeenPcsHeader = struct {

      /// Field of `std.Build.abi.fuzz.SeenPcsHeader` with type `usize`.
      n_runs: usize,

      /// Field of `std.Build.abi.fuzz.SeenPcsHeader` with type `usize`.
      unique_runs: usize,

      /// Field of `std.Build.abi.fuzz.SeenPcsHeader` with type `usize`.
      pcs_len: usize,

      /// Used for comptime assertions. Provides a mechanism for strategically
      /// causing compile errors.
      pub const trailing = undefined;

      /// Call `std.Build.abi.fuzz.SeenPcsHeader.headerEnd(header: *const SeenPcsHeader)`. The result type is `[]const usize`.
      pub fn headerEnd(header: *const SeenPcsHeader) []const usize { unreachable; }

      /// Call `std.Build.abi.fuzz.SeenPcsHeader.seenBits(header: *const SeenPcsHeader)`. The result type is `[]const usize`.
      pub fn seenBits(header: *const SeenPcsHeader) []const usize { unreachable; }

      /// Call `std.Build.abi.fuzz.SeenPcsHeader.seenElemsLen(pcs_len: usize)`. The result type is `usize`.
      pub fn seenElemsLen(pcs_len: usize) usize { unreachable; }

      /// Call `std.Build.abi.fuzz.SeenPcsHeader.pcAddrs(header: *const SeenPcsHeader)`. The result type is `[]const usize`.
      pub fn pcAddrs(header: *const SeenPcsHeader) []const usize { unreachable; }
    };

    /// Fields are little-endian
    pub const MmapInputHeader = struct {

      /// Field of `std.Build.abi.fuzz.MmapInputHeader` with type `u32`.
      instance_id: u32,

      /// Field of `std.Build.abi.fuzz.MmapInputHeader` with type `u32`.
      test_i: u32,

      /// Field of `std.Build.abi.fuzz.MmapInputHeader` with type `u32`.
      len: u32,
    };

    /// WebSocket server->client.
    ///
    /// Sent once, when fuzzing starts, to indicate the available coverage data.
    ///
    /// Trailing:
    /// * std.debug.Coverage.String for each directories_len
    /// * std.debug.Coverage.File for each files_len
    /// * std.debug.Coverage.SourceLocation for each source_locations_len
    /// * u8 for each string_bytes_len
    pub const SourceIndexHeader = struct {

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `ToClientTag`. Defaults to `.fuzz_source_index`.
      tag: ToClientTag,

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `[3]u8`. Defaults to `@splat(0)`.
      _: [3]u8,

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `u32`.
      directories_len: u32,

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `u32`.
      files_len: u32,

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `u32`.
      source_locations_len: u32,

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `u32`.
      string_bytes_len: u32,

      /// When, according to the server, fuzzing started.
      start_timestamp: i64 align(4),

      /// Field of `std.Build.abi.fuzz.SourceIndexHeader` with type `u64 align(4)`.
      start_n_runs: u64 align(4),
    };

    /// WebSocket server->client.
    ///
    /// Sent whenever the set of covered source locations is updated.
    ///
    /// Trailing:
    /// * one bit per source_locations_len, contained in u64 elements
    pub const CoverageUpdateHeader = struct {

      /// Field of `std.Build.abi.fuzz.CoverageUpdateHeader` with type `ToClientTag`. Defaults to `.fuzz_coverage_update`.
      tag: ToClientTag,

      /// Field of `std.Build.abi.fuzz.CoverageUpdateHeader` with type `[7]u8`. Defaults to `@splat(0)`.
      _: [7]u8,

      /// Field of `std.Build.abi.fuzz.CoverageUpdateHeader` with type `u64`.
      n_runs: u64,

      /// Field of `std.Build.abi.fuzz.CoverageUpdateHeader` with type `u64`.
      unique_runs: u64,

      /// Use `std.Build.abi.fuzz.CoverageUpdateHeader.trailing` from `std.Build.abi.fuzz.CoverageUpdateHeader`. See `abi.zig` for the target-specific definition.
      pub const trailing = undefined;
    };

    /// WebSocket server->client.
    ///
    /// Sent whenever the set of entry points is updated.
    ///
    /// Trailing:
    /// * one u32 index of source_locations per locsLen()
    pub const EntryPointHeader = struct {

      /// Field of `std.Build.abi.fuzz.EntryPointHeader` with type `ToClientTag`. Defaults to `.fuzz_entry_points`.
      tag: ToClientTag,

      /// Field of `std.Build.abi.fuzz.EntryPointHeader` with type `[3]u8`.
      locs_len_raw: [3]u8,

      /// Call `std.Build.abi.fuzz.EntryPointHeader.locsLen(hdr: EntryPointHeader)`. The result type is `u24`.
      pub fn locsLen(hdr: EntryPointHeader) u24 { unreachable; }

      /// Call `std.Build.abi.fuzz.EntryPointHeader.init(locs_len: u24)`. The result type is `EntryPointHeader`.
      pub fn init(locs_len: u24) EntryPointHeader { unreachable; }
    };

    /// Sent by lib/fuzzer to test_runner to obtain information about the
    /// active memory mapped input file and cumulative stats about previous
    /// fuzzing runs.
    pub const Coverage = struct {

      /// Field of `std.Build.abi.fuzz.Coverage` with type `u64`.
      id: u64,

      /// Field of `std.Build.abi.fuzz.Coverage` with type `u64`.
      runs: u64,

      /// Field of `std.Build.abi.fuzz.Coverage` with type `u64`.
      unique: u64,

      /// Field of `std.Build.abi.fuzz.Coverage` with type `u64`.
      seen: u64,
    };
  };

  /// ABI bits specifically relating to the time report interface.
  pub const time_report = struct {

    /// WebSocket server->client.
    ///
    /// Sent after a `Step` finishes, providing the time taken to execute the step.
    pub const GenericResult = struct {

      /// Field of `std.Build.abi.time_report.GenericResult` with type `ToClientTag`. Defaults to `.time_report_generic_result`.
      tag: ToClientTag,

      /// Field of `std.Build.abi.time_report.GenericResult` with type `u32 align(1)`.
      step_idx: u32 align(1),

      /// Field of `std.Build.abi.time_report.GenericResult` with type `u64 align(1)`.
      ns_total: u64 align(1),
    };

    /// WebSocket server->client.
    ///
    /// Sent after a `Step.Compile` finishes, providing the step's time report.
    ///
    /// Trailing:
    /// * `llvm_pass_timings: [llvm_pass_timings_len]u8` (ASCII-encoded)
    /// * for each `files_len`:
    ///   * `name` (null-terminated UTF-8 string)
    /// * for each `decls_len`:
    ///   * `name` (null-terminated UTF-8 string)
    ///   * `file: u32` (index of file this decl is in)
    ///   * `sema_ns: u64` (nanoseconds spent semantically analyzing this decl)
    ///   * `codegen_ns: u64` (nanoseconds spent semantically analyzing this decl)
    ///   * `link_ns: u64` (nanoseconds spent semantically analyzing this decl)
    pub const CompileResult = struct {

      /// Field of `std.Build.abi.time_report.CompileResult` with type `ToClientTag`. Defaults to `.time_report_compile_result`.
      tag: ToClientTag,

      /// Field of `std.Build.abi.time_report.CompileResult` with type `u32 align(1)`.
      step_idx: u32 align(1),

      /// Field of `std.Build.abi.time_report.CompileResult` with type `Flags`.
      flags: Flags,

      /// Field of `std.Build.abi.time_report.CompileResult` with type `Stats align(1)`.
      stats: Stats align(1),

      /// Field of `std.Build.abi.time_report.CompileResult` with type `u64 align(1)`.
      ns_total: u64 align(1),

      /// Field of `std.Build.abi.time_report.CompileResult` with type `u32 align(1)`.
      llvm_pass_timings_len: u32 align(1),

      /// Field of `std.Build.abi.time_report.CompileResult` with type `u32 align(1)`.
      files_len: u32 align(1),

      /// Field of `std.Build.abi.time_report.CompileResult` with type `u32 align(1)`.
      decls_len: u32 align(1),

      /// The `std.Build.abi.time_report.CompileResult.Flags` struct in `std.Build.abi.time_report.CompileResult`.
      pub const Flags = struct {

        /// Field of `std.Build.abi.time_report.CompileResult.Flags` with type `bool`.
        use_llvm: bool,

        /// Field of `std.Build.abi.time_report.CompileResult.Flags` with type `u7`. Defaults to `0`.
        _: u7,
      };

      /// The `std.Build.abi.time_report.CompileResult.Stats` struct in `std.Build.abi.time_report.CompileResult`.
      pub const Stats = struct {

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u32`.
        n_reachable_files: u32,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u32`.
        n_imported_files: u32,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u32`.
        n_generic_instances: u32,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u32`.
        n_inline_calls: u32,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        cpu_ns_parse: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        cpu_ns_astgen: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        cpu_ns_sema: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        cpu_ns_codegen: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        cpu_ns_link: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        real_ns_files: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        real_ns_decls: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        real_ns_llvm_emit: u64,

        /// Field of `std.Build.abi.time_report.CompileResult.Stats` with type `u64`.
        real_ns_link_flush: u64,

        /// Use `std.Build.abi.time_report.CompileResult.Stats.init` from `std.Build.abi.time_report.CompileResult.Stats`. See `abi.zig` for the target-specific definition.
        pub const init: Stats = undefined;
      };
    };

    /// WebSocket server->client.
    ///
    /// Sent after a `Step.Run` for a Zig test executable finishes, providing the test's time report.
    ///
    /// Trailing:
    /// * for each `tests_len`:
    ///   * `test_ns: u64` (nanoseconds spent running this test)
    /// * for each `tests_len`:
    ///   * `name` (null-terminated UTF-8 string)
    pub const RunTestResult = struct {

      /// Field of `std.Build.abi.time_report.RunTestResult` with type `ToClientTag`. Defaults to `.time_report_run_test_result`.
      tag: ToClientTag,

      /// Field of `std.Build.abi.time_report.RunTestResult` with type `u32 align(1)`.
      step_idx: u32 align(1),

      /// Field of `std.Build.abi.time_report.RunTestResult` with type `u32 align(1)`.
      tests_len: u32 align(1),
    };
  };
};
