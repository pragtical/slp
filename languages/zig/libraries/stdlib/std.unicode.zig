const std = @import("std");

/// Encode, validate and convert Unicode text. Choose UTF routines for scalar values or WTF variants when preserving unpaired surrogates.
pub const unicode = struct {

  /// Use this to replace an unknown, unrecognized, or unrepresentable character.
  ///
  /// See also: https://en.wikipedia.org/wiki/Specials_(Unicode_block)#Replacement_character
  pub const replacement_character: u21 = 0xFFFD;

  /// Use `std.unicode.replacement_character_utf8` from `std.unicode`. Defined as `utf8EncodeComptime(replacement_character)`.
  pub const replacement_character_utf8: [3]u8 = utf8EncodeComptime(replacement_character);

  /// Returns how many bytes the UTF-8 representation would require
  /// for the given codepoint.
  pub fn utf8CodepointSequenceLength(c: u21) !u3 { unreachable; }

  /// Given the first byte of a UTF-8 codepoint,
  /// returns a number 1-4 indicating the total length of the codepoint in bytes.
  /// If this byte does not match the form of a UTF-8 start byte, returns Utf8InvalidStartByte.
  pub fn utf8ByteSequenceLength(first_byte: u8) !u3 { unreachable; }

  /// Encodes the given codepoint into a UTF-8 byte sequence.
  /// c: the codepoint.
  /// out: the out buffer to write to. Must have a len >= utf8CodepointSequenceLength(c).
  /// Errors: if c cannot be encoded in UTF-8.
  /// Returns: the number of bytes written to out.
  pub fn utf8Encode(c: u21, out: []u8) error{ Utf8CannotEncodeSurrogateHalf, CodepointTooLarge }!u3 { unreachable; }

  /// Encode a code point known at compile time into an array sized for its UTF-8 representation.
  pub fn utf8EncodeComptime(comptime c: u21) [ utf8CodepointSequenceLength(c) catch |err| @compileError(@errorName(err)) ]u8 { unreachable; }

  /// Deprecated. This function has an awkward API that is too easy to use incorrectly.
  pub fn utf8Decode(bytes: []const u8) Utf8DecodeError!u21 { unreachable; }

  /// Decode exactly two UTF-8 bytes. Handle invalid continuation bytes and overlong encodings.
  pub fn utf8Decode2(bytes: [2]u8) Utf8Decode2Error!u21 { unreachable; }

  /// Decode a three-byte UTF-8 sequence. Surrogate code points are rejected.
  pub fn utf8Decode3(bytes: [3]u8) Utf8Decode3Error!u21 { unreachable; }

  /// Decode three bytes while permitting a surrogate half for WTF-8 conversions.
  pub fn utf8Decode3AllowSurrogateHalf(bytes: [3]u8) Utf8Decode3AllowSurrogateHalfError!u21 { unreachable; }

  /// Decode a four-byte sequence. Handle invalid encodings and code points outside the Unicode range.
  pub fn utf8Decode4(bytes: [4]u8) Utf8Decode4Error!u21 { unreachable; }

  /// Returns true if the given unicode codepoint can be encoded in UTF-8.
  pub fn utf8ValidCodepoint(value: u21) bool { unreachable; }

  /// Returns the length of a supplied UTF-8 string literal in terms of unicode
  /// codepoints.
  pub fn utf8CountCodepoints(s: []const u8) !usize { unreachable; }

  /// Returns true if the input consists entirely of UTF-8 codepoints
  pub fn utf8ValidateSlice(input: []const u8) bool { unreachable; }

  /// Utf8View iterates the code points of a utf-8 encoded string.
  ///
  /// ```
  /// var utf8 = (try std.unicode.Utf8View.init("hi there")).iterator();
  /// while (utf8.nextCodepointSlice()) |codepoint| {
  ///   std.debug.print("got codepoint {s}\n", .{codepoint});
  /// }
  /// ```
  pub const Utf8View = struct {

    /// Field of `std.unicode.Utf8View` with type `[]const u8`.
    bytes: []const u8,

    /// Call `std.unicode.Utf8View.init(s: []const u8)`. The result type is `!Utf8View`.
    pub fn init(s: []const u8) !Utf8View { unreachable; }

    /// Call `std.unicode.Utf8View.initUnchecked(s: []const u8)`. The result type is `Utf8View`.
    pub fn initUnchecked(s: []const u8) Utf8View { unreachable; }

    /// Call `std.unicode.Utf8View.initComptime(comptime s: []const u8)`. The result type is `Utf8View`.
    pub fn initComptime(comptime s: []const u8) Utf8View { unreachable; }

    /// Call `std.unicode.Utf8View.iterator(s: Utf8View)`. The result type is `Utf8Iterator`.
    pub fn iterator(s: Utf8View) Utf8Iterator { unreachable; }
  };

  /// The `std.unicode.Utf8Iterator` struct in `std.unicode`.
  pub const Utf8Iterator = struct {

    /// Field of `std.unicode.Utf8Iterator` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.unicode.Utf8Iterator` with type `usize`.
    i: usize,

    /// Call `std.unicode.Utf8Iterator.nextCodepointSlice(it: *Utf8Iterator)`. The result type is `?[]const u8`.
    pub fn nextCodepointSlice(it: *Utf8Iterator) ?[]const u8 { unreachable; }

    /// Call `std.unicode.Utf8Iterator.nextCodepoint(it: *Utf8Iterator)`. The result type is `?u21`.
    pub fn nextCodepoint(it: *Utf8Iterator) ?u21 { unreachable; }

    /// Look ahead at the next n codepoints without advancing the iterator.
    /// If fewer than n codepoints are available, then return the remainder of the string.
    pub fn peek(it: *Utf8Iterator, n: usize) []const u8 { unreachable; }

    /// Look ahead at the next codepoint without advancing the iterator.
    /// If no codepoints exist, then returns null.
    pub fn peekCodepoint(it: *Utf8Iterator) ?u21 { unreachable; }
  };

  /// Check whether a UTF-16 unit can start a surrogate pair. A low surrogate must follow it.
  pub fn utf16IsHighSurrogate(c: u16) bool { unreachable; }

  /// Test whether a UTF-16 unit is the trailing half of a surrogate pair.
  pub fn utf16IsLowSurrogate(c: u16) bool { unreachable; }

  /// Returns how many code units the UTF-16 representation would require
  /// for the given codepoint.
  pub fn utf16CodepointSequenceLength(c: u21) !u2 { unreachable; }

  /// Given the first code unit of a UTF-16 codepoint, returns a number 1-2
  /// indicating the total length of the codepoint in UTF-16 code units.
  /// If this code unit does not match the form of a UTF-16 start code unit, returns Utf16InvalidStartCodeUnit.
  pub fn utf16CodeUnitSequenceLength(first_code_unit: u16) !u2 { unreachable; }

  /// Decodes the codepoint encoded in the given pair of UTF-16 code units.
  /// Asserts that `surrogate_pair.len >= 2` and that the first code unit is a high surrogate.
  /// If the second code unit is not a low surrogate, error.ExpectedSecondSurrogateHalf is returned.
  pub fn utf16DecodeSurrogatePair(surrogate_pair: []const u16) !u21 { unreachable; }

  /// The `std.unicode.Utf16LeIterator` struct in `std.unicode`.
  pub const Utf16LeIterator = struct {

    /// Field of `std.unicode.Utf16LeIterator` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.unicode.Utf16LeIterator` with type `usize`.
    i: usize,

    /// Call `std.unicode.Utf16LeIterator.init(s: []const u16)`. The result type is `Utf16LeIterator`.
    pub fn init(s: []const u16) Utf16LeIterator { unreachable; }

    /// Use `std.unicode.Utf16LeIterator.NextCodepointError` from `std.unicode.Utf16LeIterator`. Defined as `error{ DanglingSurrogateHalf, ExpectedSecondSurrogateHalf, UnexpectedSecondSurrogateHalf }`.
    pub const NextCodepointError = error{ DanglingSurrogateHalf, ExpectedSecondSurrogateHalf, UnexpectedSecondSurrogateHalf };

    /// Call `std.unicode.Utf16LeIterator.nextCodepoint(it: *Utf16LeIterator)`. The result type is `NextCodepointError!?u21`.
    pub fn nextCodepoint(it: *Utf16LeIterator) NextCodepointError!?u21 { unreachable; }
  };

  /// Returns the length of a supplied UTF-16 string literal in terms of unicode
  /// codepoints.
  pub fn utf16CountCodepoints(utf16le: []const u16) !usize { unreachable; }

  /// Return a Formatter for a (potentially ill-formed) UTF-8 string.
  /// Ill-formed UTF-8 byte sequences are replaced by the replacement character (U+FFFD)
  /// according to "U+FFFD Substitution of Maximal Subparts" from Chapter 3 of
  /// the Unicode standard, and as specified by https://encoding.spec.whatwg.org/#utf-8-decoder
  pub fn fmtUtf8(utf8: []const u8) std.fmt.Alt([]const u8, formatUtf8) { unreachable; }

  /// Use `std.unicode.Utf16LeToUtf8AllocError` from `std.unicode`. Defined as `Allocator.Error || Utf16LeToUtf8Error`.
  pub const Utf16LeToUtf8AllocError = Allocator.Error || Utf16LeToUtf8Error;

  /// Append UTF-8 bytes converted from little-endian UTF-16 to the supplied growable list.
  pub fn utf16LeToUtf8ArrayList(result: *std.array_list.Managed(u8), utf16le: []const u16) Utf16LeToUtf8AllocError!void { unreachable; }

  /// Caller owns returned memory.
  pub fn utf16LeToUtf8Alloc(allocator: Allocator, utf16le: []const u16) Utf16LeToUtf8AllocError![]u8 { unreachable; }

  /// Caller owns returned memory.
  pub fn utf16LeToUtf8AllocZ(allocator: Allocator, utf16le: []const u16) Utf16LeToUtf8AllocError![:0]u8 { unreachable; }

  /// Use `std.unicode.Utf16LeToUtf8Error` from `std.unicode`. Defined as `Utf16LeIterator.NextCodepointError`.
  pub const Utf16LeToUtf8Error = Utf16LeIterator.NextCodepointError;

  /// Transcode into a caller-provided byte buffer and return the byte count. Reserve sufficient space for the encoded text.
  pub fn utf16LeToUtf8(utf8: []u8, utf16le: []const u16) Utf16LeToUtf8Error!usize { unreachable; }

  /// Decode UTF-8 and append little-endian UTF-16 code units to the supplied list.
  pub fn utf8ToUtf16LeArrayList(result: *std.array_list.Managed(u16), utf8: []const u8) error{ InvalidUtf8, OutOfMemory }!void { unreachable; }

  /// Allocate and return little-endian UTF-16 text. Free the slice with the original allocator.
  pub fn utf8ToUtf16LeAlloc(allocator: Allocator, utf8: []const u8) error{ InvalidUtf8, OutOfMemory }![]u16 { unreachable; }

  /// Allocate UTF-16 text with a trailing zero for native interfaces. Free the returned slice with the same allocator.
  pub fn utf8ToUtf16LeAllocZ(allocator: Allocator, utf8: []const u8) error{ InvalidUtf8, OutOfMemory }![:0]u16 { unreachable; }

  /// Returns index of next character. If exact fit, returned index equals output slice length.
  /// Assumes there is enough space for the output.
  pub fn utf8ToUtf16Le(utf16le: []u16, utf8: []const u8) error{InvalidUtf8}!usize { unreachable; }

  /// Write UTF-16 code units into the destination using the compile-time surrogate policy. The result counts code units.
  pub fn utf8ToUtf16LeImpl(utf16le: []u16, utf8: []const u8, comptime surrogates: Surrogates) !usize { unreachable; }

  /// Converts a UTF-8 string literal into a UTF-16LE string literal.
  pub fn utf8ToUtf16LeStringLiteral(comptime utf8: []const u8) *const [calcUtf16LeLen(utf8) catch |err| @compileError(err):0]u16 { unreachable; }

  /// Converts a WTF-8 string literal into a WTF-16LE string literal.
  pub fn wtf8ToWtf16LeStringLiteral(comptime wtf8: []const u8) *const [calcWtf16LeLen(wtf8) catch |err| @compileError(err):0]u16 { unreachable; }

  /// Calculate the required UTF-16 code unit count under the selected surrogate policy before allocating a destination.
  pub fn calcUtf16LeLenImpl(utf8: []const u8, comptime surrogates: Surrogates) !usize { unreachable; }

  /// Returns length in UTF-16LE of UTF-8 slice as length of []u16.
  /// Length in []u8 is 2*len16.
  pub fn calcUtf16LeLen(utf8: []const u8) CalcUtf16LeLenError!usize { unreachable; }

  /// Returns length in WTF-16LE of WTF-8 slice as length of []u16.
  /// Length in []u8 is 2*len16.
  pub fn calcWtf16LeLen(wtf8: []const u8) CalcWtf16LeLenError!usize { unreachable; }

  /// Return a Formatter for a (potentially ill-formed) UTF-16 LE string,
  /// which will be converted to UTF-8 during formatting.
  /// Unpaired surrogates are replaced by the replacement character (U+FFFD).
  pub fn fmtUtf16Le(utf16le: []const u16) std.fmt.Alt([]const u16, formatUtf16Le) { unreachable; }

  /// Returns true if the codepoint is a surrogate (U+DC00 to U+DFFF)
  pub fn isSurrogateCodepoint(c: u21) bool { unreachable; }

  /// Encodes the given codepoint into a WTF-8 byte sequence.
  /// c: the codepoint.
  /// out: the out buffer to write to. Must have a len >= utf8CodepointSequenceLength(c).
  /// Errors: if c cannot be encoded in WTF-8.
  /// Returns: the number of bytes written to out.
  pub fn wtf8Encode(c: u21, out: []u8) error{CodepointTooLarge}!u3 { unreachable; }

  /// Deprecated. This function has an awkward API that is too easy to use incorrectly.
  pub fn wtf8Decode(bytes: []const u8) Wtf8DecodeError!u21 { unreachable; }

  /// Returns true if the input consists entirely of WTF-8 codepoints
  /// (all the same restrictions as UTF-8, but allows surrogate codepoints
  /// U+D800 to U+DFFF).
  /// Does not check for well-formed WTF-8, meaning that this function
  /// does not check that all surrogate halves are unpaired.
  pub fn wtf8ValidateSlice(input: []const u8) bool { unreachable; }

  /// Wtf8View iterates the code points of a WTF-8 encoded string,
  /// including surrogate halves.
  ///
  /// ```
  /// var wtf8 = (try std.unicode.Wtf8View.init("hi there")).iterator();
  /// while (wtf8.nextCodepointSlice()) |codepoint| {
  ///   // note: codepoint could be a surrogate half which is invalid
  ///   // UTF-8, avoid printing or otherwise sending/emitting this directly
  /// }
  /// ```
  pub const Wtf8View = struct {

    /// Field of `std.unicode.Wtf8View` with type `[]const u8`.
    bytes: []const u8,

    /// Call `std.unicode.Wtf8View.init(s: []const u8)`. The result type is `error{InvalidWtf8}!Wtf8View`.
    pub fn init(s: []const u8) error{InvalidWtf8}!Wtf8View { unreachable; }

    /// Call `std.unicode.Wtf8View.initUnchecked(s: []const u8)`. The result type is `Wtf8View`.
    pub fn initUnchecked(s: []const u8) Wtf8View { unreachable; }

    /// Call `std.unicode.Wtf8View.initComptime(comptime s: []const u8)`. The result type is `Wtf8View`.
    pub fn initComptime(comptime s: []const u8) Wtf8View { unreachable; }

    /// Call `std.unicode.Wtf8View.iterator(s: Wtf8View)`. The result type is `Wtf8Iterator`.
    pub fn iterator(s: Wtf8View) Wtf8Iterator { unreachable; }
  };

  /// Asserts that `bytes` is valid WTF-8
  pub const Wtf8Iterator = struct {

    /// Field of `std.unicode.Wtf8Iterator` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.unicode.Wtf8Iterator` with type `usize`.
    i: usize,

    /// Call `std.unicode.Wtf8Iterator.nextCodepointSlice(it: *Wtf8Iterator)`. The result type is `?[]const u8`.
    pub fn nextCodepointSlice(it: *Wtf8Iterator) ?[]const u8 { unreachable; }

    /// Call `std.unicode.Wtf8Iterator.nextCodepoint(it: *Wtf8Iterator)`. The result type is `?u21`.
    pub fn nextCodepoint(it: *Wtf8Iterator) ?u21 { unreachable; }

    /// Look ahead at the next n codepoints without advancing the iterator.
    /// If fewer than n codepoints are available, then return the remainder of the string.
    pub fn peek(it: *Wtf8Iterator, n: usize) []const u8 { unreachable; }

    /// Look ahead at the next codepoint without advancing the iterator.
    /// If no codepoints exist, then returns null.
    pub fn peekCodepoint(it: *Wtf8Iterator) ?u21 { unreachable; }
  };

  /// Append encoded WTF-8 bytes to an existing list, retaining unpaired UTF-16 surrogate units.
  pub fn wtf16LeToWtf8ArrayList(result: *std.array_list.Managed(u8), utf16le: []const u16) Allocator.Error!void { unreachable; }

  /// Caller must free returned memory.
  pub fn wtf16LeToWtf8Alloc(allocator: Allocator, wtf16le: []const u16) Allocator.Error![]u8 { unreachable; }

  /// Caller must free returned memory.
  pub fn wtf16LeToWtf8AllocZ(allocator: Allocator, wtf16le: []const u16) Allocator.Error![:0]u8 { unreachable; }

  /// Write WTF-8 into a caller-supplied slice. The returned length counts bytes written.
  pub fn wtf16LeToWtf8(wtf8: []u8, wtf16le: []const u16) usize { unreachable; }

  /// Append little-endian code units to a growable list while preserving isolated surrogate values.
  pub fn wtf8ToWtf16LeArrayList(result: *std.array_list.Managed(u16), wtf8: []const u8) error{ InvalidWtf8, OutOfMemory }!void { unreachable; }

  /// Allocate a little-endian WTF-16 buffer, preserving unpaired surrogates. The caller owns the allocation.
  pub fn wtf8ToWtf16LeAlloc(allocator: Allocator, wtf8: []const u8) error{ InvalidWtf8, OutOfMemory }![]u16 { unreachable; }

  /// Convert to a zero-terminated little-endian WTF-16 allocation for native path APIs.
  pub fn wtf8ToWtf16LeAllocZ(allocator: Allocator, wtf8: []const u8) error{ InvalidWtf8, OutOfMemory }![:0]u16 { unreachable; }

  /// Returns index of next character. If exact fit, returned index equals output slice length.
  /// Assumes there is enough space for the output.
  pub fn wtf8ToWtf16Le(wtf16le: []u16, wtf8: []const u8) error{InvalidWtf8}!usize { unreachable; }

  /// Surrogate codepoints (U+D800 to U+DFFF) are replaced by the Unicode replacement
  /// character (U+FFFD).
  /// All surrogate codepoints and the replacement character are encoded as three
  /// bytes, meaning the input and output slices will always be the same length.
  /// In-place conversion is supported when `utf8` and `wtf8` refer to the same slice.
  /// Note: If `wtf8` is entirely composed of well-formed UTF-8, then no conversion is necessary.
  ///       `utf8ValidateSlice` can be used to check if lossy conversion is worthwhile.
  /// If `wtf8` is not valid WTF-8, then `error.InvalidWtf8` is returned.
  pub fn wtf8ToUtf8Lossy(utf8: []u8, wtf8: []const u8) error{InvalidWtf8}!void { unreachable; }

  /// Allocate valid UTF-8 text, replacing unpaired surrogates with the Unicode replacement character.
  pub fn wtf8ToUtf8LossyAlloc(allocator: Allocator, wtf8: []const u8) error{ InvalidWtf8, OutOfMemory }![]u8 { unreachable; }

  /// Produce zero-terminated UTF-8 with replacement characters for isolated surrogates. Free with the supplied allocator.
  pub fn wtf8ToUtf8LossyAllocZ(allocator: Allocator, wtf8: []const u8) error{ InvalidWtf8, OutOfMemory }![:0]u8 { unreachable; }

  /// The `std.unicode.Wtf16LeIterator` struct in `std.unicode`.
  pub const Wtf16LeIterator = struct {

    /// Field of `std.unicode.Wtf16LeIterator` with type `[]const u8`.
    bytes: []const u8,

    /// Field of `std.unicode.Wtf16LeIterator` with type `usize`.
    i: usize,

    /// Call `std.unicode.Wtf16LeIterator.init(s: []const u16)`. The result type is `Wtf16LeIterator`.
    pub fn init(s: []const u16) Wtf16LeIterator { unreachable; }

    /// If the next codepoint is encoded by a surrogate pair, returns the
    /// codepoint that the surrogate pair represents.
    /// If the next codepoint is an unpaired surrogate, returns the codepoint
    /// of the unpaired surrogate.
    pub fn nextCodepoint(it: *Wtf16LeIterator) ?u21 { unreachable; }
  };

  /// Returns the length, in bytes, that would be necessary to encode the
  /// given WTF-16 LE slice as WTF-8.
  pub fn calcWtf8Len(wtf16le: []const u16) usize { unreachable; }
};
