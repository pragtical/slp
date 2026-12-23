// `encoding.protobuf` is the Protocol Buffers binary wire format, in pure V. It has no C dependency and needs no `protoc` at build time.
module protobuf

  // max_field_number is the largest field number a protobuf message can carry.
  // A tag is one varint holding the field number shifted left three bits plus
  // three bits of wire type, and the spec caps the number at 29 bits so the
  // shift can never overflow.
  pub const max_field_number

  // max_varint_bytes bounds a base-128 varint. Sixty-four bits need at most ten
  // 7-bit groups, so an eleventh byte means the input is malformed rather than
  // merely large.
  pub const max_varint_bytes

  // min_field_number is the smallest legal field number. Zero is reserved: a tag
  // of zero would carry no field and no wire type, so it cannot appear.
  pub const min_field_number

  // ProtoScalar names a protobuf scalar type. It exists because a V type does not
  // determine one on its own: `i32` is `int32`, `sint32`, or `sfixed32` depending
  // on the schema, and only the schema knows which.
  pub enum ProtoScalar

  // WireType says how a field's value is laid out on the wire. The low three
  // bits of every field tag carry it, so the numbering is fixed by the protobuf
  // encoding spec and must not be reordered.
  pub enum WireType

  // msg formats a GroupUnsupportedError for `IError.msg()`.
  pub fn (s GroupUnsupportedError) msg() string

  // msg formats an InvalidUtf8Error for `IError.msg()`.
  pub fn (s InvalidUtf8Error) msg() string

  // msg formats a MalformedError for `IError.msg()`.
  pub fn (s MalformedError) msg() string

  // msg formats a MaxDepthError for `IError.msg()`.
  pub fn (s MaxDepthError) msg() string

  // msg formats a MaxLengthError for `IError.msg()`.
  pub fn (s MaxLengthError) msg() string

  // msg formats a MissingFieldError for `IError.msg()`.
  pub fn (s MissingFieldError) msg() string

  // bytes returns the encoded output. The result aliases the packer's buffer, so
  // copy it before reusing the packer.
  pub fn (s Packer) bytes() []u8

  // len returns how many bytes have been written so far.
  pub fn (s Packer) len() int

  // reserve grows the buffer's capacity so at least `n` more bytes fit without
  // reallocating. Call it before a known-size payload write to skip the
  // per-byte growth check that `<<` carries.
  pub fn (s Packer) reserve(n int)

  // reset empties the buffer while keeping its capacity, so a Packer can be
  // reused across messages without reallocating.
  pub fn (s Packer) reset()

  // write_bool writes a `bool` field.
  pub fn (s Packer) write_bool(field_number int, value bool)

  // write_bytes writes a `bytes` field: the length, then the bytes unchanged.
  pub fn (s Packer) write_bytes(field_number int, value []u8)

  // write_double writes a `double` field as the eight little-endian bytes of its
  // IEEE-754 binary64 bit pattern.
  pub fn (s Packer) write_double(field_number int, value f64)

  // write_enum writes an `enum` field. Enums travel as their integer value.
  pub fn (s Packer) write_enum(field_number int, value int)

  // write_fixed32 writes a `fixed32` field as four little-endian bytes.
  pub fn (s Packer) write_fixed32(field_number int, value u32)

  // write_fixed64 writes a `fixed64` field as eight little-endian bytes.
  pub fn (s Packer) write_fixed64(field_number int, value u64)

  // write_float writes a `float` field as the four little-endian bytes of its
  // IEEE-754 binary32 bit pattern.
  pub fn (s Packer) write_float(field_number int, value f32)

  // write_int32 writes an `int32` field. A negative value is sign-extended to 64
  // bits, so it costs ten bytes, which is what the spec requires.
  pub fn (s Packer) write_int32(field_number int, value i32)

  // write_int64 writes an `int64` field, sign-extending a negative value.
  pub fn (s Packer) write_int64(field_number int, value i64)

  // write_len_delimited writes a length-delimited field: the tag, the byte count,
  // then the payload verbatim.
  pub fn (s Packer) write_len_delimited(field_number int, payload []u8)

  // write_message writes an already-encoded message as a length-delimited
  // field. Generated code encodes a nested message into a buffer of its own and
  // splices it in here.
  pub fn (s Packer) write_message(field_number int, encoded []u8)

  // write_packed_bools writes a packed field from `bool` elements.
  pub fn (s Packer) write_packed_bools(field_number int, values []bool)

  // write_packed_doubles writes a packed field from `double` elements.
  pub fn (s Packer) write_packed_doubles(field_number int, values []f64)

  // write_packed_fixed32s writes a packed field from `fixed32` or `sfixed32`
  // elements.
  pub fn (s Packer) write_packed_fixed32s(field_number int, values []u32)

  // write_packed_fixed64s writes a packed field from `fixed64` or `sfixed64`
  // elements.
  pub fn (s Packer) write_packed_fixed64s(field_number int, values []u64)

  // write_packed_floats writes a packed field from `float` elements.
  pub fn (s Packer) write_packed_floats(field_number int, values []f32)

  // write_packed_payload writes a repeated numeric field in the packed form: one
  // tag, one byte count, then every element already encoded back to back with no
  // per-element tag.
  //
  // Packing is the default the spec sets for repeated numeric types, and an empty
  // list still writes the tag and a zero length, which is what keeps a
  // present-but-empty list distinguishable from an absent one.
  //
  // The elements are supplied pre-encoded because a V type does not determine the
  // wire encoding on its own: `i32` is `int32`, `sint32`, or `sfixed32` depending
  // on the schema, and only the schema knows which. `write_packed_varints`,
  // `write_packed_fixed32s` and `write_packed_fixed64s` cover the common cases;
  // generated code builds the payload itself because it knows the schema type.
  pub fn (s Packer) write_packed_payload(field_number int, wire_type WireType, payload []u8)

  // write_packed_sint32s writes a packed field from `sint32` elements, zigzagged.
  pub fn (s Packer) write_packed_sint32s(field_number int, values []i32)

  // write_packed_sint64s writes a packed field from `sint64` elements, zigzagged.
  pub fn (s Packer) write_packed_sint64s(field_number int, values []i64)

  // write_packed_varints writes a packed field from `int32`, `int64`, `uint32`,
  // `uint64`, or enum elements, whose encodings are all plain varints once
  // negative values are sign-extended.
  pub fn (s Packer) write_packed_varints(field_number int, values []u64)

  // write_sfixed32 writes an `sfixed32` field as four little-endian bytes.
  pub fn (s Packer) write_sfixed32(field_number int, value i32)

  // write_sfixed64 writes an `sfixed64` field as eight little-endian bytes.
  pub fn (s Packer) write_sfixed64(field_number int, value i64)

  // write_sint32 writes a `sint32` field, zigzagged so a small negative stays
  // small.
  pub fn (s Packer) write_sint32(field_number int, value i32)

  // write_sint64 writes a `sint64` field, zigzagged.
  pub fn (s Packer) write_sint64(field_number int, value i64)

  // write_string writes a `string` field. With `validate_utf8` set, bytes that
  // are not valid UTF-8 are rejected rather than written, since a decoder on the
  // other end would reject them anyway.
  pub fn (s Packer) write_string(field_number int, value string) !

  // write_tag writes the field tag that introduces a value, without the value
  // itself.
  pub fn (s Packer) write_tag(field_number int, wire_type WireType)

  // write_uint32 writes a `uint32` field.
  pub fn (s Packer) write_uint32(field_number int, value u32)

  // write_uint64 writes a `uint64` field.
  pub fn (s Packer) write_uint64(field_number int, value u64)

  // wire_type returns the wire type a ProtoScalar's values travel as.
  pub fn (s ProtoScalar) wire_type() WireType

  // msg formats an UnexpectedEofError for `IError.msg()`.
  pub fn (s UnexpectedEofError) msg() string

  // msg formats an UnknownFieldError for `IError.msg()`.
  pub fn (s UnknownFieldError) msg() string

  // msg formats an UnknownWireTypeError for `IError.msg()`.
  pub fn (s UnknownWireTypeError) msg() string

  // enter descends into a nested message, failing once the nesting is deeper than
  // the configured bound. Each level of nesting costs only a couple of bytes on
  // the wire, so an unbounded one is a denial of service rather than a big
  // message.
  pub fn (s Unpacker) enter() !

  // eof reports whether the whole input has been consumed.
  pub fn (s Unpacker) eof() bool

  // leave returns from a nested message.
  pub fn (s Unpacker) leave()

  // offset returns the current read offset.
  pub fn (s Unpacker) offset() int

  // read_bool reads a `bool`. Any non-zero value is true, which is what proto3
  // specifies, so a producer that wrote 2 rather than 1 is still understood.
  pub fn (s Unpacker) read_bool() !bool

  // read_bytes reads a `bytes` field. The result aliases the input, so copy it if
  // the input is going away.
  pub fn (s Unpacker) read_bytes() ![]u8

  // read_double reads the eight little-endian bytes of an IEEE-754 binary64.
  pub fn (s Unpacker) read_double() !f64

  // read_enum reads an `enum` varint.
  pub fn (s Unpacker) read_enum() !int

  // read_fixed32 reads four little-endian bytes.
  pub fn (s Unpacker) read_fixed32() !u32

  // read_fixed64 reads eight little-endian bytes.
  pub fn (s Unpacker) read_fixed64() !u64

  // read_float reads the four little-endian bytes of an IEEE-754 binary32.
  pub fn (s Unpacker) read_float() !f32

  // read_int32 reads an `int32` varint, truncating to 32 bits as the spec
  // requires for a value a producer wrote wider than the field allows.
  pub fn (s Unpacker) read_int32() !i32

  // read_int64 reads an `int64` varint.
  pub fn (s Unpacker) read_int64() !i64

  // read_len_delimited reads a byte count and returns the payload it describes.
  // The returned slice aliases the input rather than copying it.
  //
  // The count arrives as a 64-bit value while the host's `int` may be 32 bits, so
  // it is compared against the configured ceiling *before* being cast. Casting
  // first would let a small input name a length that wraps negative, and the
  // resulting slice would be nonsense rather than a clean error.
  pub fn (s Unpacker) read_len_delimited() ![]u8

  // read_sfixed32 reads four little-endian bytes as a signed value.
  pub fn (s Unpacker) read_sfixed32() !i32

  // read_sfixed64 reads eight little-endian bytes as a signed value.
  pub fn (s Unpacker) read_sfixed64() !i64

  // read_sint32 reads a `sint32` varint and unzigzags it.
  pub fn (s Unpacker) read_sint32() !i32

  // read_sint64 reads a `sint64` varint and unzigzags it.
  pub fn (s Unpacker) read_sint64() !i64

  // read_string reads a `string` field. With `validate_utf8` set, bytes that are
  // not valid UTF-8 are rejected; a `string` that fails that check could not be
  // turned into a V `string` meaningfully.
  pub fn (s Unpacker) read_string() !string

  // read_tag reads a field tag, returning the field number and wire type. A tag
  // naming an unassigned wire type is malformed rather than unknown, so it is
  // rejected here instead of being left for the caller to skip.
  pub fn (s Unpacker) read_tag() !(int, WireType)

  // read_uint32 reads a `uint32` varint.
  pub fn (s Unpacker) read_uint32() !u32

  // read_uint64 reads a `uint64` varint.
  pub fn (s Unpacker) read_uint64() !u64

  // read_varint reads one base-128 varint.
  pub fn (s Unpacker) read_varint() !u64

  // remaining returns how many bytes are left unread.
  pub fn (s Unpacker) remaining() int

  // seek moves the read position to `pos`, an offset previously returned by
  // `offset`.
  //
  // It is for a hand-written reader that peeks at a tag to find out which field
  // comes next: when the tag turns out to belong to someone else, seeking back to
  // the offset taken before the peek hands it back to be read again.
  pub fn (s Unpacker) seek(pos int)

  // skip_field advances past a value of `wire_type`, which is how a field this
  // build does not understand gets stepped over. Without it a newer producer
  // would break an older consumer the moment it added a field.
  //
  // With `allow_unknown_fields` off, the field is reported as an
  // UnknownFieldError instead of being skipped.
  pub fn (s Unpacker) skip_field(field_number int, wire_type WireType) !

  // sub returns an Unpacker over a nested message's payload, with the depth
  // carried over and the parent's position left just past the payload. A failure
  // to read the payload is reported here rather than in the sub-reader, so the
  // offset in the error points at the enclosing message.
  pub fn (s Unpacker) sub() !&Unpacker

  // msg formats a WireTypeMismatchError for `IError.msg()`.
  pub fn (s WireTypeMismatchError) msg() string

  // check_wire_type returns a WireTypeMismatchError unless `got` is the wire type
  // a field declared to use `want` would arrive as.
  //
  // A generated codec calls this once per field, so a producer that sends the
  // wrong wire type is reported against the field number instead of having its
  // bytes reinterpreted into a plausible-looking wrong value. A repeated numeric
  // field is the one case where a mismatch is not an error, since it may arrive
  // packed; the generated decoder checks that case itself.
  pub fn check_wire_type(field_number int, got WireType, want WireType) !

  // field_key builds the tag written ahead of a field's value: the field number
  // shifted left three bits, or-ed with the wire type in the low three.
  pub fn field_key(field_number int, wire_type WireType) u64

  // field_key_valid reports whether `field_number` is inside the range the spec
  // allows.
  pub fn field_key_valid(field_number int) bool

  // get_double reads a `double` from the eight little-endian bytes at `pos`,
  // returning the value and the position just past them.
  pub fn get_double(data []u8, pos int) !(f64, int)

  // get_fixed32 reads the four little-endian bytes at `pos`, returning the value
  // and the position just past them.
  pub fn get_fixed32(data []u8, pos int) !(u32, int)

  // get_fixed64 reads the eight little-endian bytes at `pos`, returning the value
  // and the position just past them.
  pub fn get_fixed64(data []u8, pos int) !(u64, int)

  // get_float reads a `float` from the four little-endian bytes at `pos`,
  // returning the value and the position just past them.
  pub fn get_float(data []u8, pos int) !(f32, int)

  // int32_varint returns the varint encoding of `value` as an `int32` reaches the
  // wire. A negative value is sign-extended to sixty-four bits, so it costs ten
  // bytes: that is what the spec mandates, and truncating to 32 bits would turn
  // -1 into a value a reader cannot recover.
  pub fn int32_varint(value i32) u64

  // int64_varint returns the varint encoding of `value` as an `int64` reaches the
  // wire, sign-extending a negative value to the full 64 bits.
  pub fn int64_varint(value i64) u64

  // is_packable reports whether a repeated field of `wt`'s element wire type may
  // use the packed encoding, which is a single length-delimited run of values
  // instead of one tag per value. The spec packs every repeated numeric type and
  // leaves string, bytes, and message unpacked.
  pub fn is_packable(wt WireType) bool

  // new_packer returns a Packer with an empty buffer of `opts.initial_cap`
  // capacity.
  pub fn new_packer(opts EncodeOpts) &Packer

  // new_packer_from returns a Packer whose buffer starts with a copy of `data`,
  // so a message can be appended to an existing one. `data` itself is not
  // modified.
  pub fn new_packer_from(data []u8, opts EncodeOpts) &Packer

  // new_unpacker returns an Unpacker positioned at the start of `data`.
  pub fn new_unpacker(data []u8, opts DecodeOpts) &Unpacker

  // put_double appends `value` as the eight little-endian bytes of its IEEE-754
  // binary64 bit pattern.
  pub fn put_double(mut buf []u8, value f64)

  // put_fixed32 appends `value` as four little-endian bytes, the encoding shared
  // by `fixed32`, `sfixed32`, and `float`.
  pub fn put_fixed32(mut buf []u8, value u32)

  // put_fixed64 appends `value` as eight little-endian bytes, the encoding shared
  // by `fixed64`, `sfixed64`, and `double`.
  pub fn put_fixed64(mut buf []u8, value u64)

  // put_float appends `value` as the four little-endian bytes of its IEEE-754
  // binary32 bit pattern.
  pub fn put_float(mut buf []u8, value f32)

  // put_varint appends `value` to `buf` in base 128: the low seven bits per
  // byte, with the high bit set on every byte but the last.
  pub fn put_varint(mut buf []u8, value u64)

  // read_varint reads one base-128 varint at `pos` and returns it with the
  // position just past it.
  //
  // A varint that runs off the end of the buffer, or that needs more than
  // max_varint_bytes bytes, is an error rather than a silent misread. A varint
  // written with more bytes than strictly needed is accepted, because the spec
  // requires parsers to tolerate it: the extra bytes are zero and contribute
  // nothing. For the same reason the tenth byte's upper six bits are discarded
  // instead of rejected, which matches the reference implementations and keeps
  // a producer's overflow from breaking a consumer.
  pub fn read_varint(data []u8, pos int) !(u64, int)

  // scalar_by_name resolves a name as it is spelled in a .proto schema, so a field
  // can be annotated with the schema's own vocabulary.
  pub fn scalar_by_name(name string) ?ProtoScalar

  // split_field_key splits a tag read off the wire into its field number and wire
  // type. The wire type is not validated here, because a tag carrying an
  // unassigned value is a malformed tag rather than an unknown field, and the
  // two need different handling.
  //
  // The field number is converted to `int` without a range check, so a caller
  // reading untrusted input has to check `key >> 3` against `max_field_number`
  // first: where `int` is 32 bits the conversion wraps. `Unpacker.read_tag` does.
  pub fn split_field_key(key u64) (int, WireType)

  // varint_size returns the number of bytes `value` occupies as a varint.
  pub fn varint_size(value u64) int

  // wire_type_valid reports whether `n` names a wire type this encoding spec
  // defines. Six and seven are unassigned, and a tag carrying one is malformed
  // rather than merely unknown, so callers reject it instead of skipping it.
  pub fn wire_type_valid(n int) bool

  // zigzag_decode_i32 inverts zigzag_encode_i32.
  pub fn zigzag_decode_i32(value u32) i32

  // zigzag_decode_i64 inverts zigzag_encode_i64.
  pub fn zigzag_decode_i64(value u64) i64

  // zigzag_encode_i32 maps a signed 32-bit value onto an unsigned one so that
  // small magnitudes stay small: 0, -1, 1, -2, 2 become 0, 1, 2, 3, 4. Without
  // it every negative `sint32` would cost the full ten bytes an `int32` does.
  pub fn zigzag_encode_i32(value i32) u32

  // zigzag_encode_i64 is zigzag_encode_i32 for 64-bit values.
  pub fn zigzag_encode_i64(value i64) u64

  // DecodeOpts configures an Unpacker. The defaults are the ones that keep a
  // decoder safe on untrusted input while still interoperating.
  pub struct DecodeOpts {
  pub:

    // allow_unknown_fields skips a field this build has no mapping for. It
    // defaults to true because forward compatibility is a requirement of the
    // format: a newer producer must not break an older consumer. Set it false
    // to reject such a field instead.
    allow_unknown_fields bool

    // max_depth bounds how deeply messages may nest. Nesting without a bound
    // is a denial of service rather than a long message, since each level costs
    // only a few bytes on the wire.
    max_depth int

    // max_length bounds a single length-delimited payload, and therefore the
    // whole message. A length on the wire is a 64-bit value, so this is the
    // check that stops a handful of bytes from claiming a huge slice.
    max_length int

    // reject_nonminimal_varint fails on a varint padded with redundant zero
    // groups. The spec asks parsers to accept those, so this is off by default
    // and is there for callers that would rather be strict about a producer.
    reject_nonminimal_varint bool

    // validate_utf8 rejects a `string` field whose bytes are not valid UTF-8.
    // A `bytes` field is exempt either way, since it carries arbitrary octets.
    validate_utf8 bool
  }

  // EncodeOpts configures a Packer. The zero value is a reasonable default, so
  // `Packer{}` with no options is valid.
  pub struct EncodeOpts {
  pub:

    // emit_defaults writes a field that holds its default value instead of
    // leaving it off the wire. proto3 omits defaults; proto2 keeps explicit
    // presence, which is what this flag is for.
    emit_defaults bool

    // initial_cap is the capacity the buffer starts with, so a message that
    // fits never reallocates. Zero means the packer's own default.
    initial_cap int

    // validate_utf8 rejects a `string` field whose bytes are not valid UTF-8.
    // It is off by default because it costs a pass over the bytes, and a
    // `bytes` field is exempt either way.
    validate_utf8 bool
  }

  // GroupUnsupportedError reports a group, the deprecated proto2 construct that
  // the encoding spec kept only for compatibility. Its extent cannot be found
  // without reading fields the reader does not understand, so this module
  // refuses it rather than guessing.
  pub struct GroupUnsupportedError {
  pub:
    // Number of `GroupUnsupportedError`. Used by `msg()`.
    number int
    // Position of `GroupUnsupportedError`. Used by `msg()`.
    pos int
  }

  // InvalidUtf8Error reports a `string` field whose bytes are not valid UTF-8.
  // `bytes` fields are exempt, since they carry arbitrary octets by design.
  pub struct InvalidUtf8Error {
  pub:
    // Position of `InvalidUtf8Error`. Used by `msg()`.
    pos int
  }

  // MalformedError reports input that is well-sized but not well-formed.
  pub struct MalformedError {
  pub:
    // Position of `MalformedError`. Used by `msg()`.
    pos int
    // Reason of `MalformedError`. Used by `msg()`.
    reason string
  }

  // MaxDepthError reports nested messages deeper than the reader will follow. A
  // message that nests without bound is a denial-of-service, not a long message.
  pub struct MaxDepthError {
  pub:
    // Maximum depth tracked by `MaxDepthError`. Used by `msg()`.
    max_depth int
    // Position of `MaxDepthError`. Used by `msg()`.
    pos int
  }

  // MaxLengthError reports a length-delimited payload, or a whole message, past
  // the configured ceiling. The length on the wire is a 64-bit value, so this is
  // the check that stops a small input from claiming a large allocation.
  pub struct MaxLengthError {
  pub:
    // Declared of `MaxLengthError`. Used by `msg()`.
    declared i64
    // Maximum length tracked by `MaxLengthError`. Used by `msg()`.
    max_length int
    // Position of `MaxLengthError`. Used by `msg()`.
    pos int
  }

  // MissingFieldError reports a field the schema requires that the input never
  // carried.
  pub struct MissingFieldError {
  pub:
    // Name identifying the `MissingFieldError` entry in `encoding.protobuf`. Example initializer: `name: 'query'`. Used by `msg()`.
    name string
  }

  // Packer appends protobuf-encoded bytes to a growable buffer.
  //
  // A Packer is a plain writer: every `write_*` method emits the field you ask
  // for, including a value equal to its default. Applying proto3's rule that
  // defaults are not written is the caller's job, which the code `v pbgen`
  // generates does for you based on the schema. Keeping the two apart is
  // deliberate — a writer that silently dropped values would make the manual API
  // impossible to use for proto2, where presence has to survive.
  pub struct Packer {
  }

  // UnexpectedEofError reports a read that ran past the end of the available
  // bytes. A declared length that overflows the host's `int` surfaces here too,
  // with `need` clamped to what was actually left.
  pub struct UnexpectedEofError {
  pub:

    // bytes the reader was trying to read
    need i64

    // offset at which the read began
    pos int

    // bytes actually available
    remaining int
  }

  // UnknownFieldError reports a field number this build has no mapping for, and
  // only surfaces when the caller asked to reject them. By default such a field
  // is skipped, because a newer producer must not break an older consumer.
  pub struct UnknownFieldError {
  pub:
    // Number of `UnknownFieldError`. Used by `msg()`.
    number int
    // Position of `UnknownFieldError`. Used by `msg()`.
    pos int
  }

  // UnknownWireTypeError reports a tag whose low three bits name a wire type the
  // encoding spec never assigned, which makes the tag malformed rather than
  // merely belonging to a field this build does not know.
  pub struct UnknownWireTypeError {
  pub:
    // Got of `UnknownWireTypeError`. Used by `msg()`.
    got int
    // Position of `UnknownWireTypeError`. Used by `msg()`.
    pos int
  }

  // Unpacker reads protobuf-encoded fields out of a byte slice.
  //
  // It tracks a position rather than reslicing, so a field's offset is always
  // known and can be reported in an error — the only way to locate a problem
  // inside a nested payload, since a protobuf message has no line or column.
  pub struct Unpacker {
  }

  // WireTypeMismatchError reports a known field arriving with a wire type its
  // declared type cannot use. A repeated numeric field is not a mismatch when it
  // arrives packed, so this covers only combinations the spec forbids.
  pub struct WireTypeMismatchError {
  pub:
    // Expected of `WireTypeMismatchError`. Used by `msg()`.
    expected WireType
    // Field of `WireTypeMismatchError`. Used by `msg()`.
    field int
    // Got of `WireTypeMismatchError`. Used by `msg()`.
    got WireType
  }
