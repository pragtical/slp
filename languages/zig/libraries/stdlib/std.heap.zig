const std = @import("std");

/// Access `std.heap` after `const std = @import("std");`.
pub const heap = struct {

  /// Use `std.heap.WasmAllocator` from `std.heap`. Defined as `if (builtin.single_threaded) BrkAllocator else @compileError("unimplemented")`.
  pub const WasmAllocator = if (builtin.single_threaded) BrkAllocator else @compileError("unimplemented");

  /// Deprecated; use `SafeAllocator.Options`.
  pub const DebugAllocatorConfig = @import("heap/debug_allocator.zig").Config;

  /// Deprecated; use `SafeAllocator`.
  pub const DebugAllocator = @import("heap/debug_allocator.zig").DebugAllocator;

  /// Deprecated.
  pub const Check = enum { ok, leak };

  /// A memory pool that can allocate objects of a single type very quickly.
  /// Use this when you need to allocate a lot of objects of the same type,
  /// because it outperforms general purpose allocators.
  /// Functions that potentially allocate memory accept an `Allocator` parameter.
  pub fn MemoryPool(comptime Item: type) type { unreachable; }

  /// comptime-known minimum page size of the target.
  ///
  /// All pointers from `mmap` or `NtAllocateVirtualMemory` are aligned to at least
  /// `page_size_min`, but their actual alignment may be bigger.
  ///
  /// This value can be overridden via `std.options.page_size_min`.
  ///
  /// On many systems, the actual page size can only be determined at runtime
  /// with `pageSize`.
  pub const page_size_min: usize = std.options.page_size_min orelse (page_size_min_default orelse @compileError(@tagName(builtin.cpu.arch) ++ "-" ++ @tagName(builtin.os.tag) ++ " has unknown page_size_min; populate std.options.page_size_min"));

  /// comptime-known maximum page size of the target.
  ///
  /// Targeting a system with a larger page size may require overriding
  /// `std.options.page_size_max`, as well as providing a corresponding linker
  /// option.
  ///
  /// The actual page size can only be determined at runtime with `pageSize`.
  pub const page_size_max: usize = undefined;

  /// If the page size is comptime-known, return value is comptime.
  /// Otherwise, calls `std.options.queryPageSize` which by default queries the
  /// host operating system at runtime.
  pub fn pageSize() usize { unreachable; }

  /// The default implementation of `std.options.queryPageSize`.
  /// Asserts that the page size is within `page_size_min` and `page_size_max`
  pub fn defaultQueryPageSize() usize { unreachable; }

  /// A wrapper around the C memory allocation API which supports the full `Allocator`
  /// interface, including arbitrary alignment. Simple `malloc` calls are used when
  /// possible, but large requested alignments may require larger buffers in order to
  /// satisfy the request. As well as `malloc`, `realloc`, and `free`, the extension
  /// functions `malloc_usable_size` and `posix_memalign` are used when available.
  pub const c_allocator: Allocator = undefined;

  /// On operating systems that support memory mapping, this allocator makes a
  /// syscall directly for every allocation and free.
  ///
  /// Otherwise, it falls back to the preferred singleton for the target.
  ///
  /// Thread-safe.
  pub const page_allocator: Allocator = undefined;

  /// Use `std.heap.smp_allocator` from `std.heap`. See `heap.zig` for the target-specific definition.
  pub const smp_allocator: Allocator = undefined;

  /// This allocator is fast, small, and specific to WebAssembly.
  pub const wasm_allocator: Allocator = undefined;

  /// Supports single-threaded WebAssembly and Linux.
  pub const brk_allocator: Allocator = undefined;

  /// This one should not try alignments that exceed what C malloc can handle.
  pub fn testAllocator(base_allocator: mem.Allocator) !void { unreachable; }

  /// Call `std.heap.testAllocatorAligned(base_allocator: mem.Allocator)`. The result type is `!void`.
  pub fn testAllocatorAligned(base_allocator: mem.Allocator) !void { unreachable; }

  /// Call `std.heap.testAllocatorLargeAlignment(base_allocator: mem.Allocator)`. The result type is `!void`.
  pub fn testAllocatorLargeAlignment(base_allocator: mem.Allocator) !void { unreachable; }

  /// Call `std.heap.testAllocatorAlignedShrink(base_allocator: mem.Allocator)`. The result type is `!void`.
  pub fn testAllocatorAlignedShrink(base_allocator: mem.Allocator) !void { unreachable; }
};
