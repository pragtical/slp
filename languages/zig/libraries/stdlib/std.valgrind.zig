const std = @import("std");

/// Access `std.valgrind` after `const std = @import("std");`.
pub const valgrind = struct {

  /// Call `std.valgrind.doClientRequest(default: usize, request: usize, a1: usize, a2: usize, a3: usize, a4: usize, a5: usize)`. The result type is `usize`.
  pub fn doClientRequest(default: usize, request: usize, a1: usize, a2: usize, a3: usize, a4: usize, a5: usize) usize { unreachable; }

  /// The `std.valgrind.ClientRequest` enum in `std.valgrind`.
  pub const ClientRequest = enum {

    /// Use `.RunningOnValgrind` when a `std.valgrind.ClientRequest` value is expected.
    RunningOnValgrind,

    /// Use `.DiscardTranslations` when a `std.valgrind.ClientRequest` value is expected.
    DiscardTranslations,

    /// Use `.ClientCall0` when a `std.valgrind.ClientRequest` value is expected.
    ClientCall0,

    /// Use `.ClientCall1` when a `std.valgrind.ClientRequest` value is expected.
    ClientCall1,

    /// Use `.ClientCall2` when a `std.valgrind.ClientRequest` value is expected.
    ClientCall2,

    /// Use `.ClientCall3` when a `std.valgrind.ClientRequest` value is expected.
    ClientCall3,

    /// Use `.CountErrors` when a `std.valgrind.ClientRequest` value is expected.
    CountErrors,

    /// Use `.GdbMonitorCommand` when a `std.valgrind.ClientRequest` value is expected.
    GdbMonitorCommand,

    /// Use `.MalloclikeBlock` when a `std.valgrind.ClientRequest` value is expected.
    MalloclikeBlock,

    /// Use `.ResizeinplaceBlock` when a `std.valgrind.ClientRequest` value is expected.
    ResizeinplaceBlock,

    /// Use `.FreelikeBlock` when a `std.valgrind.ClientRequest` value is expected.
    FreelikeBlock,

    /// Use `.CreateMempool` when a `std.valgrind.ClientRequest` value is expected.
    CreateMempool,

    /// Use `.DestroyMempool` when a `std.valgrind.ClientRequest` value is expected.
    DestroyMempool,

    /// Use `.MempoolAlloc` when a `std.valgrind.ClientRequest` value is expected.
    MempoolAlloc,

    /// Use `.MempoolFree` when a `std.valgrind.ClientRequest` value is expected.
    MempoolFree,

    /// Use `.MempoolTrim` when a `std.valgrind.ClientRequest` value is expected.
    MempoolTrim,

    /// Use `.MoveMempool` when a `std.valgrind.ClientRequest` value is expected.
    MoveMempool,

    /// Use `.MempoolChange` when a `std.valgrind.ClientRequest` value is expected.
    MempoolChange,

    /// Use `.MempoolExists` when a `std.valgrind.ClientRequest` value is expected.
    MempoolExists,

    /// Use `.Printf` when a `std.valgrind.ClientRequest` value is expected.
    Printf,

    /// Use `.PrintfBacktrace` when a `std.valgrind.ClientRequest` value is expected.
    PrintfBacktrace,

    /// Use `.PrintfValistByRef` when a `std.valgrind.ClientRequest` value is expected.
    PrintfValistByRef,

    /// Use `.PrintfBacktraceValistByRef` when a `std.valgrind.ClientRequest` value is expected.
    PrintfBacktraceValistByRef,

    /// Use `.StackRegister` when a `std.valgrind.ClientRequest` value is expected.
    StackRegister,

    /// Use `.StackDeregister` when a `std.valgrind.ClientRequest` value is expected.
    StackDeregister,

    /// Use `.StackChange` when a `std.valgrind.ClientRequest` value is expected.
    StackChange,

    /// Use `.LoadPdbDebuginfo` when a `std.valgrind.ClientRequest` value is expected.
    LoadPdbDebuginfo,

    /// Use `.MapIpToSrcloc` when a `std.valgrind.ClientRequest` value is expected.
    MapIpToSrcloc,

    /// Use `.ChangeErrDisablement` when a `std.valgrind.ClientRequest` value is expected.
    ChangeErrDisablement,

    /// Use `.VexInitForIri` when a `std.valgrind.ClientRequest` value is expected.
    VexInitForIri,

    /// Use `.InnerThreads` when a `std.valgrind.ClientRequest` value is expected.
    InnerThreads,
  };

  /// Call `std.valgrind.ToolBase(base: [2]u8)`. The result type is `u32`.
  pub fn ToolBase(base: [2]u8) u32 { unreachable; }

  /// Call `std.valgrind.IsTool(base: [2]u8, code: usize)`. The result type is `bool`.
  pub fn IsTool(base: [2]u8, code: usize) bool { unreachable; }

  /// Returns the number of Valgrinds this code is running under.  That
  /// is, 0 if running natively, 1 if running under Valgrind, 2 if
  /// running under Valgrind which is running under another Valgrind,
  /// etc.
  pub fn runningOnValgrind() usize { unreachable; }

  /// Discard translation of code in the slice qzz.  Useful if you are debugging
  /// a JITter or some such, since it provides a way to make sure valgrind will
  /// retranslate the invalidated area.  Returns no value.
  pub fn discardTranslations(qzz: []const u8) void { unreachable; }

  /// Call `std.valgrind.innerThreads(qzz: [*]u8)`. The result type is `void`.
  pub fn innerThreads(qzz: [*]u8) void { unreachable; }

  /// Call `std.valgrind.nonSimdCall0(func: fn (usize) usize)`. The result type is `usize`.
  pub fn nonSimdCall0(func: fn (usize) usize) usize { unreachable; }

  /// Call `std.valgrind.nonSimdCall1(func: fn (usize, usize) usize, a1: usize)`. The result type is `usize`.
  pub fn nonSimdCall1(func: fn (usize, usize) usize, a1: usize) usize { unreachable; }

  /// Call `std.valgrind.nonSimdCall2(func: fn (usize, usize, usize) usize, a1: usize, a2: usize)`. The result type is `usize`.
  pub fn nonSimdCall2(func: fn (usize, usize, usize) usize, a1: usize, a2: usize) usize { unreachable; }

  /// Call `std.valgrind.nonSimdCall3(func: fn (usize, usize, usize, usize) usize, a1: usize, a2: usize, a3: usize)`. The result type is `usize`.
  pub fn nonSimdCall3(func: fn (usize, usize, usize, usize) usize, a1: usize, a2: usize, a3: usize) usize { unreachable; }

  /// Counts the number of errors that have been recorded by a tool.  Nb:
  /// the tool must record the errors with VG_(maybe_record_error)() or
  /// VG_(unique_error)() for them to be counted.
  pub fn countErrors() usize { unreachable; }

  /// Call `std.valgrind.mallocLikeBlock(mem: []u8, rzB: usize, is_zeroed: bool)`. The result type is `void`.
  pub fn mallocLikeBlock(mem: []u8, rzB: usize, is_zeroed: bool) void { unreachable; }

  /// Call `std.valgrind.resizeInPlaceBlock(oldmem: []u8, newsize: usize, rzB: usize)`. The result type is `void`.
  pub fn resizeInPlaceBlock(oldmem: []u8, newsize: usize, rzB: usize) void { unreachable; }

  /// Call `std.valgrind.freeLikeBlock(addr: [*]u8, rzB: usize)`. The result type is `void`.
  pub fn freeLikeBlock(addr: [*]u8, rzB: usize) void { unreachable; }

  /// Create a memory pool.
  pub const MempoolFlags = struct {

    /// Use `std.valgrind.MempoolFlags.AutoFree` from `std.valgrind.MempoolFlags`. Defined as `1`.
    pub const AutoFree = 1;

    /// Use `std.valgrind.MempoolFlags.MetaPool` from `std.valgrind.MempoolFlags`. Defined as `2`.
    pub const MetaPool = 2;
  };

  /// Call `std.valgrind.createMempool(pool: [*]u8, rzB: usize, is_zeroed: bool, flags: usize)`. The result type is `void`.
  pub fn createMempool(pool: [*]u8, rzB: usize, is_zeroed: bool, flags: usize) void { unreachable; }

  /// Destroy a memory pool.
  pub fn destroyMempool(pool: [*]u8) void { unreachable; }

  /// Associate a piece of memory with a memory pool.
  pub fn mempoolAlloc(pool: [*]u8, mem: []u8) void { unreachable; }

  /// Disassociate a piece of memory from a memory pool.
  pub fn mempoolFree(pool: [*]u8, addr: [*]u8) void { unreachable; }

  /// Disassociate any pieces outside a particular range.
  pub fn mempoolTrim(pool: [*]u8, mem: []u8) void { unreachable; }

  /// Resize and/or move a piece associated with a memory pool.
  pub fn moveMempool(poolA: [*]u8, poolB: [*]u8) void { unreachable; }

  /// Resize and/or move a piece associated with a memory pool.
  pub fn mempoolChange(pool: [*]u8, addrA: [*]u8, mem: []u8) void { unreachable; }

  /// Return if a mempool exists.
  pub fn mempoolExists(pool: [*]u8) bool { unreachable; }

  /// Mark a piece of memory as being a stack. Returns a stack id.
  /// start is the lowest addressable stack byte, end is the highest
  /// addressable stack byte.
  pub fn stackRegister(stack: []u8) usize { unreachable; }

  /// Unmark the piece of memory associated with a stack id as being a stack.
  pub fn stackDeregister(id: usize) void { unreachable; }

  /// Change the start and end address of the stack id.
  /// start is the new lowest addressable stack byte, end is the new highest
  /// addressable stack byte.
  pub fn stackChange(id: usize, newstack: []u8) void { unreachable; }

  /// Map a code address to a source file name and line number.  buf64
  /// must point to a 64-byte buffer in the caller's address space. The
  /// result will be dumped in there and is guaranteed to be zero
  /// terminated.  If no info is found, the first byte is set to zero.
  pub fn mapIpToSrcloc(addr: *const u8, buf64: [64]u8) usize { unreachable; }

  /// Disable error reporting for this thread.  Behaves in a stack like
  /// way, so you can safely call this multiple times provided that
  /// enableErrorReporting() is called the same number of times
  /// to re-enable reporting.  The first call of this macro disables
  /// reporting.  Subsequent calls have no effect except to increase the
  /// number of enableErrorReporting() calls needed to re-enable
  /// reporting.  Child threads do not inherit this setting from their
  /// parents -- they are always created with reporting enabled.
  pub fn disableErrorReporting() void { unreachable; }

  /// Re-enable error reporting. (see disableErrorReporting())
  pub fn enableErrorReporting() void { unreachable; }

  /// Execute a monitor command from the client program.
  /// If a connection is opened with GDB, the output will be sent
  /// according to the output mode set for vgdb.
  /// If no connection is opened, output will go to the log output.
  /// Returns 1 if command not recognised, 0 otherwise.
  pub fn monitorCommand(command: [*]u8) bool { unreachable; }
};
