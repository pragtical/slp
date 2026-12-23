// `encoding.cbor` is an RFC 8949 Concise Binary Object Representation codec.
module cbor

  // Magic prefix `d9d9f7` produced when wrapping any value in tag 55799.
  pub const self_describe_prefix
  // Tag base16 hint in `encoding.cbor`, defined as `u64(23)`.
  pub const tag_base16_hint
  // Tag base64 in `encoding.cbor`, defined as `u64(34)`.
  pub const tag_base64
  // Tag base64 hint in `encoding.cbor`, defined as `u64(22)`.
  pub const tag_base64_hint
  // Tag base64url in `encoding.cbor`, defined as `u64(33)`.
  pub const tag_base64url
  // Tag base64url hint in `encoding.cbor`, defined as `u64(21)`.
  pub const tag_base64url_hint

  // [exponent, mantissa] with base 2
  pub const tag_bigfloat

  // RFC 3339 date/time text string
  pub const tag_date_time

  // [exponent, mantissa] with base 10
  pub const tag_decimal_fraction

  // byte string holding well-formed CBOR
  pub const tag_embedded_cbor

  // POSIX epoch seconds (int or float)
  pub const tag_epoch

  // byte string, -(1 + n)
  pub const tag_negative_bignum

  // CBOR magic prefix
  pub const tag_self_describe

  // byte string, big-endian magnitude
  pub const tag_unsigned_bignum

  // RFC 3986 URI as text string
  pub const tag_uri

  // FloatBits records which IEEE 754 width the float was originally encoded
  // at. The encoder honours this when re-emitting a Value, so round-tripping
  // preserves the original byte width.
  pub enum FloatBits

  // Kind classifies the next item without consuming it. Useful to branch
  // before committing to a typed read.
  pub enum Kind

  // msg formats an IntRangeError for `IError.msg()`.
  pub fn (s IntRangeError) msg() string

  // msg formats an InvalidUtf8Error for `IError.msg()`.
  pub fn (s InvalidUtf8Error) msg() string

  // msg formats a MalformedError for `IError.msg()`.
  pub fn (s MalformedError) msg() string

  // msg formats a MaxDepthError for `IError.msg()`.
  pub fn (s MaxDepthError) msg() string

  // bytes returns the encoded buffer. The returned slice aliases the
  // Packer's storage — clone it if you keep using the Packer. This is a
  // low-level accessor that does NOT verify the buffer holds a complete
  // item; if you opened an indefinite-length container without closing
  // it, the bytes will be malformed. Use `pack_to` (or `encode[T]`) for
  // the validated path, or call `is_complete()` yourself.
  pub fn (s Packer) bytes() []u8

  // is_complete reports whether the buffer holds a sequence of fully
  // closed items. False while an indefinite-length array, map, text, or
  // bytes container is still open (waiting for `pack_break`).
  pub fn (s Packer) is_complete() bool

  // pack encodes `val` into the packer's buffer using compile-time dispatch.
  pub fn (s Packer) pack(val T) !

  // pack_array_header writes the prefix for a definite-length array.
  pub fn (s Packer) pack_array_header(n u64)

  // pack_array_indef opens an indefinite-length array. Close with `pack_break`.
  pub fn (s Packer) pack_array_indef() !

  // pack_bool emits the simple value 20 (false) or 21 (true).
  pub fn (s Packer) pack_bool(v bool)

  // pack_break writes the break stop code 0xff that terminates the most
  // recently opened indefinite-length item. Errors when no item is open
  // (the byte 0xff is otherwise reserved and emitting one would corrupt
  // the stream).
  pub fn (s Packer) pack_break() !

  // pack_bytes writes a byte string (major type 2).
  pub fn (s Packer) pack_bytes(b []u8)

  // pack_bytes_indef opens an indefinite-length byte string. Each chunk
  // must be a definite-length byte string; close with `pack_break`.
  pub fn (s Packer) pack_bytes_indef() !

  // pack_float emits the shortest IEEE 754 width that preserves the value,
  // per RFC 8949 §4.2.2. NaN serialises as the canonical quiet NaN
  // (0xf97e00), not the original payload.
  pub fn (s Packer) pack_float(v f64)

  // pack_float16_bits always emits a 2-byte IEEE 754 float.
  pub fn (s Packer) pack_float16_bits(bits u16)

  // pack_float32 always emits a 4-byte IEEE 754 float.
  pub fn (s Packer) pack_float32(v f32)

  // pack_float64 always emits an 8-byte IEEE 754 float.
  pub fn (s Packer) pack_float64(v f64)

  // pack_int picks the right major type for a signed integer.
  // For values below i64.min that can still fit -1-u64, prefer
  // `pack_negative_arg`.
  pub fn (s Packer) pack_int(v i64)

  // pack_map_header writes the prefix for a definite-length map. The
  // argument is the number of *pairs*, not items.
  pub fn (s Packer) pack_map_header(n u64)

  // pack_map_indef opens an indefinite-length map. Close with `pack_break`.
  pub fn (s Packer) pack_map_indef() !

  // pack_negative_arg writes a major type 1 value where the encoded
  // argument is `arg` and the represented integer is `-1 - arg`. Lets you
  // emit values down to -2^64 (the lower bound of CBOR negative ints).
  pub fn (s Packer) pack_negative_arg(arg u64)

  // pack_null emits CBOR null (simple value 22, byte 0xf6).
  pub fn (s Packer) pack_null()

  // pack_raw appends a RawMessage's bytes to the Packer without re-encoding.
  // An empty RawMessage is rejected: emitting zero bytes would silently
  // drop the slot when the value is a struct field or array element,
  // shifting every subsequent item by one — almost always a caller bug.
  pub fn (s Packer) pack_raw(raw RawMessage) !

  // pack_simple emits a CBOR simple value. Values 0..23 use the inline
  // form, values 32..255 use the 1-byte trailer form. Values 24..31 are
  // not well-formed per RFC 8949 §3.3 and are rejected here.
  pub fn (s Packer) pack_simple(v u8) !

  // pack_tag writes a tag header (major type 6). The next packed item is
  // the tag's content.
  pub fn (s Packer) pack_tag(number u64)

  // pack_text writes a UTF-8 text string (major type 3). Single-shot
  // reservation: the head + payload bytes are appended via one capacity
  // check and one memcpy.
  pub fn (s Packer) pack_text(s string)

  // pack_text_indef opens an indefinite-length text string. Each chunk
  // must be a definite-length text string; close with `pack_break`.
  pub fn (s Packer) pack_text_indef() !

  // pack_to is the streaming sibling of `encode_to`, for users who built
  // their payload manually via the `Packer` API. Errors if any
  // indefinite-length container is still open — emitting half-closed
  // CBOR would produce a payload no decoder can parse.
  pub fn (s Packer) pack_to(mut w io.Writer) !

  // pack_uint emits a CBOR unsigned-integer (major type 0). Covers the
  // full u64 range, including values above i64.max.
  pub fn (s Packer) pack_uint(v u64)

  // pack_undefined emits CBOR undefined (simple value 23, byte 0xf7).
  pub fn (s Packer) pack_undefined()

  // pack_value emits an arbitrary `Value` tree, honouring the original
  // float width hint. Map keys are sorted when `opts.canonical` is set.
  // Returns an error if the tree is malformed (e.g. a `Tag` with no
  // content) — silently emitting a placeholder would corrupt round-trips.
  pub fn (s Packer) pack_value(v Value) !

  // reserve grows the buffer's capacity by at least `n` bytes. Useful
  // before a string/binary write of known length to skip per-byte growth.
  pub fn (s Packer) reserve(n int)

  // reset clears the buffer for reuse. The capacity is preserved, so this
  // is the fast path for high-throughput senders.
  pub fn (s Packer) reset()

  // content returns the Value enclosed by a Tag, or `Null{}` if missing.
  pub fn (s Tag) content() Value

  // msg formats a TypeMismatchError for `IError.msg()`.
  pub fn (s TypeMismatchError) msg() string

  // msg formats an UnexpectedEofError for `IError.msg()`.
  pub fn (s UnexpectedEofError) msg() string

  // msg formats an UnknownFieldError for `IError.msg()`.
  pub fn (s UnknownFieldError) msg() string

  // done reports whether the unpacker has consumed every byte.
  pub fn (s Unpacker) done() bool

  // expect_break consumes a single 0xff break code; errors otherwise.
  pub fn (s Unpacker) expect_break() !

  // peek_break reports whether the next byte is the break stop code.
  pub fn (s Unpacker) peek_break() bool

  // peek_kind classifies the next item without consuming any input.
  pub fn (s Unpacker) peek_kind() !Kind

  // remaining returns the number of unread bytes.
  pub fn (s Unpacker) remaining() int

  // skip_value advances past one complete CBOR value without allocating.
  // Honours the depth cap so adversarial deeply-nested input cannot blow
  // the stack.
  pub fn (s Unpacker) skip_value() !

  // unpack reads one CBOR value from the buffer and converts it to T.
  pub fn (s Unpacker) unpack() !T

  // unpack_array_header reads the prefix of an array. Returns the count
  // for definite-length arrays, or -1 for indefinite-length arrays (the
  // caller then loops until peek_kind() == .break_code and consumes the
  // break with `expect_break`).
  pub fn (s Unpacker) unpack_array_header() !i64

  // unpack_bool reads a CBOR boolean (simple 20/21). Position is rolled
  // back on a type mismatch so callers can branch on `peek_kind` and try
  // a different read.
  pub fn (s Unpacker) unpack_bool() !bool

  // unpack_bytes reads a definite or indefinite-length byte string. The
  // returned slice is a clone, safe to retain after the unpacker is freed.
  pub fn (s Unpacker) unpack_bytes() ![]u8

  // unpack_float reads a CBOR float of any width (half/single/double) and
  // returns it as f64.
  pub fn (s Unpacker) unpack_float() !f64

  // unpack_int reads any CBOR integer (major type 0 or 1) into i64. Errors
  // when the magnitude exceeds i64 range; use `unpack_int_full` to pull
  // values as u64 with a separate sign flag.
  pub fn (s Unpacker) unpack_int() !i64

  // unpack_int_full returns (negative, magnitude). For unsigned values
  // negative=false and magnitude is the raw u64. For negative values
  // negative=true and magnitude is the encoded argument (the integer
  // itself is `-1 - magnitude`).
  pub fn (s Unpacker) unpack_int_full() !(bool, u64)

  // unpack_map_header reads the prefix of a map. Returns pair count or -1
  // for indefinite-length maps.
  pub fn (s Unpacker) unpack_map_header() !i64

  // unpack_null consumes a CBOR null (0xf6) or errors with type mismatch.
  // Position is rolled back on mismatch (same convention as unpack_bool).
  pub fn (s Unpacker) unpack_null() !

  // unpack_raw captures the bytes of the next value without building a
  // Value tree. Returns an owned clone, safe to outlive the unpacker.
  pub fn (s Unpacker) unpack_raw() !RawMessage

  // unpack_simple reads a simple value (0..255). Bool/null/undefined are
  // also simple values; this method returns the raw u8.
  pub fn (s Unpacker) unpack_simple() !u8

  // unpack_tag reads a tag header and returns the tag number. The caller
  // must follow up by reading the tag content. Position is rolled back
  // on any error so callers can branch on `peek_kind` and try a different
  // read.
  pub fn (s Unpacker) unpack_tag() !u64

  // unpack_text reads a definite or indefinite-length text string. The
  // returned string owns its bytes (it's a clone of the input slice).
  // UTF-8 validation runs unless `DecodeOpts.validate_utf8` is false.
  pub fn (s Unpacker) unpack_text() !string

  // unpack_uint reads a non-negative integer (major type 0). Errors on
  // negatives, floats, or other major types. Position is rolled back on
  // any error so callers can branch on `peek_kind` and try a different
  // read (same convention as `unpack_bool` / `unpack_text`).
  pub fn (s Unpacker) unpack_uint() !u64

  // unpack_value materialises one CBOR data item as a Value.
  pub fn (s Unpacker) unpack_value() !Value

  // as_array returns the elements of an Array, or none.
  pub fn (s Value) as_array() ?[]Value

  // as_bool returns the boolean value, or none if v isn't a Bool.
  pub fn (s Value) as_bool() ?bool

  // as_bytes returns the byte-string payload, or none if v isn't Bytes.
  pub fn (s Value) as_bytes() ?[]u8

  // as_float returns the f64 value, or none if v isn't a FloatNum.
  pub fn (s Value) as_float() ?f64

  // as_int returns the value as an i64 when it fits, or none otherwise.
  // Returns none for FloatNum, Text, etc.
  //
  // CBOR negative integers represent `-1 - magnitude`, so magnitude
  // `2^63 - 1` maps to i64::min and magnitude `2^63` would map to
  // `-2^63 - 1` — outside i64 range — hence the strict ">" cutoff for
  // negatives. Use `as_uint` plus the `negative` flag to recover the
  // full -2^64..2^64-1 CBOR range.
  pub fn (s Value) as_int() ?i64

  // as_map returns the pairs of a Map, or none.
  pub fn (s Value) as_map() ?[]MapPair

  // as_string returns the text-string value, or none if v isn't Text.
  pub fn (s Value) as_string() ?string

  // as_tag returns (number, content) of a Tag, or none.
  pub fn (s Value) as_tag() ?(u64, Value)

  // as_uint returns the value as a u64 if it's a non-negative integer, else none.
  pub fn (s Value) as_uint() ?u64

  // at returns the element at `index` of an Array.
  pub fn (s Value) at(index int) ?Value

  // get does a linear lookup of a string-keyed entry in a Map.
  // O(n) — for hot paths decode into a typed struct or `map[string]V`.
  pub fn (s Value) get(key string) ?Value

  // is_nil returns true if v is the CBOR `null` value.
  pub fn (s Value) is_nil() bool

  // is_undefined returns true if v is the CBOR `undefined` value.
  pub fn (s Value) is_undefined() bool

  // len returns the length of an Array, Map, Text, or Bytes value, or 0.
  pub fn (s Value) len() int

  // decode parses CBOR bytes into a value of type T. Rejects extra bytes
  // after the top-level item by default — callers feeding a buffer that
  // holds multiple concatenated items (or that may carry an unrelated
  // suffix) must opt in via `DecodeOpts.allow_trailing_bytes = true` and
  // drive an `Unpacker` themselves.
  //
  // A leading self-describe tag (`d9 d9 f7`, RFC 8949 §3.4.6) is stripped
  // transparently so payloads encoded with `EncodeOpts.self_describe`
  // round-trip through `decode[T]` without the caller having to peel it.
  pub fn decode(data []u8, opts DecodeOpts) !T

  // decode_from reads bytes from `r` until EOF (or until
  // `DecodeOpts.max_stream_bytes` is hit) and decodes a single top-level
  // value. For multi-value streams, use `Unpacker` directly on a
  // pre-buffered slice.
  //
  // Always set `max_stream_bytes` on untrusted readers — otherwise a peer
  // that never sends EOF blocks the call forever.
  pub fn decode_from(mut r io.Reader, opts DecodeOpts) !T

  // encode serialises any V value into CBOR bytes. The returned slice
  // owns its backing buffer (V's GC tracks it) — no copy, so the returned
  // bytes are safe to keep across calls and to pass to other modules.
  pub fn encode(val T, opts EncodeOpts) ![]u8

  // encode_to serialises `val` into an internal buffer, then writes the
  // bytes to `w` in a loop until everything is accepted. Errors on the
  // first I/O failure.
  pub fn encode_to(val T, mut w io.Writer, opts EncodeOpts) !

  // encode_value emits a `Value` tree to a fresh byte slice with default opts.
  pub fn encode_value(v Value, opts EncodeOpts) ![]u8

  // new_bytes wraps a []u8 as a CBOR byte-string Value.
  pub fn new_bytes(b []u8) Value

  // new_float wraps an f64 as a CBOR FloatNum that re-encodes at full
  // precision unless `f64_to_half` / f32 conversion is lossless.
  pub fn new_float(v f64) Value

  // new_int wraps a signed i64 in a Value, picking unsigned vs negative.
  pub fn new_int(n i64) Value

  // new_negative wraps the encoded argument of a major-type-1 value, where
  // the actual integer is -1 - magnitude. Useful when magnitude exceeds i64.
  pub fn new_negative(magnitude u64) Value

  // new_packer builds a Packer with the given options. `opts.initial_cap`
  // reserves the buffer up-front; oversize is harmless, undersize triggers
  // the usual growth policy.
  pub fn new_packer(opts EncodeOpts) Packer

  // new_tag wraps an existing Value with a tag number.
  pub fn new_tag(number u64, content Value) Value

  // new_text wraps a string as a CBOR text Value.
  pub fn new_text(s string) Value

  // new_uint wraps a u64 in a Value (unsigned-int variant).
  pub fn new_uint(n u64) Value

  // new_unpacker constructs an Unpacker over the given byte slice.
  pub fn new_unpacker(data []u8, opts DecodeOpts) Unpacker

  // Marshaler lets a user type control its own CBOR encoding. Returned
  // bytes must be exactly one well-formed CBOR data item — the generic
  // encoder copies them verbatim, so malformed output corrupts the
  // surrounding stream.
  //
  // For example:
  //
  // ```v ignore
  // struct Ipv4 {
  // mut:
  // 	octets [4]u8
  // }
  //
  // pub fn (ip Ipv4) to_cbor() []u8 {
  // 	mut p := cbor.new_packer(cbor.EncodeOpts{})
  // 	p.pack_bytes(ip.octets[..])
  // 	return p.bytes().clone()
  // }
  // ```
  pub interface Marshaler

  // Unmarshaler is the reverse: given the bytes of one CBOR data item,
  // populate the receiver. The slice is already trimmed to exactly one
  // item by the generic decoder.
  //
  // Implementers use a mut receiver:
  //
  // ```v ignore
  // pub fn (mut ip Ipv4) from_cbor(data []u8) ! { ... }
  // ```
  pub interface Unmarshaler

  // Array holds the elements of a CBOR array (major type 4).
  pub struct Array {
  pub:
    // Elements of `Array`. Iterate over `obj.elements` or inspect `obj.elements.len` before indexing.
    elements []Value
  }

  // Bool is the wrapped form of CBOR true/false (simple values 20/21).
  pub struct Bool {
  pub:
    // Flag indicating value for `Bool`. Example initializer: `value: false`.
    value bool
  }

  // Bytes is a CBOR byte string (major type 2).
  pub struct Bytes {
  pub:
    // Data of `Bytes`. Iterate over `obj.data` or inspect `obj.data.len` before indexing.
    data []u8
  }

  // DecodeOpts tunes the decoder. Defaults are conservative: UTF-8 is
  // validated, depth is capped to fend off stack-blow-up payloads, and
  // duplicate map keys are tolerated (callers that need detection turn
  // `deny_duplicate_keys` on).
  pub struct DecodeOpts {
  pub:

    // accept extra bytes after the top-level item
    allow_trailing_bytes bool

    // Map decode rejects repeated keys
    deny_duplicate_keys bool

    // struct decode rejects unmapped keys
    deny_unknown_fields bool

    // Defaults to `256` when omitted from the `DecodeOpts` initializer.
    max_depth int

    // 0 = unbounded for stream readers
    max_stream_bytes int

    // Defaults to `true` when omitted from the `DecodeOpts` initializer.
    validate_utf8 bool
  }

  // EncodeOpts tunes the encoder. Defaults yield RFC 8949 *preferred*
  // serialisation: floats shrink to the shortest IEEE 754 width that
  // preserves their value, headers use the shortest length encoding.
  //
  // Setting `canonical = true` additionally sorts map keys per RFC 8949
  // §4.2.1 (deterministic encoding) — useful for hashing/signing.
  pub struct EncodeOpts {
  pub:

    // sort map keys, definite-length only
    canonical bool

    // Defaults to `64` when omitted from the `EncodeOpts` initializer.
    initial_cap int

    // prepend tag 55799 (`d9 d9 f7`)
    self_describe bool

    // validate_utf8 makes encode[T] reject V `string` payloads that
    // contain non-UTF-8 bytes. Off by default to match the conventional
    // V invariant ("strings are UTF-8") and avoid paying for validation
    // on hot paths. Turn on at trust boundaries when callers may build
    // strings from raw bytes (e.g. `bytestr()`), so the wire stays
    // round-trip-safe against the strict-by-default decoder.
    validate_utf8 bool
  }

  // FloatNum is a CBOR floating-point value (major type 7, additional info
  // 25/26/27). `bits` records the wire width for fidelity on re-encoding;
  // the default `.@none` lets the encoder pick the shortest IEEE 754 width
  // that preserves the value (RFC 8949 §4.2.2 preferred serialisation), so
  // hand-built FloatNum literals don't accidentally lock in 8-byte output.
  pub struct FloatNum {
  pub:
    // Bits of `FloatNum`. Defaults to `.@none`.
    bits FloatBits
    // Value stored in this `FloatNum` entry, represented by `f64`. FloatNum is a CBOR floating-point value (major type 7, additional info 25/26/27).
    value f64
  }

  // IntNum holds the full unsigned/negative CBOR integer range. CBOR allows
  // values from -(2^64) to 2^64-1, which exceeds either i64 or u64 alone, so
  // the sign bit is split out and the magnitude carried as u64:
  //
  // - for unsigned values: `negative` is false, and `magnitude` is the value;
  // - for negative values: `negative` is true, and `magnitude` is the encoded
  //   argument, so the value is `-1 - i64(magnitude)` (when it fits in i64).
  pub struct IntNum {
  pub:
    // Magnitude of `IntNum`. IntNum holds the full unsigned/negative CBOR integer range.
    magnitude u64
    // Flag indicating negative for `IntNum`. Example initializer: `negative: false`.
    negative bool
  }

  // IntRangeError fires when a decoded integer doesn't fit the target type.
  pub struct IntRangeError {
  pub:
    // Position of `IntRangeError`. Used by `msg()`.
    pos int
    // Target of `IntRangeError`. Used by `msg()`.
    target string
    // Value stored in this `IntRangeError` entry, represented by `string`. Used by `msg()`.
    value string
  }

  // InvalidUtf8Error fires when a text-string payload isn't valid UTF-8 and
  // the decoder is configured to validate strings.
  pub struct InvalidUtf8Error {
  pub:
    // Position of `InvalidUtf8Error`. Used by `msg()`.
    pos int
  }

  // MalformedError fires when the byte stream violates RFC 8949 well-formedness.
  pub struct MalformedError {
  pub:
    // Position of `MalformedError`. Used by `msg()`.
    pos int
    // Reason of `MalformedError`. Used by `msg()`.
    reason string
  }

  // Map holds the ordered key/value pairs of a CBOR map (major type 5).
  pub struct Map {
  pub:
    // Pairs of `Map`. Iterate over `obj.pairs` or inspect `obj.pairs.len` before indexing.
    pairs []MapPair
  }

  // MapPair represents one key/value entry in a CBOR map. CBOR allows any
  // data item as a key, so we keep an ordered list of pairs rather than
  // using V's `map[K]V`.
  pub struct MapPair {
  pub:
    // Lookup key identifying the entry in `MapPair`. Returned by `cbor.Value.as_map()`.
    key Value
    // Value stored in this `MapPair` entry, represented by `Value`. Returned by `cbor.Value.as_map()`.
    value Value
  }

  // MaxDepthError fires when nested arrays/maps exceed the configured cap.
  pub struct MaxDepthError {
  pub:
    // Maximum depth tracked by `MaxDepthError`. Example initializer: `max_depth: u.opts.max_depth`. Used by `msg()`.
    max_depth int
    // Position of `MaxDepthError`. Used by `msg()`.
    pos int
  }

  // Null is the wrapped form of CBOR null (simple value 22).
  pub struct Null {
  }

  // Packer accumulates CBOR bytes into an internal buffer. Use `bytes()`
  // to retrieve the wire output, or `reset()` to reuse the buffer for the
  // next message — that's the cheapest way to emit many small frames.
  //
  // `indef_string_open` and `indef_other_depth` track open indefinite-length
  // items so the encoder can reject malformed compositions: nested indef
  // strings, indef array/map inside an indef string (RFC 8949 §3.2.3), or
  // a stray break code.
  pub struct Packer {
  pub:
    // Buffer of `Packer`. Used by `bytes()` and `reset()`.
    buf []u8
    // Options of `Packer`. Used by `reset()` and `pack_value()`.
    opts EncodeOpts
  }

  // RawMessage holds the byte-exact encoding of one CBOR data item as it
  // appeared on the wire. Useful for caching/forwarding code that wants to
  // defer decoding of a nested field.
  //
  // ```v ignore
  // struct Envelope {
  // 	id      int
  // 	payload cbor.RawMessage // bytes preserved as-is
  // }
  //
  // raw := cbor.decode[cbor.RawMessage](bytes)!
  // back := cbor.encode(raw, cbor.EncodeOpts{})! // identical bytes
  // ```
  pub struct RawMessage {
  pub:
    // Data of `RawMessage`. Used by `pack_raw()`.
    data []u8
  }

  // Simple is the catch-all for major type 7 simple values 0..255 not
  // otherwise covered by Bool/Null/Undefined.
  pub struct Simple {
  pub:
    // Value stored in this `Simple` entry, represented by `u8`. Simple is the catch-all for major type 7 simple values 0..255 not otherwise covered by Bool/Null/Undefined.
    value u8
  }

  // Tag wraps a tagged data item (major type 6). The content is stored in
  // a one-element slice rather than as a `&Value` reference: V can box and
  // recurse a sumtype through a slice, while a direct `&Value` field
  // requires manual heap allocation. Use `tag.content()` to access it.
  pub struct Tag {
  pub:
    // Content box of `Tag`. Used by `content()`.
    content_box []Value
    // Number of `Tag`. Tag wraps a tagged data item (major type 6).
    number u64
  }

  // Text is a CBOR text string (major type 3, valid UTF-8).
  pub struct Text {
  pub:
    // Value stored in this `Text` entry, represented by `string`. Text is a CBOR text string (major type 3, valid UTF-8).
    value string
  }

  // TypeMismatchError fires when a typed read finds a different major type.
  pub struct TypeMismatchError {
  pub:
    // Expected of `TypeMismatchError`. Used by `msg()`.
    expected string

    // initial byte
    got u8
    // Position of `TypeMismatchError`. Used by `msg()`.
    pos int
  }

  // Undefined is the wrapped form of CBOR undefined (simple value 23).
  pub struct Undefined {
  }

  // UnexpectedEofError fires when the decoder runs past the end of its input.
  // `need` is i64 so it can represent the full CBOR length range (which is
  // u64 on the wire); huge values are clamped to i64::max for reporting.
  pub struct UnexpectedEofError {
  pub:

    // bytes the decoder was trying to read
    need i64

    // position at which the read began
    pos int

    // bytes actually available
    remaining int
  }

  // UnknownFieldError fires when a struct decoded with `deny_unknown_fields`
  // encounters an unmapped key.
  pub struct UnknownFieldError {
  pub:
    // Name identifying the `UnknownFieldError` entry in `encoding.cbor`. Used by `msg()`.
    name string
    // Position of `UnknownFieldError`. Used by `msg()`.
    pos int
  }

  // Unpacker walks a CBOR byte slice. Operates non-allocating where
  // possible; strings and bytes returned by `unpack_text` / `unpack_bytes`
  // always own their storage so they outlive the input buffer.
  pub struct Unpacker {
  pub:
    // Data of `Unpacker`. Used by `remaining()` and `done()`.
    data []u8
    // Options of `Unpacker`. Returned by `cbor.new_unpacker()`.
    opts DecodeOpts
    // Position of `Unpacker`. Example initializer: `pos: 0`. Used by `remaining()` and `done()`.
    pos int
  }

  // Value is the dynamic representation of any CBOR data item. Use it when
  // the schema isn't known at compile time, when you need to inspect tags,
  // or when keys aren't strings:
  //
  // ```v ignore
  // v := cbor.decode[cbor.Value](bytes)!
  // match v {
  // 	cbor.Text { println(v.value) }
  // 	else { ... }
  // }
  // ```
  //
  // For known schemas prefer `decode[YourStruct]` — it's faster and avoids
  // the heap allocations of building a Value tree.
  pub type Value
