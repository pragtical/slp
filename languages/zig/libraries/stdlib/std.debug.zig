const std = @import("std");

/// Diagnostic output, assertions and stack traces. Use `std.debug.print` for messages intended for standard error.
pub const debug = struct {

  /// This type abstracts the target-specific implementation of accessing this process' own debug
  /// information behind a generic interface which supports looking up source locations associated
  /// with addresses, as well as unwinding the stack where a safe mechanism to do so exists.
  ///
  /// The Zig Standard Library provides default implementations of `SelfInfo` for common targets, but
  /// the implementation can be overriden by exposing `root.debug.SelfInfo`. Setting `SelfInfo` to
  /// `void` indicates that the `SelfInfo` API is not supported.
  ///
  /// This type must expose the following declarations:
  ///
  /// ```
  /// pub const init: SelfInfo;
  /// pub fn deinit(si: *SelfInfo, io: Io) void;
  ///
  /// /// Appends the symbols for the instruction at `address` to `symbols`.
  /// pub fn getSymbols(si: *SelfInfo, io: Io, symbol_allocator: Allocator, text_arena: Allocator, address: usize, include_inline_callers: bool, symbols: *std.ArrayList(Symbol)) SelfInfoError!void;
  /// /// Returns a name for the "module" (e.g. shared library or executable image) containing `address`.
  /// pub fn getModuleName(si: *SelfInfo, io: Io, address: usize) SelfInfoError![]const u8;
  /// pub fn getModuleSlide(si: *SelfInfo, io: Io, address: usize) SelfInfoError!usize;
  ///
  /// /// Whether a reliable stack unwinding strategy, such as DWARF unwinding, is available.
  /// pub const can_unwind: bool;
  /// /// Only required if `can_unwind == true`.
  /// pub const UnwindContext = struct {
  ///     /// An address representing the instruction pointer in the last frame.
  ///     pc: usize,
  ///
  ///     pub fn init(ctx: *cpu_context.Native) Allocator.Error!UnwindContext;
  ///     pub fn deinit(ctx: *UnwindContext) void;
  ///     /// Returns the frame pointer associated with the last unwound stack frame.
  ///     /// If the frame pointer is unknown, 0 may be returned instead.
  ///     pub fn getFp(uc: *UnwindContext) usize;
  /// };
  /// /// Only required if `can_unwind == true`. Unwinds a single stack frame, returning the frame's
  /// /// return address, or 0 if the end of the stack has been reached.
  /// pub fn unwindFrame(si: *SelfInfo, io: Io, context: *UnwindContext) SelfInfoError!usize;
  /// ```
  pub const SelfInfo = undefined;

  /// Returns the default `SelfInfo` for the given `os` and `arch`.
  pub fn TargetInfo(os: std.Target.Os.Tag, arch: std.Target.Cpu.Arch) type { unreachable; }

  /// Use `std.debug.SelfInfoError` from `std.debug`. See `debug.zig` for the target-specific definition.
  pub const SelfInfoError = undefined;

  /// A fully-featured panic handler namespace which lowers all panics to calls to `panicFn`.
  /// Safety panics will use formatted printing to provide a meaningful error message.
  /// The signature of `panicFn` should match that of `defaultPanic`.
  pub fn FullPanic(comptime panicFn: fn ([]const u8, ?usize) noreturn) type { unreachable; }

  /// Unresolved source locations can be represented with a single `usize` that
  /// corresponds to a virtual memory address of the program counter. Combined
  /// with debug information, those values can be converted into a resolved
  /// source location, including file, line, and column.
  pub const SourceLocation = struct {

    /// Field of `std.debug.SourceLocation` with type `u64`.
    line: u64,

    /// Field of `std.debug.SourceLocation` with type `u64`.
    column: u64,

    /// Field of `std.debug.SourceLocation` with type `[]const u8`.
    file_name: []const u8,

    /// Use `std.debug.SourceLocation.invalid` from `std.debug.SourceLocation`. See `debug.zig` for the target-specific definition.
    pub const invalid: SourceLocation = undefined;
  };

  /// The `std.debug.Symbol` struct in `std.debug`.
  pub const Symbol = struct {

    /// Field of `std.debug.Symbol` with type `?[]const u8`.
    name: ?[]const u8,

    /// Field of `std.debug.Symbol` with type `?[]const u8`.
    compile_unit_name: ?[]const u8,

    /// Field of `std.debug.Symbol` with type `?SourceLocation`.
    source_location: ?SourceLocation,

    /// Use `std.debug.Symbol.unknown` from `std.debug.Symbol`. See `debug.zig` for the target-specific definition.
    pub const unknown: Symbol = undefined;
  };

  /// Deprecated in favor of `std.lang.Optimize.runtimeSafety`, to be removed after 0.18.0
  ///
  /// Returns whether the standard library has safety checks enabled. Callsites
  /// likely would rather know whether their own module's optimization mode
  /// (found via `@import("builtin").optimize`) has safety checks enabled.
  pub const runtime_safety = builtin.mode.runtimeSafety();

  /// Whether we can unwind the stack on this target, allowing capturing and/or printing the current
  /// stack trace. It is still legal to call `captureCurrentStackTrace`, `writeCurrentStackTrace`, and
  /// `dumpCurrentStackTrace` if this is `false`; it will just print an error / capture an empty
  /// trace due to missing functionality. This value is just intended as a heuristic to avoid
  /// pointless work e.g. capturing always-empty stack traces.
  pub const sys_can_stack_trace = undefined;

  /// Allows the caller to freely write to stderr until `unlockStderr` is called.
  ///
  /// During the lock, any `std.Progress` information is cleared from the terminal.
  ///
  /// The lock is recursive, so it is valid for the same thread to call
  /// `lockStderr` multiple times, allowing the panic handler to safely
  /// dump the stack trace and panic message even if the mutex was held at the
  /// panic site.
  ///
  /// The returned `Writer` does not need to be manually flushed: flushing is
  /// performed automatically when the matching `unlockStderr` call occurs.
  ///
  /// This is a low-level debugging primitive that bypasses the `Io` interface,
  /// writing directly to stderr using the most basic syscalls available. This
  /// function does not switch threads, switch stacks, or suspend.
  ///
  /// Alternatively, use the higher-level `Io.lockStderr` to integrate with the
  /// application's chosen `Io` implementation.
  pub fn lockStderr(buffer: []u8) Io.LockedStderr { unreachable; }

  /// Release the standard-error lock after synchronized diagnostic output. Pair with the corresponding lock operation.
  pub fn unlockStderr() void { unreachable; }

  /// Writes to stderr, ignoring errors.
  ///
  /// This is a low-level debugging primitive that bypasses the `Io` interface,
  /// writing directly to stderr using the most basic syscalls available. This
  /// function does not switch threads, switch stacks, or suspend.
  ///
  /// Uses a 64-byte buffer for formatted printing which is flushed before this
  /// function returns.
  ///
  /// Alternatively, use the higher-level `std.log` or `Io.lockStderr` to
  /// integrate with the application's chosen `Io` implementation.
  pub fn print(comptime fmt: []const u8, args: anytype) void { unreachable; }

  /// Marked `inline` to propagate a comptime-known error to callers.
  pub fn getSelfDebugInfo() !*SelfInfo { unreachable; }

  /// Tries to print a hexadecimal view of the bytes, unbuffered, and ignores any error returned.
  /// Obtains the stderr mutex while dumping.
  pub fn dumpHex(bytes: []const u8) void { unreachable; }

  /// Prints a hexadecimal view of the bytes, returning any error that occurs.
  pub fn dumpHexFallible(t: Io.Terminal, bytes: []const u8) !void { unreachable; }

  /// The pointer through which a `cpu_context.Native` is received from callers of stack tracing logic.
  pub const CpuContextPtr = if (cpu_context.Native == noreturn) noreturn else *const cpu_context.Native;

  /// Invokes detectable illegal behavior when `ok` is `false`.
  ///
  /// In debug and safe modes, calls to this function are always
  /// generated, and the `unreachable` statement triggers a panic.
  ///
  /// In fast and small modes, calls to this function are optimized
  /// away, and in fact the optimizer is able to use the assertion in its
  /// heuristics.
  ///
  /// Inside a test block, it is best to use the `testing` module rather than
  /// this function, because this function may not detect a test failure in
  /// fast and small mode. Outside of a test block, this assert
  /// function is the correct function to use.
  pub fn assert(ok: bool) void { unreachable; }

  /// Invokes detectable illegal behavior when the provided slice is not mapped
  /// or lacks read permissions.
  pub fn assertReadable(slice: []const volatile u8) void { unreachable; }

  /// Invokes detectable illegal behavior when the provided array is not aligned
  /// to the provided amount.
  pub fn assertAligned(ptr: anytype, comptime alignment: std.mem.Alignment) void { unreachable; }

  /// Equivalent to `@panic` but with a formatted message.
  pub fn panic(comptime format: []const u8, args: anytype) noreturn { unreachable; }

  /// Equivalent to `@panic` but with a formatted message and an explicitly provided return address
  /// which will be the first address in the stack trace.
  pub fn panicExtra(ret_addr: ?usize, comptime format: []const u8, args: anytype) noreturn { unreachable; }

  /// Dumps a stack trace to standard error, then aborts.
  pub fn defaultPanic(msg: []const u8, first_trace_addr: ?usize) noreturn { unreachable; }

  /// The `std.debug.StackTrace` struct in `std.debug`.
  pub const StackTrace = struct {

    /// Each element is the "return address" of a function call, meaning the instruction address
    /// which control flow will return to when the function returns.
    ///
    /// The first slice element corresponds to the innermost stack frame, and the last element to
    /// the outermost.
    ///
    /// Inlined function calls do not have meaningful return addresses and are therefore not
    /// included in this slice. Instead, when printing the stack trace, the source locations of
    /// inline calls should be read from debug information and the corresponding "inline frames"
    /// printed in the appropriate locations.
    return_addresses: []usize,

    /// Indicates whether any stack frames were omitted from `return_addresses`.
    skipped: SkippedAddresses,
  };

  /// Indicates how many addresses were skipped in a trace.
  pub const SkippedAddresses = enum {

    /// No addresses were omitted: `return_addresses` contains all stack frames, including the
    /// outermost.
    none,

    /// It is not known whether any frames were omitted.
    unknown,
  };

  /// The `std.debug.StackUnwindOptions` struct in `std.debug`.
  pub const StackUnwindOptions = struct {

    /// If not `null`, we will ignore all frames up until this return address. This is typically
    /// used to omit intermediate handling code (for instance, a panic handler and its machinery)
    /// from stack traces.
    first_address: ?usize,

    /// If not `null`, we will unwind from this `cpu_context.Native` instead of the current top of
    /// the stack. The main use case here is printing stack traces from signal handlers, where the
    /// kernel provides a `*const cpu_context.Native` of the state before the signal.
    context: ?CpuContextPtr,

    /// If `true`, stack unwinding strategies which may cause crashes are used as a last resort.
    /// If `false`, only known-safe mechanisms will be attempted.
    allow_unsafe_unwind: bool,
  };

  /// Capture and return the current stack trace. The returned `StackTrace` stores its addresses in
  /// the given buffer, so `addr_buf` must have a lifetime at least equal to the `StackTrace`.
  ///
  /// See `writeCurrentStackTrace` to immediately print the trace instead of capturing it.
  pub fn captureCurrentStackTrace(options: StackUnwindOptions, addr_buf: []usize) StackTrace { unreachable; }

  /// Write the current stack trace to `writer`, annotated with source locations.
  ///
  /// See `captureCurrentStackTrace` to capture the trace addresses into a buffer instead of printing.
  pub fn writeCurrentStackTrace(options: StackUnwindOptions, t: Io.Terminal) Writer.Error!void { unreachable; }

  /// A thin wrapper around `writeCurrentStackTrace` which writes to stderr and ignores write errors.
  pub fn dumpCurrentStackTrace(options: StackUnwindOptions) void { unreachable; }

  /// The `std.debug.FormatStackTrace` struct in `std.debug`.
  pub const FormatStackTrace = struct {

    /// Field of `std.debug.FormatStackTrace` with type `StackTrace`.
    stack_trace: StackTrace,

    /// Field of `std.debug.FormatStackTrace` with type `Io.Terminal.Mode`. Defaults to `.no_color`.
    terminal_mode: Io.Terminal.Mode,

    /// Call `std.debug.FormatStackTrace.format(fst: FormatStackTrace, writer: *Writer)`. The result type is `Writer.Error!void`.
    pub fn format(fst: FormatStackTrace, writer: *Writer) Writer.Error!void { unreachable; }
  };

  /// Write a previously captured error return trace to `writer`, annotated with source locations.
  pub fn writeErrorReturnTrace(et: *const std.builtin.StackTrace, t: Io.Terminal) Writer.Error!void { unreachable; }

  /// Write a previously captured stack trace to `writer`, annotated with source locations.
  pub fn writeStackTrace(st: *const StackTrace, t: Io.Terminal) Writer.Error!void { unreachable; }

  /// A thin wrapper around `writeStackTrace` which writes to stderr and ignores write errors.
  pub fn dumpStackTrace(st: *const StackTrace) void { unreachable; }

  /// A thin wrapper around `writeErrorReturnTrace` which writes to stderr and ignores write errors.
  pub fn dumpErrorReturnTrace(et: *const std.builtin.StackTrace) void { unreachable; }

  /// Some platforms use pointer authentication: the upper bits of instruction pointers contain a
  /// signature. This function clears those signature bits to make the pointer directly usable.
  pub fn stripInstructionPtrAuthCode(ptr: usize) usize { unreachable; }

  /// The returned allocator should be thread-safe if the compilation is multi-threaded, because
  /// multiple threads could capture and/or print stack traces simultaneously.
  pub fn getDebugInfoAllocator() Allocator { unreachable; }

  /// Whether or not the current target can print useful debug information when a segfault occurs.
  pub const have_segfault_handling_support = undefined;

  /// Use `std.debug.default_enable_segfault_handler` from `std.debug`. Defined as `runtime_safety and have_segfault_handling_support`.
  pub const default_enable_segfault_handler = runtime_safety and have_segfault_handling_support;

  /// Install fault reporting when it is enabled and supported by the current target.
  pub fn maybeEnableSegfaultHandler() void { unreachable; }

  /// Apply the requested signal action to fault signals handled by the debug runtime.
  pub fn updateSegfaultHandler(act: ?*const posix.Sigaction) void { unreachable; }

  /// Attaches a global handler for several signals which, when triggered, prints output to stderr
  /// similar to the default panic handler, with a message containing the type of signal and a stack
  /// trace if possible. This implementation does not just call the panic handler, because unwinding
  /// the stack (for a stack trace) when a signal is received requires special target-specific logic.
  ///
  /// On POSIX targets, the signal handler is configured to use the alternative signal stack. Such a
  /// stack is configured by the Zig Standard Library if `std.options.signal_stack_size` is set.
  ///
  /// The signals for which a handler is installed are:
  /// * SIGSEGV (segmentation fault)
  /// * SIGILL (illegal instruction)
  /// * SIGBUS (bus error)
  /// * SIGFPE (arithmetic exception)
  pub fn attachSegfaultHandler() void { unreachable; }

  /// Report a fault using the signal name, optional address and available CPU context.
  pub fn defaultHandleSegfault(addr: ?usize, name: []const u8, opt_ctx: ?CpuContextPtr) noreturn { unreachable; }

  /// Print the supplied prefix and the current stack address for low-level diagnostics.
  pub fn dumpStackPointerAddr(prefix: []const u8) void { unreachable; }

  /// This API helps you track where a value originated and where it was mutated,
  /// or any other points of interest.
  /// In debug mode, it adds a small size penalty (104 bytes on 64-bit architectures)
  /// to the aggregate that you add it to.
  /// In release mode, it is size 0 and all methods are no-ops.
  /// This is a pre-made type with default settings.
  /// For more advanced usage, see `ConfigurableTrace`.
  pub const Trace = ConfigurableTrace(2, 4, builtin.mode == .debug);

  /// Construct a trace recorder type with compile-time limits on retained entries and stack frames. Disable capture through the final flag.
  pub fn ConfigurableTrace(comptime size: usize, comptime stack_frame_count: usize, comptime is_enabled: bool) type { unreachable; }

  /// The `std.debug.SafetyLock` struct in `std.debug`.
  pub const SafetyLock = struct {

    /// Field of `std.debug.SafetyLock` with type `State`. Defaults to `if (runtime_safety) .unlocked else .unknown`.
    state: State,

    /// The `std.debug.SafetyLock.State` enum in `std.debug.SafetyLock`.
    pub const State = enum {

      /// Use `.unlocked` when a `std.debug.SafetyLock.State` value is expected.
      unlocked,

      /// Use `.exclusive` when a `std.debug.SafetyLock.State` value is expected.
      exclusive,
    };

    /// Exclusive. Use when mutating data.
    pub fn lock(l: *SafetyLock) void { unreachable; }

    /// Call `std.debug.SafetyLock.unlock(l: *SafetyLock)`. The result type is `void`.
    pub fn unlock(l: *SafetyLock) void { unreachable; }

    /// Use when consuming data in a read-only manner.
    pub fn lockShared(l: *SafetyLock) void { unreachable; }

    /// Call `std.debug.SafetyLock.unlockShared(l: *SafetyLock)`. The result type is `void`.
    pub fn unlockShared(l: *SafetyLock) void { unreachable; }

    /// Call `std.debug.SafetyLock.assertUnlocked(l: SafetyLock)`. The result type is `void`.
    pub fn assertUnlocked(l: SafetyLock) void { unreachable; }

    /// Call `std.debug.SafetyLock.assertLocked(l: SafetyLock)`. The result type is `void`.
    pub fn assertLocked(l: SafetyLock) void { unreachable; }

    /// Call `std.debug.SafetyLock.assertLockedShared(l: SafetyLock)`. The result type is `void`.
    pub fn assertLockedShared(l: SafetyLock) void { unreachable; }
  };

  /// Detect whether the program is being executed in the Valgrind virtual machine.
  ///
  /// When Valgrind integrations are disabled, this returns comptime-known false.
  /// Otherwise, the result is runtime-known.
  pub fn inValgrind() bool { unreachable; }
};
