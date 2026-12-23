const std = @import("std");

/// Access `std.compress.lzma2` after `const std = @import("std");`.
pub const lzma2 = struct {

  /// An accumulating buffer for LZ sequences
  pub const AccumBuffer = struct {

    /// Buffer
    buf: ArrayList(u8),

    /// Buffer memory limit
    memlimit: usize,

    /// Total number of bytes sent through the buffer
    len: usize,

    /// Call `std.compress.lzma2.AccumBuffer.init(memlimit: usize)`. The result type is `AccumBuffer`.
    pub fn init(memlimit: usize) AccumBuffer { unreachable; }

    /// Call `std.compress.lzma2.AccumBuffer.appendByte(self: *AccumBuffer, allocator: Allocator, byte: u8)`. The result type is `!void`.
    pub fn appendByte(self: *AccumBuffer, allocator: Allocator, byte: u8) !void { unreachable; }

    /// Reset the internal dictionary
    pub fn reset(self: *AccumBuffer, writer: *Writer) !void { unreachable; }

    /// Retrieve the last byte or return a default
    pub fn lastOr(self: AccumBuffer, lit: u8) u8 { unreachable; }

    /// Retrieve the n-th last byte
    pub fn lastN(self: AccumBuffer, dist: usize) !u8 { unreachable; }

    /// Append a literal
    pub fn appendLiteral(self: *AccumBuffer, allocator: Allocator, lit: u8, writer: *Writer) !void { unreachable; }

    /// Fetch an LZ sequence (length, distance) from inside the buffer
    pub fn appendLz(self: *AccumBuffer, allocator: Allocator, len: usize, dist: usize, writer: *Writer) !void { unreachable; }

    /// Call `std.compress.lzma2.AccumBuffer.finish(self: *AccumBuffer, writer: *Writer)`. The result type is `!void`.
    pub fn finish(self: *AccumBuffer, writer: *Writer) !void { unreachable; }

    /// Call `std.compress.lzma2.AccumBuffer.deinit(self: *AccumBuffer, allocator: Allocator)`. The result type is `void`.
    pub fn deinit(self: *AccumBuffer, allocator: Allocator) void { unreachable; }
  };

  /// The `std.compress.lzma2.Decode` struct in `std.compress.lzma2`.
  pub const Decode = struct {

    /// Field of `std.compress.lzma2.Decode` with type `lzma.Decode`.
    lzma_decode: lzma.Decode,

    /// Call `std.compress.lzma2.Decode.init(gpa: Allocator)`. The result type is `!Decode`.
    pub fn init(gpa: Allocator) !Decode { unreachable; }

    /// Call `std.compress.lzma2.Decode.deinit(self: *Decode, gpa: Allocator)`. The result type is `void`.
    pub fn deinit(self: *Decode, gpa: Allocator) void { unreachable; }

    /// Returns how many compressed bytes were consumed.
    pub fn decompress(d: *Decode, reader: *Reader, allocating: *Writer.Allocating) !u64 { unreachable; }
  };
};
