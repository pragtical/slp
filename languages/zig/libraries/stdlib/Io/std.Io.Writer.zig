const std = @import("std");

/// Access `std.Io.Writer` after `const std = @import("std");`.
pub const Writer = struct {

  /// The `std.Io.Writer.VTable` struct in `std.Io.Writer`.
  pub const VTable = struct {

    /// Sends bytes to the logical sink. A write will only be sent here if it
    /// could not fit into `buffer`, or during a `flush` operation.
    ///
    /// `buffer[0..end]` is consumed first, followed by each slice of `data` in
    /// order. Elements of `data` may alias each other but may not alias
    /// `buffer`.
    ///
    /// This function modifies `Writer.end` and `Writer.buffer` in an
    /// implementation-defined manner.
    ///
    /// `data.len` must be nonzero.
    ///
    /// The last element of `data` is repeated as necessary so that it is
    /// written `splat` number of times, which may be zero.
    ///
    /// This function may not be called if the data to be written could have
    /// been stored in `buffer` instead, including when the amount of data to
    /// be written is zero and the buffer capacity is zero.
    ///
    /// Number of bytes consumed from `data` is returned, excluding bytes from
    /// `buffer`.
    ///
    /// Number of bytes returned may be zero, which does not indicate stream
    /// end. A subsequent call may return nonzero, or signal end of stream via
    /// `error.WriteFailed`.
    drain: *const fn (w: *Writer, data: []const []const u8, splat: usize) Error!usize,

    /// Consumes all remaining buffer.
    ///
    /// The default flush implementation calls drain repeatedly until `end` is
    /// zero, however it is legal for implementations to manage `end`
    /// differently. For instance, `Allocating` flush is a no-op.
    ///
    /// There may be subsequent calls to `drain` and `sendFile` after a `flush`
    /// operation.
    flush: *const fn (w: *Writer) Error!void,

    /// Ensures `capacity` more bytes can be buffered without rebasing.
    ///
    /// The most recent `preserve` bytes must remain buffered.
    ///
    /// Only called when `capacity` bytes cannot fit into the unused capacity
    /// of `buffer`.
    rebase: *const fn (w: *Writer, preserve: usize, capacity: usize) Error!void,
  };

  /// Use `std.Io.Writer.Error` from `std.Io.Writer`. See `Writer.zig` for the target-specific definition.
  pub const Error = undefined;

  /// Use `std.Io.Writer.FileAllError` from `std.Io.Writer`. See `Writer.zig` for the target-specific definition.
  pub const FileAllError = undefined;

  /// Use `std.Io.Writer.FileReadingError` from `std.Io.Writer`. See `Writer.zig` for the target-specific definition.
  pub const FileReadingError = undefined;

  /// Use `std.Io.Writer.FileError` from `std.Io.Writer`. See `Writer.zig` for the target-specific definition.
  pub const FileError = undefined;

  /// Writes to `buffer` and returns `error.WriteFailed` when it is full.
  pub fn fixed(buffer: []u8) Writer { unreachable; }

  /// Call `std.Io.Writer.hashed(w: *Writer, hasher: anytype, buffer: []u8)`. The result type is `Hashed(@TypeOf(hasher))`.
  pub fn hashed(w: *Writer, hasher: anytype, buffer: []u8) Hashed(@TypeOf(hasher)) { unreachable; }

  /// Use `std.Io.Writer.failing` from `std.Io.Writer`. See `Writer.zig` for the target-specific definition.
  pub const failing: Writer = undefined;

  /// Returns the contents not yet drained.
  pub fn buffered(w: *const Writer) []u8 { unreachable; }

  /// Call `std.Io.Writer.countSplat(data: []const []const u8, splat: usize)`. The result type is `usize`.
  pub fn countSplat(data: []const []const u8, splat: usize) usize { unreachable; }

  /// Call `std.Io.Writer.countSendFileLowerBound(n: usize, file_reader: *File.Reader, limit: Limit)`. The result type is `?usize`.
  pub fn countSendFileLowerBound(n: usize, file_reader: *File.Reader, limit: Limit) ?usize { unreachable; }

  /// If the total number of bytes of `data` fits inside `unusedCapacitySlice`,
  /// this function is guaranteed to not fail, not call into `VTable`, and return
  /// the total bytes inside `data`.
  pub fn writeVec(w: *Writer, data: []const []const u8) Error!usize { unreachable; }

  /// If the number of bytes to write based on `data` and `splat` fits inside
  /// `unusedCapacitySlice`, this function is guaranteed to not fail, not call
  /// into `VTable`, and return the full number of bytes.
  pub fn writeSplat(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

  /// Returns how many bytes were consumed from `header` and `data`.
  pub fn writeSplatHeader(w: *Writer, header: []const u8, data: []const []const u8, splat: usize) Error!usize { unreachable; }

  /// Equivalent to `writeSplatHeader` but writes at most `limit` bytes.
  pub fn writeSplatHeaderLimit(w: *Writer, header: []const u8, data: []const []const u8, splat: usize, limit: Limit) Error!usize { unreachable; }

  /// Drains all remaining buffered data.
  pub fn flush(w: *Writer) Error!void { unreachable; }

  /// Repeatedly calls `VTable.drain` until `end` is zero.
  pub fn defaultFlush(w: *Writer) Error!void { unreachable; }

  /// Does nothing.
  pub fn noopFlush(w: *Writer) Error!void { unreachable; }

  /// Call `std.Io.Writer.rebase(w: *Writer, preserve: usize, unused_capacity_len: usize)`. The result type is `Error!void`.
  pub fn rebase(w: *Writer, preserve: usize, unused_capacity_len: usize) Error!void { unreachable; }

  /// Call `std.Io.Writer.defaultRebase(w: *Writer, preserve: usize, minimum_len: usize)`. The result type is `Error!void`.
  pub fn defaultRebase(w: *Writer, preserve: usize, minimum_len: usize) Error!void { unreachable; }

  /// Call `std.Io.Writer.unusedCapacitySlice(w: *const Writer)`. The result type is `[]u8`.
  pub fn unusedCapacitySlice(w: *const Writer) []u8 { unreachable; }

  /// Call `std.Io.Writer.unusedCapacityLen(w: *const Writer)`. The result type is `usize`.
  pub fn unusedCapacityLen(w: *const Writer) usize { unreachable; }

  /// Asserts the provided buffer has total capacity enough for `len`.
  ///
  /// Advances the buffer end position by `len`.
  pub fn writableArray(w: *Writer, comptime len: usize) Error!*[len]u8 { unreachable; }

  /// Asserts the provided buffer has total capacity enough for `len`.
  ///
  /// Advances the buffer end position by `len`.
  pub fn writableSlice(w: *Writer, len: usize) Error![]u8 { unreachable; }

  /// Asserts the provided buffer has total capacity enough for `minimum_len`.
  ///
  /// Does not `advance` the buffer end position.
  ///
  /// If `minimum_len` is zero, this is equivalent to `unusedCapacitySlice`.
  pub fn writableSliceGreedy(w: *Writer, minimum_len: usize) Error![]u8 { unreachable; }

  /// Asserts the provided buffer has total capacity enough for `minimum_len`
  /// and `preserve` combined.
  ///
  /// Does not `advance` the buffer end position.
  ///
  /// When draining the buffer, ensures that at least `preserve` bytes
  /// remain buffered.
  ///
  /// If `preserve` is zero, this is equivalent to `writableSliceGreedy`.
  pub fn writableSliceGreedyPreserve(w: *Writer, preserve: usize, minimum_len: usize) Error![]u8 { unreachable; }

  /// Asserts the provided buffer has total capacity enough for `len`
  /// and `preserve` combined.
  ///
  /// Advances the buffer end position by `len`.
  ///
  /// When draining the buffer, ensures that at least `preserve` bytes
  /// remain buffered.
  ///
  /// If `preserve` is zero, this is equivalent to `writableSlice`.
  pub fn writableSlicePreserve(w: *Writer, preserve: usize, len: usize) Error![]u8 { unreachable; }

  /// Call `std.Io.Writer.ensureUnusedCapacity(w: *Writer, n: usize)`. The result type is `Error!void`.
  pub fn ensureUnusedCapacity(w: *Writer, n: usize) Error!void { unreachable; }

  /// Call `std.Io.Writer.undo(w: *Writer, n: usize)`. The result type is `void`.
  pub fn undo(w: *Writer, n: usize) void { unreachable; }

  /// After calling `writableSliceGreedy`, this function tracks how many bytes
  /// were written to it.
  ///
  /// This is not needed when using `writableSlice` or `writableArray`.
  pub fn advance(w: *Writer, n: usize) void { unreachable; }

  /// The `data` parameter is mutable because this function needs to mutate the
  /// fields in order to handle partial writes from `VTable.writeSplat`.
  pub fn writeVecAll(w: *Writer, data: [][]const u8) Error!void { unreachable; }

  /// The `data` parameter is mutable because this function needs to mutate the
  /// fields in order to handle partial writes from `VTable.writeSplat`.
  /// `data` will be restored to its original state before returning.
  pub fn writeSplatAll(w: *Writer, data: [][]const u8, splat: usize) Error!void { unreachable; }

  /// Transfers `bytes` to the stream, calling `drain` at most once.
  ///
  /// Returns the number of bytes transferred, which may be less than
  /// `bytes.len`, including zero.
  ///
  /// A return value less than `bytes.len` does not indicate failure; a
  /// subsequent call may return nonzero, or fail with `error.WriteFailed`.
  ///
  /// See also:
  /// * `writeAll`
  /// * `writeVec`
  pub fn write(w: *Writer, bytes: []const u8) Error!usize { unreachable; }

  /// Transfers `bytes` to the stream, calling `drain` as many times as necessary
  /// such that all `bytes` are transferred.
  ///
  /// See also:
  /// * `print`
  /// * `writeVecAll`
  /// * `write`
  pub fn writeAll(w: *Writer, bytes: []const u8) Error!void { unreachable; }

  /// Renders `fmt` string with `args`, calling `w` with slices of bytes.
  ///
  /// The format string must be comptime-known and may contain placeholders
  /// following this format:
  /// ```
  /// {[argument][specifier]:[fill][alignment][width].[precision]}
  /// ```
  ///
  /// Above, each word including its surrounding [ and ] is a parameter to be replaced with:
  ///
  /// - **argument** is either the numeric index or the field name of the argument that should be inserted.
  ///   - When using a field name, the field name (an identifier) must be enclosed in square
  ///     brackets, e.g. `{[score]...}` as opposed to the numeric index form which can be written e.g. `{2...}`.
  /// - **specifier** is a type-dependent formatting option that determines how a type should formatted (see below).
  /// - **fill** is a single byte which is used to pad formatted numbers.
  /// - **alignment** is one of the three bytes '<', '^', or '>' to make numbers
  ///   left, center, or right-aligned, respectively.
  ///   - Not all specifiers support alignment.
  ///   - Alignment is not Unicode-aware; appropriate only when used with raw
  ///     bytes or ASCII.
  /// - **width** is the total size of the field in bytes, only applicable to
  ///   number formatting.
  /// - **precision** specifies how many decimals a formatted number should have.
  ///
  /// Most of the parameters are optional and may be omitted. The separators (':'
  /// and '.') may be omitted when all parameters afterwards are omitted.
  ///
  /// The **fill** parameter is an exception. If a non-zero **fill** character is
  /// required at the same time as **width** is specified, **alignment** is
  /// required, otherwise the digit following ':' is interpreted as **width**.
  ///
  /// **specifier** supports:
  /// - "x" and "X": numeric value in hexadecimal notation, or string in hexadecimal bytes
  /// - "s":
  ///   - for pointer-to-many and C pointers of u8, print as a C-string using zero-termination
  ///   - for slices of u8, print the entire slice as a string without zero-termination
  /// - "t":
  ///   - for enums and tagged unions: prints the tag name
  ///   - for error sets: prints the error name
  /// - "b64": string as standard base64
  /// - "e": floating point value in scientific notation
  /// - "d": numeric value in decimal notation
  /// - "b": integer value in binary notation
  /// - "o": integer value in octal notation
  /// - "c": integer as an ASCII character. Integer type must have 8 bits at max.
  /// - "u": integer as an UTF-8 sequence. Integer type must have 21 bits at max.
  /// - "B": bytes in SI units (decimal)
  /// - "Bi": bytes in IEC units (binary)
  /// - "?": optional value as either the unwrapped value, or `null`; may be
  ///   followed by a format specifier for the underlying value.
  /// - "!": error union value as either the unwrapped value, or the formatted
  ///   error value; may be followed by a format specifier for the underlying
  ///   value.
  /// - "*": the address of the value instead of the value itself.
  /// - "any": a value of any type using its default format.
  /// - "f": delegates to the `format` method of the type, passing `*Writer` and
  ///   expecting `Error!void` returned.
  /// - "q": prints as a double-quote escaped string. Inside the double-quoted
  ///   string, everything is passed through unmodified, except for the following
  ///   transformations:
  ///   - escaped: '\n', '\r', '\t', '\\', '"'
  ///   - hex-encoded: ASCII control characters, invalid UTF-8 sequences,
  ///     non-ASCII line endings (U+0085, U+2028, U+2029), byte order marks (U+FEFF).
  /// - "qf": delegates to the `format` method of the type, while double-quote
  ///   escaping.
  ///
  /// Literal curly braces can be escaped in the format string via doubling, e.g.
  /// "{{" or "}}".
  pub fn print(w: *Writer, comptime fmt: []const u8, args: anytype) Error!void { unreachable; }

  /// Calls `drain` as many times as necessary such that `byte` is transferred.
  pub fn writeByte(w: *Writer, byte: u8) Error!void { unreachable; }

  /// On success, at least `preserve` bytes will remain buffered if there are
  /// enough buffered bytes to do so.
  /// The amount buffered by the writer after the call will only be less than
  /// `preserve` if `w.end + 1` is less than `preserve` before the call.
  /// The intentionally preserved bytes will include up to `preserve -| 1` bytes from
  /// the previously buffered bytes, plus the newly written byte.
  ///
  /// Asserts buffer capacity is at least `preserve`.
  pub fn writeBytePreserve(w: *Writer, preserve: usize, byte: u8) Error!void { unreachable; }

  /// Writes the same byte many times, performing the underlying write call as
  /// many times as necessary.
  pub fn splatByteAll(w: *Writer, byte: u8, n: usize) Error!void { unreachable; }

  /// Writes the same byte many times, performing the underlying write call as
  /// many times as necessary.
  ///
  /// On success, at least `preserve` bytes will remain buffered if there are
  /// enough buffered bytes to do so.
  /// The amount buffered by the writer after the call will only be less than
  /// `preserve` if `w.end + n` is less than `preserve` before the call.
  /// The intentionally preserved bytes will include up to `preserve -| n` bytes from
  /// the previously buffered bytes, plus `@min(n, preserve_len)` of the newly
  /// written bytes.
  ///
  /// Asserts buffer capacity is at least `preserve`.
  /// `n` can be greater than the buffer capacity.
  pub fn splatBytePreserve(w: *Writer, preserve: usize, byte: u8, n: usize) Error!void { unreachable; }

  /// Writes the same byte many times, allowing short writes.
  ///
  /// Does maximum of one underlying `VTable.drain`.
  pub fn splatByte(w: *Writer, byte: u8, n: usize) Error!usize { unreachable; }

  /// Writes the same slice many times, performing the underlying write call as
  /// many times as necessary.
  pub fn splatBytesAll(w: *Writer, bytes: []const u8, splat: usize) Error!void { unreachable; }

  /// Writes the same slice many times, allowing short writes.
  ///
  /// Does maximum of one underlying `VTable.drain`.
  pub fn splatBytes(w: *Writer, bytes: []const u8, n: usize) Error!usize { unreachable; }

  /// Asserts the `buffer` was initialized with a capacity of at least `@sizeOf(T)` bytes.
  pub fn writeInt(w: *Writer, comptime T: type, value: T, endian: std.lang.Endian) Error!void { unreachable; }

  /// The function is inline to avoid the dead code in case `endian` is
  /// comptime-known and matches host endianness.
  pub fn writeStruct(w: *Writer, value: anytype, endian: std.lang.Endian) Error!void { unreachable; }

  /// Call `std.Io.Writer.writeSliceEndian(w: *Writer, Elem: type, slice: []const Elem, endian: std.lang.Endian)`. The result type is `Error!void`.
  pub fn writeSliceEndian(w: *Writer, Elem: type, slice: []const Elem, endian: std.lang.Endian) Error!void { unreachable; }

  /// Call `std.Io.Writer.writeSliceSwap(w: *Writer, Elem: type, slice: []const Elem)`. The result type is `Error!void`.
  pub fn writeSliceSwap(w: *Writer, Elem: type, slice: []const Elem) Error!void { unreachable; }

  /// Unlike `writeSplat` and `writeVec`, this function will call into `VTable`
  /// even if there is enough buffer capacity for the file contents.
  ///
  /// The caller is responsible for flushing. Although the buffer may be bypassed
  /// as an optimization, this is not a guarantee.
  ///
  /// Although it would be possible to eliminate `error.Unimplemented` from the
  /// error set by reading directly into the buffer in such case, this is not
  /// done because it is more efficient to do it higher up the call stack so that
  /// the error does not occur with each write.
  ///
  /// See `sendFileReading` for an alternative that does not have
  /// `error.Unimplemented` in the error set.
  pub fn sendFile(w: *Writer, file_reader: *File.Reader, limit: Limit) FileError!usize { unreachable; }

  /// Returns how many bytes from `header` and `file_reader` were consumed.
  ///
  /// `limit` only applies to `file_reader`.
  pub fn sendFileHeader(w: *Writer, header: []const u8, file_reader: *File.Reader, limit: Limit) FileError!usize { unreachable; }

  /// Asserts nonzero buffer capacity and nonzero `limit`.
  pub fn sendFileReading(w: *Writer, file_reader: *File.Reader, limit: Limit) FileReadingError!usize { unreachable; }

  /// Number of bytes logically written is returned. This excludes bytes from
  /// `buffer` because they have already been logically written.
  ///
  /// The caller is responsible for flushing. Although the buffer may be bypassed
  /// as an optimization, this is not a guarantee.
  ///
  /// Asserts nonzero buffer capacity.
  pub fn sendFileAll(w: *Writer, file_reader: *File.Reader, limit: Limit) FileAllError!usize { unreachable; }

  /// Equivalent to `sendFileAll` but uses direct `pread` and `read` calls on
  /// `file` rather than `sendFile`. This is generally used as a fallback when
  /// the underlying implementation returns `error.Unimplemented`, which is why
  /// that error code does not appear in this function's error set.
  ///
  /// Asserts nonzero buffer capacity.
  pub fn sendFileReadingAll(w: *Writer, file_reader: *File.Reader, limit: Limit) FileAllError!usize { unreachable; }

  /// Call `std.Io.Writer.alignBuffer(w: *Writer, buffer: []const u8, width: usize, alignment: std.fmt.Alignment, fill: u8)`. The result type is `Error!void`.
  pub fn alignBuffer(w: *Writer, buffer: []const u8, width: usize, alignment: std.fmt.Alignment, fill: u8) Error!void { unreachable; }

  /// Call `std.Io.Writer.alignBufferOptions(w: *Writer, buffer: []const u8, options: std.fmt.Options)`. The result type is `Error!void`.
  pub fn alignBufferOptions(w: *Writer, buffer: []const u8, options: std.fmt.Options) Error!void { unreachable; }

  /// Call `std.Io.Writer.printAddress(w: *Writer, value: anytype)`. The result type is `Error!void`.
  pub fn printAddress(w: *Writer, value: anytype) Error!void { unreachable; }

  /// Asserts `buffer` capacity of at least 2 if `value` is a union.
  pub fn printValue(w: *Writer, comptime fmt: []const u8, options: std.fmt.Options, value: anytype, max_depth: usize) Error!void { unreachable; }

  /// Prints a double quote, then escapes a string according to Zig string
  /// literal rules, then a double quote.
  pub fn printStringEscaped(w: *Writer, bytes: []const u8) Error!void { unreachable; }

  /// Call `std.Io.Writer.printVector(w: *Writer, comptime fmt: []const u8, options: std.fmt.Options, value: anytype, max_depth: usize)`. The result type is `Error!void`.
  pub fn printVector(w: *Writer, comptime fmt: []const u8, options: std.fmt.Options, value: anytype, max_depth: usize) Error!void { unreachable; }

  /// Call `std.Io.Writer.printArray(w: *Writer, comptime fmt: []const u8, options: std.fmt.Options, ptr_to_array: anytype, max_depth: usize)`. The result type is `Error!void`.
  pub fn printArray(w: *Writer, comptime fmt: []const u8, options: std.fmt.Options, ptr_to_array: anytype, max_depth: usize) Error!void { unreachable; }

  /// Call `std.Io.Writer.printInt(w: *Writer, value: anytype, base: u8, case: std.fmt.Case, options: std.fmt.Options)`. The result type is `Error!void`.
  pub fn printInt(w: *Writer, value: anytype, base: u8, case: std.fmt.Case, options: std.fmt.Options) Error!void { unreachable; }

  /// In general, prefer `printInt` to avoid generic explosion. However this
  /// function may be used when optimal codegen for a particular integer type is
  /// desired.
  pub fn printIntAny(w: *Writer, value: anytype, base: u8, case: std.fmt.Case, options: std.fmt.Options) Error!void { unreachable; }

  /// Call `std.Io.Writer.printAsciiChar(w: *Writer, c: u8, options: std.fmt.Options)`. The result type is `Error!void`.
  pub fn printAsciiChar(w: *Writer, c: u8, options: std.fmt.Options) Error!void { unreachable; }

  /// Call `std.Io.Writer.printAscii(w: *Writer, bytes: []const u8, options: std.fmt.Options)`. The result type is `Error!void`.
  pub fn printAscii(w: *Writer, bytes: []const u8, options: std.fmt.Options) Error!void { unreachable; }

  /// Call `std.Io.Writer.printUnicodeCodepoint(w: *Writer, c: u21)`. The result type is `Error!void`.
  pub fn printUnicodeCodepoint(w: *Writer, c: u21) Error!void { unreachable; }

  /// Uses a larger stack buffer; asserts mode is decimal or scientific.
  pub fn printFloat(w: *Writer, value: anytype, options: std.fmt.Number) Error!void { unreachable; }

  /// Uses a smaller stack buffer; asserts mode is not decimal or scientific.
  pub fn printFloatHexOptions(w: *Writer, value: anytype, options: std.fmt.Number) Error!void { unreachable; }

  /// Call `std.Io.Writer.printFloatHex(w: *Writer, value: anytype, case: std.fmt.Case, opt_precision: ?usize)`. The result type is `Error!void`.
  pub fn printFloatHex(w: *Writer, value: anytype, case: std.fmt.Case, opt_precision: ?usize) Error!void { unreachable; }

  /// The `std.Io.Writer.ByteSizeUnits` enum in `std.Io.Writer`.
  pub const ByteSizeUnits = enum {

    /// This formatter represents the number as multiple of 1000 and uses the SI
    /// measurement units (kB, MB, GB, ...).
    decimal,

    /// This formatter represents the number as multiple of 1024 and uses the IEC
    /// measurement units (KiB, MiB, GiB, ...).
    binary,
  };

  /// Format option `precision` is ignored when `value` is less than 1kB
  pub fn printByteSize(w: *Writer, value: u64, comptime units: ByteSizeUnits, options: std.fmt.Options) Error!void { unreachable; }

  /// Call `std.Io.Writer.invalidFmtError(comptime fmt: []const u8, value: anytype)`. The result type is `noreturn`.
  pub fn invalidFmtError(comptime fmt: []const u8, value: anytype) noreturn { unreachable; }

  /// Call `std.Io.Writer.printHex(w: *Writer, bytes: []const u8, case: std.fmt.Case)`. The result type is `Error!void`.
  pub fn printHex(w: *Writer, bytes: []const u8, case: std.fmt.Case) Error!void { unreachable; }

  /// Call `std.Io.Writer.printBase64(w: *Writer, bytes: []const u8)`. The result type is `Error!void`.
  pub fn printBase64(w: *Writer, bytes: []const u8) Error!void { unreachable; }

  /// Write a single unsigned integer as LEB128 to the given writer.
  pub fn writeUleb128(w: *Writer, value: anytype) Error!void { unreachable; }

  /// Write a single signed integer as LEB128 to the given writer.
  pub fn writeSleb128(w: *Writer, value: anytype) Error!void { unreachable; }

  /// Write a single integer as LEB128 to the given writer.
  pub fn writeLeb128(w: *Writer, value: anytype) Error!void { unreachable; }

  /// Call `std.Io.Writer.failingDrain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
  pub fn failingDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

  /// Call `std.Io.Writer.failingSendFile(w: *Writer, file_reader: *File.Reader, limit: Limit)`. The result type is `FileError!usize`.
  pub fn failingSendFile(w: *Writer, file_reader: *File.Reader, limit: Limit) FileError!usize { unreachable; }

  /// Call `std.Io.Writer.failingRebase(w: *Writer, preserve: usize, capacity: usize)`. The result type is `Error!void`.
  pub fn failingRebase(w: *Writer, preserve: usize, capacity: usize) Error!void { unreachable; }

  /// The `std.Io.Writer.Discarding` struct in `std.Io.Writer`.
  pub const Discarding = struct {

    /// Field of `std.Io.Writer.Discarding` with type `u64`.
    count: u64,

    /// Field of `std.Io.Writer.Discarding` with type `Writer`.
    writer: Writer,

    /// Call `std.Io.Writer.Discarding.init(buffer: []u8)`. The result type is `Discarding`.
    pub fn init(buffer: []u8) Discarding { unreachable; }

    /// Includes buffered data (no need to flush).
    pub fn fullCount(d: *const Discarding) u64 { unreachable; }

    /// Call `std.Io.Writer.Discarding.drain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
    pub fn drain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

    /// Call `std.Io.Writer.Discarding.sendFile(w: *Writer, file_reader: *File.Reader, limit: Limit)`. The result type is `FileError!usize`.
    pub fn sendFile(w: *Writer, file_reader: *File.Reader, limit: Limit) FileError!usize { unreachable; }
  };

  /// Removes the first `n` bytes from `buffer` by shifting buffer contents,
  /// returning how many bytes are left after consuming the entire buffer, or
  /// zero if the entire buffer was not consumed.
  ///
  /// Useful for `VTable.drain` function implementations to implement partial
  /// drains.
  pub fn consume(w: *Writer, n: usize) usize { unreachable; }

  /// Shortcut for setting `end` to zero and returning zero. Equivalent to
  /// calling `consume` with `end`.
  pub fn consumeAll(w: *Writer) usize { unreachable; }

  /// For use when the `Writer` implementation can cannot offer a more efficient
  /// implementation than a basic read/write loop on the file.
  pub fn unimplementedSendFile(w: *Writer, file_reader: *File.Reader, limit: Limit) FileError!usize { unreachable; }

  /// When this function is called it usually means the buffer got full, so it's
  /// time to return an error. However, we still need to make sure all of the
  /// available buffer has been filled. Also, it may be called from `flush` in
  /// which case it should return successfully.
  pub fn fixedDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

  /// Call `std.Io.Writer.unreachableDrain(w: *Writer, data: []const []const u8, splat: usize)`. The result type is `Error!usize`.
  pub fn unreachableDrain(w: *Writer, data: []const []const u8, splat: usize) Error!usize { unreachable; }

  /// Call `std.Io.Writer.unreachableRebase(w: *Writer, preserve: usize, capacity: usize)`. The result type is `Error!void`.
  pub fn unreachableRebase(w: *Writer, preserve: usize, capacity: usize) Error!void { unreachable; }

  /// Call `std.Io.Writer.fromArrayList(array_list: *ArrayList(u8))`. The result type is `Writer`.
  pub fn fromArrayList(array_list: *ArrayList(u8)) Writer { unreachable; }

  /// Call `std.Io.Writer.toArrayList(w: *Writer)`. The result type is `ArrayList(u8)`.
  pub fn toArrayList(w: *Writer) ArrayList(u8) { unreachable; }

  /// Provides a `Writer` implementation based on calling `Hasher.update`, sending
  /// all data also to an underlying `Writer`.
  ///
  /// When using this, the underlying writer is best unbuffered because all
  /// writes are passed on directly to it.
  ///
  /// This implementation makes suboptimal buffering decisions due to being
  /// generic. A better solution will involve creating a writer for each hash
  /// function, where the splat buffer can be tailored to the hash implementation
  /// details.
  ///
  /// Contrast with `Hashing` which terminates the stream pipeline.
  pub fn Hashed(comptime Hasher: type) type { unreachable; }

  /// Provides a `Writer` implementation based on calling `Hasher.update`,
  /// discarding all data.
  ///
  /// This implementation makes suboptimal buffering decisions due to being
  /// generic. A better solution will involve creating a writer for each hash
  /// function, where the splat buffer can be tailored to the hash implementation
  /// details.
  ///
  /// The total number of bytes written is stored in `hasher`.
  ///
  /// Contrast with `Hashed` which also passes the data to an underlying stream.
  pub fn Hashing(comptime Hasher: type) type { unreachable; }

  /// Maintains `Writer` state such that it writes to the unused capacity of an
  /// array list, filling it up completely before making a call through the
  /// vtable, causing a resize. Consequently, the same, optimized, non-generic
  /// machine code that uses `Writer`, such as formatted printing, takes
  /// the hot paths when using this API.
  ///
  /// When using this API, it is not necessary to call `flush`.
  pub const Allocating = struct {

    /// Field of `std.Io.Writer.Allocating` with type `Allocator`.
    allocator: Allocator,

    /// Field of `std.Io.Writer.Allocating` with type `Writer`.
    writer: Writer,

    /// Field of `std.Io.Writer.Allocating` with type `std.mem.Alignment`.
    alignment: std.mem.Alignment,

    /// Call `std.Io.Writer.Allocating.init(allocator: Allocator)`. The result type is `Allocating`.
    pub fn init(allocator: Allocator) Allocating { unreachable; }

    /// Call `std.Io.Writer.Allocating.initAligned(allocator: Allocator, alignment: std.mem.Alignment)`. The result type is `Allocating`.
    pub fn initAligned(allocator: Allocator, alignment: std.mem.Alignment) Allocating { unreachable; }

    /// Call `std.Io.Writer.Allocating.initCapacity(allocator: Allocator, capacity: usize)`. The result type is `error{OutOfMemory}!Allocating`.
    pub fn initCapacity(allocator: Allocator, capacity: usize) error{OutOfMemory}!Allocating { unreachable; }

    /// Call `std.Io.Writer.Allocating.initOwnedSlice(allocator: Allocator, slice: []u8)`. The result type is `Allocating`.
    pub fn initOwnedSlice(allocator: Allocator, slice: []u8) Allocating { unreachable; }

    /// Call `std.Io.Writer.Allocating.initOwnedSliceAligned(allocator: Allocator, comptime alignment: std.mem.Alignment, slice: []align(alignment.toByteUnits()) u8)`. The result type is `Allocating`.
    pub fn initOwnedSliceAligned(allocator: Allocator, comptime alignment: std.mem.Alignment, slice: []align(alignment.toByteUnits()) u8) Allocating { unreachable; }

    /// Replaces `array_list` with empty, taking ownership of the memory.
    pub fn fromArrayList(allocator: Allocator, array_list: *ArrayList(u8)) Allocating { unreachable; }

    /// Replaces `array_list` with empty, taking ownership of the memory.
    pub fn fromArrayListAligned(allocator: Allocator, comptime alignment: std.mem.Alignment, array_list: *std.array_list.Aligned(u8, alignment)) Allocating { unreachable; }

    /// Call `std.Io.Writer.Allocating.deinit(a: *Allocating)`. The result type is `void`.
    pub fn deinit(a: *Allocating) void { unreachable; }

    /// Returns an array list that takes ownership of the allocated memory.
    /// Resets the `Allocating` to an empty state.
    pub fn toArrayList(a: *Allocating) ArrayList(u8) { unreachable; }

    /// Returns an array list that takes ownership of the allocated memory.
    /// Resets the `Allocating` to an empty state.
    pub fn toArrayListAligned(a: *Allocating, comptime alignment: std.mem.Alignment) std.array_list.Aligned(u8, alignment) { unreachable; }

    /// Call `std.Io.Writer.Allocating.ensureUnusedCapacity(a: *Allocating, additional_count: usize)`. The result type is `Allocator.Error!void`.
    pub fn ensureUnusedCapacity(a: *Allocating, additional_count: usize) Allocator.Error!void { unreachable; }

    /// Call `std.Io.Writer.Allocating.ensureTotalCapacity(a: *Allocating, new_capacity: usize)`. The result type is `Allocator.Error!void`.
    pub fn ensureTotalCapacity(a: *Allocating, new_capacity: usize) Allocator.Error!void { unreachable; }

    /// Call `std.Io.Writer.Allocating.ensureTotalCapacityPrecise(a: *Allocating, new_capacity: usize)`. The result type is `Allocator.Error!void`.
    pub fn ensureTotalCapacityPrecise(a: *Allocating, new_capacity: usize) Allocator.Error!void { unreachable; }

    /// Call `std.Io.Writer.Allocating.toOwnedSlice(a: *Allocating)`. The result type is `Allocator.Error![]u8`.
    pub fn toOwnedSlice(a: *Allocating) Allocator.Error![]u8 { unreachable; }

    /// Call `std.Io.Writer.Allocating.toOwnedSliceSentinel(a: *Allocating, comptime sentinel: u8)`. The result type is `Allocator.Error![:sentinel]u8`.
    pub fn toOwnedSliceSentinel(a: *Allocating, comptime sentinel: u8) Allocator.Error![:sentinel]u8 { unreachable; }

    /// Call `std.Io.Writer.Allocating.written(a: *Allocating)`. The result type is `[]u8`.
    pub fn written(a: *Allocating) []u8 { unreachable; }

    /// Call `std.Io.Writer.Allocating.shrinkRetainingCapacity(a: *Allocating, new_len: usize)`. The result type is `void`.
    pub fn shrinkRetainingCapacity(a: *Allocating, new_len: usize) void { unreachable; }

    /// Call `std.Io.Writer.Allocating.clearRetainingCapacity(a: *Allocating)`. The result type is `void`.
    pub fn clearRetainingCapacity(a: *Allocating) void { unreachable; }
  };
};
