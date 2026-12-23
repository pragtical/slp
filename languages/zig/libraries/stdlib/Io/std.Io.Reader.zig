const std = @import("std");

/// Access `std.Io.Reader` after `const std = @import("std");`.
pub const Reader = struct {

  /// The `std.Io.Reader.VTable` struct in `std.Io.Reader`.
  pub const VTable = struct {

    /// Writes bytes from the internally tracked logical position to `w`.
    ///
    /// Returns the number of bytes written, which will be at minimum `0` and
    /// at most `limit`. The number returned, including zero, does not indicate
    /// end of stream.
    ///
    /// The reader's internal logical seek position moves forward in accordance
    /// with the number of bytes returned from this function.
    ///
    /// Implementations are encouraged to utilize mandatory minimum buffer
    /// sizes combined with short reads (returning a value less than `limit`)
    /// in order to minimize complexity.
    ///
    /// Although this function is usually called when `buffer` is empty, it is
    /// also called when it needs to be filled more due to the API user
    /// requesting contiguous memory. In either case, the existing buffer data
    /// should be ignored; new data written to `w`.
    ///
    /// In addition to, or instead of writing to `w`, the implementation may
    /// choose to store data in `buffer`, modifying `seek` and `end`
    /// accordingly. Implementations are encouraged to take advantage of
    /// this if it simplifies the logic.
    stream: *const fn (r: *Reader, w: *Writer, limit: Limit) StreamError!usize,

    /// Consumes bytes from the internally tracked stream position without
    /// providing access to them.
    ///
    /// Returns the number of bytes discarded, which will be at minimum `0` and
    /// at most `limit`. The number of bytes returned, including zero, does not
    /// indicate end of stream.
    ///
    /// The reader's internal logical seek position moves forward in accordance
    /// with the number of bytes returned from this function.
    ///
    /// Implementations are encouraged to utilize mandatory minimum buffer
    /// sizes combined with short reads (returning a value less than `limit`)
    /// in order to minimize complexity.
    ///
    /// The default implementation is is based on calling `stream`, borrowing
    /// `buffer` to construct a temporary `Writer` and ignoring the written
    /// data.
    ///
    /// This function is only called when `buffer` is empty.
    discard: *const fn (r: *Reader, limit: Limit) Error!usize,

    /// Returns number of bytes written to `data`.
    ///
    /// `data` must have nonzero length. `data[0]` may have zero length, in
    /// which case the implementation must write to `Reader.buffer`.
    ///
    /// `data` may not contain an alias to `Reader.buffer`.
    ///
    /// `data` is mutable because the implementation may temporarily modify the
    /// fields in order to handle partial reads. Implementations must restore
    /// the original value before returning.
    ///
    /// Implementations may ignore `data`, writing directly to `Reader.buffer`,
    /// modifying `seek` and `end` accordingly, and returning 0 from this
    /// function. Implementations are encouraged to take advantage of this if
    /// it simplifies the logic.
    ///
    /// The default implementation calls `stream` with either `data[0]` or
    /// `Reader.buffer`, whichever is bigger.
    readVec: *const fn (r: *Reader, data: [][]u8) Error!usize,

    /// Ensures `capacity` data can be buffered without rebasing.
    ///
    /// Asserts `capacity` is within buffer capacity, or that the stream ends
    /// within `capacity` bytes.
    ///
    /// Only called when `capacity` cannot be satisfied by unused capacity of
    /// `buffer`.
    ///
    /// The default implementation moves buffered data to the start of
    /// `buffer`, setting `seek` to zero, and cannot fail.
    rebase: *const fn (r: *Reader, capacity: usize) RebaseError!void,
  };

  /// Use `std.Io.Reader.StreamError` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const StreamError = undefined;

  /// Use `std.Io.Reader.Error` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const Error = undefined;

  /// Use `std.Io.Reader.StreamRemainingError` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const StreamRemainingError = undefined;

  /// Use `std.Io.Reader.ShortError` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const ShortError = undefined;

  /// Use `std.Io.Reader.RebaseError` from `std.Io.Reader`. Defined as `Error`.
  pub const RebaseError = Error;

  /// Use `std.Io.Reader.failing` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const failing: Reader = undefined;

  /// This is generally safe to `@constCast` because it has an empty buffer, so
  /// there is not really a way to accidentally attempt mutation of these fields.
  pub const ending_instance: Reader = .fixed(&.{});

  /// Use `std.Io.Reader.ending` from `std.Io.Reader`. Defined as `@constCast(&ending_instance)`.
  pub const ending: *Reader = @constCast(&ending_instance);

  /// Call `std.Io.Reader.limited(r: *Reader, limit: Limit, buffer: []u8)`. The result type is `Limited`.
  pub fn limited(r: *Reader, limit: Limit, buffer: []u8) Limited { unreachable; }

  /// Constructs a `Reader` such that it will read from `buffer` and then end.
  pub fn fixed(buffer: []const u8) Reader { unreachable; }

  /// Call `std.Io.Reader.stream(r: *Reader, w: *Writer, limit: Limit)`. The result type is `StreamError!usize`.
  pub fn stream(r: *Reader, w: *Writer, limit: Limit) StreamError!usize { unreachable; }

  /// Call `std.Io.Reader.discard(r: *Reader, limit: Limit)`. The result type is `Error!usize`.
  pub fn discard(r: *Reader, limit: Limit) Error!usize { unreachable; }

  /// Call `std.Io.Reader.defaultDiscard(r: *Reader, limit: Limit)`. The result type is `Error!usize`.
  pub fn defaultDiscard(r: *Reader, limit: Limit) Error!usize { unreachable; }

  /// "Pump" exactly `n` bytes from the reader to the writer.
  pub fn streamExact(r: *Reader, w: *Writer, n: usize) StreamError!void { unreachable; }

  /// "Pump" exactly `n` bytes from the reader to the writer.
  pub fn streamExact64(r: *Reader, w: *Writer, n: u64) StreamError!void { unreachable; }

  /// "Pump" exactly `n` bytes from the reader to the writer.
  ///
  /// On success, at least `preserve_len` bytes will remain buffered if there are
  /// enough buffered bytes to do so.
  /// The amount buffered by the writer after the call will only be less than
  /// `preserve_len` if `w.end + n` is less than `preserve_len` before the call.
  /// The intentionally preserved bytes will include up to `preserve_len -| n` bytes from
  /// the previously buffered bytes, plus `@min(n, preserve_len)` of the newly
  /// "pumped" bytes.
  ///
  /// Asserts `Writer.buffer` capacity is at least `preserve_len`.
  /// `n` can be greater than the `Writer.buffer` capacity.
  pub fn streamExactPreserve(r: *Reader, w: *Writer, preserve_len: usize, n: usize) StreamError!void { unreachable; }

  /// "Pump" data from the reader to the writer, handling `error.EndOfStream` as
  /// a success case.
  ///
  /// Returns total number of bytes written to `w`.
  pub fn streamRemaining(r: *Reader, w: *Writer) StreamRemainingError!usize { unreachable; }

  /// Consumes the stream until the end, ignoring all the data, returning the
  /// number of bytes discarded.
  pub fn discardRemaining(r: *Reader) ShortError!usize { unreachable; }

  /// Use `std.Io.Reader.LimitedAllocError` from `std.Io.Reader`. Defined as `Allocator.Error || ShortError || error{StreamTooLong}`.
  pub const LimitedAllocError = Allocator.Error || ShortError || error{StreamTooLong};

  /// Transfers all bytes from the current position to the end of the stream, up
  /// to `limit`, returning them as a caller-owned allocated slice.
  ///
  /// If `limit` is exceeded, `error.StreamTooLong` is returned instead.
  /// In such case, the next byte that would be read will be one byte past the
  /// first one to exceed `limit`, and all preceeding bytes have been discarded.
  ///
  /// See also:
  /// * `appendRemaining`
  pub fn allocRemaining(r: *Reader, gpa: Allocator, limit: Limit) LimitedAllocError![]u8 { unreachable; }

  /// Call `std.Io.Reader.allocRemainingAlignedSentinel(r: *Reader, gpa: Allocator, limit: Limit, comptime alignment: std.mem.Alignment, comptime sentinel: ?u8)`. The result type is `LimitedAllocError!(if (sentinel) |s| [:s]align(alignment.toByteUnits()) u8 else []align(alignment.toByteUnits()) u8)`.
  pub fn allocRemainingAlignedSentinel(r: *Reader, gpa: Allocator, limit: Limit, comptime alignment: std.mem.Alignment, comptime sentinel: ?u8) LimitedAllocError!(if (sentinel) |s| [:s]align(alignment.toByteUnits()) u8 else []align(alignment.toByteUnits()) u8) { unreachable; }

  /// Use `std.Io.Reader.AppendExactError` from `std.Io.Reader`. Defined as `Allocator.Error || Error`.
  pub const AppendExactError = Allocator.Error || Error;

  /// Transfers exactly `n` bytes from the reader to the `ArrayList`.
  ///
  /// See also:
  /// * `appendRemaining`
  pub fn appendExact(r: *Reader, gpa: Allocator, list: *ArrayList(u8), n: usize) AppendExactError!void { unreachable; }

  /// Transfers all bytes from the current position to the end of the stream, up
  /// to `limit`, appending them to `list`.
  ///
  /// If `limit` is reached or exceeded, `error.StreamTooLong` is returned
  /// instead. In such case, the next byte that would be read will be the first
  /// one to exceed `limit`, and all preceeding bytes have been appended to
  /// `list`.
  ///
  /// See also:
  /// * `allocRemaining`
  pub fn appendRemaining(r: *Reader, gpa: Allocator, list: *ArrayList(u8), limit: Limit) LimitedAllocError!void { unreachable; }

  /// Transfers all bytes from the current position to the end of the stream, up
  /// to `limit`, appending them to `list`.
  ///
  /// If `limit` is reached or exceeded, `error.StreamTooLong` is returned
  /// instead. In such case, the next byte that would be read will be the first
  /// one to exceed `limit`, and all preceeding bytes have been appended to
  /// `list`.
  ///
  /// See also:
  /// * `appendRemaining`
  /// * `allocRemainingAligned`
  pub fn appendRemainingAligned(r: *Reader, gpa: Allocator, comptime alignment: std.mem.Alignment, list: *std.array_list.Aligned(u8, alignment), limit: Limit) LimitedAllocError!void { unreachable; }

  /// Use `std.Io.Reader.UnlimitedAllocError` from `std.Io.Reader`. Defined as `Allocator.Error || ShortError`.
  pub const UnlimitedAllocError = Allocator.Error || ShortError;

  /// Call `std.Io.Reader.appendRemainingUnlimited(r: *Reader, gpa: Allocator, list: *ArrayList(u8))`. The result type is `UnlimitedAllocError!void`.
  pub fn appendRemainingUnlimited(r: *Reader, gpa: Allocator, list: *ArrayList(u8)) UnlimitedAllocError!void { unreachable; }

  /// Writes bytes from the internally tracked stream position to `data`.
  ///
  /// Returns the number of bytes written, which will be at minimum `0` and
  /// at most the sum of each data slice length. The number of bytes read,
  /// including zero, does not indicate end of stream.
  ///
  /// The reader's internal logical seek position moves forward in accordance
  /// with the number of bytes returned from this function.
  pub fn readVec(r: *Reader, data: [][]u8) Error!usize { unreachable; }

  /// Writes to `Reader.buffer` or `data`, whichever has larger capacity.
  pub fn defaultReadVec(r: *Reader, data: [][]u8) Error!usize { unreachable; }

  /// Call `std.Io.Reader.buffered(r: *Reader)`. The result type is `[]u8`.
  pub fn buffered(r: *Reader) []u8 { unreachable; }

  /// Call `std.Io.Reader.bufferedLen(r: *const Reader)`. The result type is `usize`.
  pub fn bufferedLen(r: *const Reader) usize { unreachable; }

  /// Call `std.Io.Reader.hashed(r: *Reader, hasher: anytype, buffer: []u8)`. The result type is `Hashed(@TypeOf(hasher))`.
  pub fn hashed(r: *Reader, hasher: anytype, buffer: []u8) Hashed(@TypeOf(hasher)) { unreachable; }

  /// Call `std.Io.Reader.readVecAll(r: *Reader, data: [][]u8)`. The result type is `Error!void`.
  pub fn readVecAll(r: *Reader, data: [][]u8) Error!void { unreachable; }

  /// Returns the next `n` bytes from the stream, filling the buffer as
  /// necessary.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// Asserts that the `Reader` was initialized with a buffer capacity at
  /// least as big as `n`.
  ///
  /// If there are fewer than `n` bytes left in the stream, `error.EndOfStream`
  /// is returned instead.
  ///
  /// See also:
  /// * `toss`
  pub fn peek(r: *Reader, n: usize) Error![]u8 { unreachable; }

  /// Returns all the next buffered bytes, after filling the buffer to ensure it
  /// contains at least `n` bytes.
  ///
  /// Invalidates previously returned values from `peek` and `peekGreedy`.
  ///
  /// Asserts that the `Reader` was initialized with a buffer capacity at
  /// least as big as `n`.
  ///
  /// If there are fewer than `n` bytes left in the stream, `error.EndOfStream`
  /// is returned instead.
  ///
  /// See also:
  /// * `peek`
  /// * `toss`
  pub fn peekGreedy(r: *Reader, n: usize) Error![]u8 { unreachable; }

  /// Skips the next `n` bytes from the stream, advancing the seek position. This
  /// is typically and safely used after `peek`.
  ///
  /// Asserts that the number of bytes buffered is at least as many as `n`.
  ///
  /// The "tossed" memory remains alive until a "peek" operation occurs.
  ///
  /// See also:
  /// * `peek`.
  /// * `discard`.
  pub fn toss(r: *Reader, n: usize) void { unreachable; }

  /// Equivalent to `toss(r.bufferedLen())`.
  pub fn tossBuffered(r: *Reader) void { unreachable; }

  /// Equivalent to `peek` followed by `toss`.
  ///
  /// The data returned is invalidated by the next call to `take`, `peek`,
  /// `fill`, and functions with those prefixes.
  pub fn take(r: *Reader, n: usize) Error![]u8 { unreachable; }

  /// Returns the next `n` bytes from the stream as an array, filling the buffer
  /// as necessary and advancing the seek position `n` bytes.
  ///
  /// Asserts that the `Reader` was initialized with a buffer capacity at
  /// least as big as `n`.
  ///
  /// If there are fewer than `n` bytes left in the stream, `error.EndOfStream`
  /// is returned instead.
  ///
  /// See also:
  /// * `take`
  pub fn takeArray(r: *Reader, comptime n: usize) Error!*[n]u8 { unreachable; }

  /// Returns the next `n` bytes from the stream as an array, filling the buffer
  /// as necessary, without advancing the seek position.
  ///
  /// Asserts that the `Reader` was initialized with a buffer capacity at
  /// least as big as `n`.
  ///
  /// If there are fewer than `n` bytes left in the stream, `error.EndOfStream`
  /// is returned instead.
  ///
  /// See also:
  /// * `peek`
  /// * `takeArray`
  pub fn peekArray(r: *Reader, comptime n: usize) Error!*[n]u8 { unreachable; }

  /// Skips the next `n` bytes from the stream, advancing the seek position.
  ///
  /// Unlike `toss` which is infallible, in this function `n` can be any amount.
  ///
  /// Returns `error.EndOfStream` if fewer than `n` bytes could be discarded.
  ///
  /// See also:
  /// * `toss`
  /// * `discardRemaining`
  /// * `discardShort`
  /// * `discard`
  pub fn discardAll(r: *Reader, n: usize) Error!void { unreachable; }

  /// Call `std.Io.Reader.discardAll64(r: *Reader, n: u64)`. The result type is `Error!void`.
  pub fn discardAll64(r: *Reader, n: u64) Error!void { unreachable; }

  /// Skips the next `n` bytes from the stream, advancing the seek position.
  ///
  /// Unlike `toss` which is infallible, in this function `n` can be any amount.
  ///
  /// Returns the number of bytes discarded, which is less than `n` if and only
  /// if the stream reached the end.
  ///
  /// See also:
  /// * `discardAll`
  /// * `discardRemaining`
  /// * `discard`
  pub fn discardShort(r: *Reader, n: usize) ShortError!usize { unreachable; }

  /// Fill `buffer` with the next `buffer.len` bytes from the stream, advancing
  /// the seek position.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// If the provided buffer cannot be filled completely, `error.EndOfStream` is
  /// returned instead.
  ///
  /// See also:
  /// * `peek`
  /// * `readSliceShort`
  pub fn readSliceAll(r: *Reader, buffer: []u8) Error!void { unreachable; }

  /// Fill `buffer` with the next `buffer.len` bytes from the stream, advancing
  /// the seek position.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// Returns the number of bytes read, which is less than `buffer.len` if and
  /// only if the stream reached the end.
  ///
  /// See also:
  /// * `readSliceAll`
  pub fn readSliceShort(r: *Reader, buffer: []u8) ShortError!usize { unreachable; }

  /// Fill `buffer` with the next `buffer.len` bytes from the stream, advancing
  /// the seek position.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// If the provided buffer cannot be filled completely, `error.EndOfStream` is
  /// returned instead.
  ///
  /// The function is inline to avoid the dead code in case `endian` is
  /// comptime-known and matches host endianness.
  ///
  /// See also:
  /// * `readSliceAll`
  /// * `readSliceEndianAlloc`
  pub fn readSliceEndian(r: *Reader, comptime Elem: type, buffer: []Elem, endian: std.builtin.Endian) Error!void { unreachable; }

  /// Use `std.Io.Reader.ReadAllocError` from `std.Io.Reader`. Defined as `Error || Allocator.Error`.
  pub const ReadAllocError = Error || Allocator.Error;

  /// The function is inline to avoid the dead code in case `endian` is
  /// comptime-known and matches host endianness.
  pub fn readSliceEndianAlloc(r: *Reader, allocator: Allocator, comptime Elem: type, len: usize, endian: std.builtin.Endian) ReadAllocError![]Elem { unreachable; }

  /// Deprecated; use readAllocAll. to be removed after 0.17.
  pub const readAlloc = readAllocAll;

  /// Shortcut for calling `readSliceAll` with a buffer provided by `allocator`.
  pub fn readAllocAll(r: *Reader, allocator: Allocator, len: usize) ReadAllocError![]u8 { unreachable; }

  /// Shortcut for calling `readSliceShort` with a buffer provided by `allocator`,
  /// shrinking allocation if stream reached the end.
  pub fn readAllocShort(r: *Reader, allocator: Allocator, len: usize) ReadAllocError![]u8 { unreachable; }

  /// Use `std.Io.Reader.DelimiterError` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const DelimiterError = undefined;

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `sentinel` is found, advancing the seek position past the sentinel.
  ///
  /// Returned slice has a sentinel.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `peekSentinel`
  /// * `takeDelimiterExclusive`
  /// * `takeDelimiterInclusive`
  pub fn takeSentinel(r: *Reader, comptime sentinel: u8) DelimiterError![:sentinel]u8 { unreachable; }

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `sentinel` is found, without advancing the seek position.
  ///
  /// Returned slice has a sentinel; end of stream does not count as a delimiter.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `takeSentinel`
  /// * `peekDelimiterExclusive`
  /// * `peekDelimiterInclusive`
  pub fn peekSentinel(r: *Reader, comptime sentinel: u8) DelimiterError![:sentinel]u8 { unreachable; }

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `delimiter` is found, advancing the seek position past the delimiter.
  ///
  /// Returned slice includes the delimiter as the last byte.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `takeSentinel`
  /// * `takeDelimiterExclusive`
  /// * `peekDelimiterInclusive`
  pub fn takeDelimiterInclusive(r: *Reader, delimiter: u8) DelimiterError![]u8 { unreachable; }

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `delimiter` is found, without advancing the seek position.
  ///
  /// Returned slice includes the delimiter as the last byte.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `peekSentinel`
  /// * `peekDelimiterExclusive`
  /// * `takeDelimiterInclusive`
  pub fn peekDelimiterInclusive(r: *Reader, delimiter: u8) DelimiterError![]u8 { unreachable; }

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `delimiter` is found, advancing the seek position up to (but not past)
  /// the delimiter.
  ///
  /// Returned slice excludes the delimiter. End-of-stream is treated equivalent
  /// to a delimiter, unless it would result in a length 0 return value, in which
  /// case `error.EndOfStream` is returned instead.
  ///
  /// If the delimiter is not found within a number of bytes matching the
  /// capacity of this `Reader`, `error.StreamTooLong` is returned. In
  /// such case, the stream state is unmodified as if this function was never
  /// called.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `takeDelimiter`
  /// * `takeDelimiterInclusive`
  /// * `peekDelimiterExclusive`
  pub fn takeDelimiterExclusive(r: *Reader, delimiter: u8) DelimiterError![]u8 { unreachable; }

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `delimiter` is found, advancing the seek position past the delimiter.
  ///
  /// Returned slice excludes the delimiter. End-of-stream is treated equivalent
  /// to a delimiter, unless it would result in a length 0 return value, in which
  /// case `null` is returned instead.
  ///
  /// If the delimiter is not found within a number of bytes matching the
  /// capacity of this `Reader`, `error.StreamTooLong` is returned. In
  /// such case, the stream state is unmodified as if this function was never
  /// called.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `takeDelimiterInclusive`
  /// * `takeDelimiterExclusive`
  pub fn takeDelimiter(r: *Reader, delimiter: u8) error{ ReadFailed, StreamTooLong }!?[]u8 { unreachable; }

  /// Returns a slice of the next bytes of buffered data from the stream until
  /// `delimiter` is found, without advancing the seek position.
  ///
  /// Returned slice excludes the delimiter. End-of-stream is treated equivalent
  /// to a delimiter, unless it would result in a length 0 return value, in which
  /// case `error.EndOfStream` is returned instead.
  ///
  /// If the delimiter is not found within a number of bytes matching the
  /// capacity of this `Reader`, `error.StreamTooLong` is returned. In
  /// such case, the stream state is unmodified as if this function was never
  /// called.
  ///
  /// Invalidates previously returned values from `peek`.
  ///
  /// See also:
  /// * `peekDelimiterInclusive`
  /// * `takeDelimiterExclusive`
  pub fn peekDelimiterExclusive(r: *Reader, delimiter: u8) DelimiterError![]u8 { unreachable; }

  /// Appends to `w` contents by reading from the stream until `delimiter` is found.
  /// Does not write the delimiter itself.
  ///
  /// Does not discard the delimiter from the `Reader`.
  ///
  /// Returns number of bytes streamed, which may be zero, or error.EndOfStream
  /// if the delimiter was not found.
  ///
  /// Asserts buffer capacity of at least one. This function performs better with
  /// larger buffers.
  ///
  /// See also:
  /// * `streamDelimiterEnding`
  /// * `streamDelimiterLimit`
  pub fn streamDelimiter(r: *Reader, w: *Writer, delimiter: u8) StreamError!usize { unreachable; }

  /// Appends to `w` contents by reading from the stream until `delimiter` is found.
  /// Does not write the delimiter itself.
  ///
  /// Does not discard the delimiter from the `Reader`.
  ///
  /// Returns number of bytes streamed, which may be zero. If the stream reaches
  /// the end, the reader buffer will be empty when this function returns.
  /// Otherwise, it will have at least one byte buffered, starting with the
  /// delimiter.
  ///
  /// Asserts buffer capacity of at least one. This function performs better with
  /// larger buffers.
  ///
  /// See also:
  /// * `streamDelimiter`
  /// * `streamDelimiterLimit`
  pub fn streamDelimiterEnding(r: *Reader, w: *Writer, delimiter: u8) StreamRemainingError!usize { unreachable; }

  /// Use `std.Io.Reader.StreamDelimiterLimitError` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const StreamDelimiterLimitError = undefined;

  /// Appends to `w` contents by reading from the stream until `delimiter` is found.
  /// Does not write the delimiter itself.
  ///
  /// Does not discard the delimiter from the `Reader`.
  ///
  /// Returns number of bytes streamed, which may be zero. End of stream can be
  /// detected by checking if the next byte in the stream is the delimiter.
  ///
  /// Asserts buffer capacity of at least one. This function performs better with
  /// larger buffers.
  pub fn streamDelimiterLimit(r: *Reader, w: *Writer, delimiter: u8, limit: Limit) StreamDelimiterLimitError!usize { unreachable; }

  /// Reads from the stream until specified byte is found, discarding all data,
  /// including the delimiter.
  ///
  /// Returns number of bytes discarded, or `error.EndOfStream` if the delimiter
  /// is not found.
  ///
  /// See also:
  /// * `discardDelimiterExclusive`
  /// * `discardDelimiterLimit`
  pub fn discardDelimiterInclusive(r: *Reader, delimiter: u8) Error!usize { unreachable; }

  /// Reads from the stream until specified byte is found, discarding all data,
  /// excluding the delimiter.
  ///
  /// Returns the number of bytes discarded.
  ///
  /// Succeeds if stream ends before delimiter found. End of stream can be
  /// detected by checking if the delimiter is buffered.
  ///
  /// See also:
  /// * `discardDelimiterInclusive`
  /// * `discardDelimiterLimit`
  pub fn discardDelimiterExclusive(r: *Reader, delimiter: u8) ShortError!usize { unreachable; }

  /// Use `std.Io.Reader.DiscardDelimiterLimitError` from `std.Io.Reader`. See `Reader.zig` for the target-specific definition.
  pub const DiscardDelimiterLimitError = undefined;

  /// Reads from the stream until specified byte is found, discarding all data,
  /// excluding the delimiter.
  ///
  /// Returns the number of bytes discarded.
  ///
  /// Succeeds if stream ends before delimiter found. End of stream can be
  /// detected by checking if the delimiter is buffered.
  pub fn discardDelimiterLimit(r: *Reader, delimiter: u8, limit: Limit) DiscardDelimiterLimitError!usize { unreachable; }

  /// Fills the buffer such that it contains at least `n` bytes, without
  /// advancing the seek position.
  ///
  /// Returns `error.EndOfStream` if and only if there are fewer than `n` bytes
  /// remaining.
  ///
  /// If the end of stream is not encountered, asserts buffer capacity is at
  /// least `n`.
  pub fn fill(r: *Reader, n: usize) Error!void { unreachable; }

  /// Without advancing the seek position, does exactly one underlying read, filling the buffer as
  /// much as possible. This may result in zero bytes added to the buffer, which is not an end of
  /// stream condition. End of stream is communicated via returning `error.EndOfStream`.
  ///
  /// Asserts buffer capacity is at least 1.
  pub fn fillMore(r: *Reader) Error!void { unreachable; }

  /// Returns the next byte from the stream or returns `error.EndOfStream`.
  ///
  /// Does not advance the seek position.
  ///
  /// Asserts the buffer capacity is nonzero.
  pub fn peekByte(r: *Reader) Error!u8 { unreachable; }

  /// Reads 1 byte from the stream or returns `error.EndOfStream`.
  ///
  /// Asserts the buffer capacity is nonzero.
  pub fn takeByte(r: *Reader) Error!u8 { unreachable; }

  /// Same as `takeByte` except the returned byte is signed.
  pub fn takeByteSigned(r: *Reader) Error!i8 { unreachable; }

  /// Asserts the buffer was initialized with a capacity at least `@bitSizeOf(T) / 8`.
  pub fn takeInt(r: *Reader, comptime T: type, endian: std.builtin.Endian) Error!T { unreachable; }

  /// Asserts the buffer was initialized with a capacity at least `@bitSizeOf(T) / 8`.
  pub fn peekInt(r: *Reader, comptime T: type, endian: std.builtin.Endian) Error!T { unreachable; }

  /// Asserts the buffer was initialized with a capacity at least `n`.
  pub fn takeVarInt(r: *Reader, comptime Int: type, endian: std.builtin.Endian, n: usize) Error!Int { unreachable; }

  /// Obtains an unaligned pointer to the beginning of the stream, reinterpreted
  /// as a pointer to the provided type, advancing the seek position.
  ///
  /// Asserts the buffer was initialized with a capacity at least `@sizeOf(T)`.
  ///
  /// See also:
  /// * `peekStructPointer`
  /// * `takeStruct`
  pub fn takeStructPointer(r: *Reader, comptime T: type) Error!*align(1) T { unreachable; }

  /// Obtains an unaligned pointer to the beginning of the stream, reinterpreted
  /// as a pointer to the provided type, without advancing the seek position.
  ///
  /// Asserts the buffer was initialized with a capacity at least `@sizeOf(T)`.
  ///
  /// See also:
  /// * `takeStructPointer`
  /// * `peekStruct`
  pub fn peekStructPointer(r: *Reader, comptime T: type) Error!*align(1) T { unreachable; }

  /// This function is inline to avoid referencing `std.mem.byteSwapAllFields`
  /// when `endian` is comptime-known and matches the host endianness.
  ///
  /// See also:
  /// * `takeStructPointer`
  /// * `peekStruct`
  pub fn takeStruct(r: *Reader, comptime T: type, endian: std.builtin.Endian) Error!T { unreachable; }

  /// Asserts the buffer was initialized with a capacity at least `@sizeOf(T)`.
  ///
  /// This function is inline to avoid referencing `std.mem.byteSwapAllFields`
  /// when `endian` is comptime-known and matches the host endianness.
  ///
  /// See also:
  /// * `takeStruct`
  /// * `peekStructPointer`
  pub fn peekStruct(r: *Reader, comptime T: type, endian: std.builtin.Endian) Error!T { unreachable; }

  /// Use `std.Io.Reader.TakeEnumError` from `std.Io.Reader`. Defined as `Error || error{InvalidEnumTag}`.
  pub const TakeEnumError = Error || error{InvalidEnumTag};

  /// Reads an integer with the same size as the given enum's tag type. If the
  /// integer matches an enum tag, casts the integer to the enum tag and returns
  /// it. Otherwise, returns `error.InvalidEnumTag`.
  ///
  /// Asserts the buffer was initialized with a capacity at least `@sizeOf(Enum)`.
  pub fn takeEnum(r: *Reader, comptime Enum: type, endian: std.builtin.Endian) TakeEnumError!Enum { unreachable; }

  /// Reads an integer with the same size as the given nonexhaustive enum's tag type.
  ///
  /// Asserts the buffer was initialized with a capacity at least `@sizeOf(Enum)`.
  pub fn takeEnumNonexhaustive(r: *Reader, comptime Enum: type, endian: std.builtin.Endian) Error!Enum { unreachable; }

  /// Use `std.Io.Reader.TakeLeb128Error` from `std.Io.Reader`. Defined as `Error || error{Overflow}`.
  pub const TakeLeb128Error = Error || error{Overflow};

  /// Read a single LEB128 value as type T, or `error.Overflow` if the value cannot fit.
  pub fn takeLeb128(r: *Reader, comptime T: type) TakeLeb128Error!T { unreachable; }

  /// Ensures `capacity` data can be buffered without rebasing.
  pub fn rebase(r: *Reader, capacity: usize) Error!void { unreachable; }

  /// Call `std.Io.Reader.defaultRebase(r: *Reader, capacity: usize)`. The result type is `Error!void`.
  pub fn defaultRebase(r: *Reader, capacity: usize) Error!void { unreachable; }

  /// Provides a `Reader` implementation by passing data from an underlying
  /// reader through `Hasher.update`.
  ///
  /// The underlying reader is best unbuffered.
  ///
  /// This implementation makes suboptimal buffering decisions due to being
  /// generic. A better solution will involve creating a reader for each hash
  /// function, where the discard buffer can be tailored to the hash
  /// implementation details.
  pub fn Hashed(comptime Hasher: type) type { unreachable; }

  /// Call `std.Io.Reader.writableVectorPosix(r: *Reader, buffer: []std.posix.iovec, data: []const []u8)`. The result type is `Error!struct { usize, usize }`.
  pub fn writableVectorPosix(r: *Reader, buffer: []std.posix.iovec, data: []const []u8) Error!struct { usize, usize } { unreachable; }

  /// Call `std.Io.Reader.writableVectorWsa(r: *Reader, buffer: []std.os.windows.AFD.WSABUF(.@"var"), data: []const []u8)`. The result type is `Error!struct { usize, usize }`.
  pub fn writableVectorWsa(r: *Reader, buffer: []std.os.windows.AFD.WSABUF(.@"var"), data: []const []u8) Error!struct { usize, usize } { unreachable; }

  /// Call `std.Io.Reader.writableVector(r: *Reader, buffer: [][]u8, data: []const []u8)`. The result type is `Error!struct { usize, usize }`.
  pub fn writableVector(r: *Reader, buffer: [][]u8, data: []const []u8) Error!struct { usize, usize } { unreachable; }
};
