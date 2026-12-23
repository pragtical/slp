const std = @import("std");

/// This file implements the two TLS variants [1] used by ELF-based systems. Note that, in reality,
/// Variant I has two sub-variants.
///
/// It is important to understand that the term TCB (Thread Control Block) is overloaded here.
/// Official ABI documentation uses it simply to mean the ABI TCB, i.e. a small area of ABI-defined
/// data, usually one or two words (see the `AbiTcb` type below). People will also often use TCB to
/// refer to the libc TCB, which can be any size and contain anything. (One could even omit it!) We
/// refer to the latter as the Zig TCB; see the `ZigTcb` type below.
///
/// [1] https://www.akkadia.org/drepper/tls.pdf
pub const tls = struct {

  /// Use `std.os.linux.tls.area_desc` from `std.os.linux.tls`. Defined as `undefined`.
  pub var area_desc: AreaDesc = undefined;

  /// Call `std.os.linux.tls.setThreadPointer(addr: usize)`. The result type is `void`.
  pub fn setThreadPointer(addr: usize) void { unreachable; }

  /// Call `std.os.linux.tls.getThreadPointer()`. The result type is `usize`.
  pub fn getThreadPointer() usize { unreachable; }

  /// Initializes all the fields of the static TLS area and returns the computed architecture-specific
  /// value of the TP register.
  pub fn prepareArea(area: []u8) usize { unreachable; }

  /// Computes the layout of the static TLS area, allocates the area, initializes all of its fields,
  /// and assigns the architecture-specific value to the TP register.
  pub fn initStatic(phdrs: []elf.ElfN.Phdr) void { unreachable; }
};
