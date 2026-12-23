import "core:encoding/asn1"


// Strict DER (Distinguished Encoding Rules) reader and writer for the PKIX subset of ASN.1, the substrate for X.509 certificates and related structures.
package asn1

  // Builds a BIT STRING from a whole-octet payload (unused-bits count 0), the only form PKIX uses for SubjectPublicKeyInfo keys and signature values.
  bit_string_octets :: proc(payload: []byte) -> Value

  // Builds a BIT STRING (whole octets) whose payload is the DER encoding of `children`, the form SubjectPublicKeyInfo uses to carry an RSAPublicKey SEQUENCE inside the subjectPublicKey bit string.
  bit_string_wrap :: proc(children: []Value) -> Value

  // Builds a BOOLEAN (DER: 0x00 / 0xFF).
  boolean :: proc(v: bool) -> Value

  // Builds a constructed [number] EXPLICIT wrapper around the given sub-values, e.g. TBSCertificate's version [0] EXPLICIT INTEGER.
  context_explicit :: proc(number: u32, children: []Value) -> Value

  // Builds a primitive [number] IMPLICIT value carrying raw content octets, e.g. AuthorityKeyIdentifier's keyIdentifier [0] IMPLICIT OCTET STRING.
  context_primitive :: proc(number: u32, content: []byte) -> Value

  // context_specific builds a CONTEXT-SPECIFIC-class tag ("[n]").
  context_specific :: proc(number: u32, constructed := true) -> Tag

  // Points a Cursor at `data` and rewinds it to the start.
  cursor_init :: proc(r: ^Cursor, data: []byte)

  // Returns Leftover_Bytes if input remains. DER structures are exact: every SEQUENCE walk should end with done() on its sub-cursor.
  done :: proc(r: ^Cursor) -> Error

  // Writes the DER encoding of `v` into `dst` and returns the number of bytes written. `dst` must be at least encoded_len(v) bytes; if it is shorter, nothing is written and Buffer_Too_Small is returned. Returns Invalid_Tag for a tag number above 30, Invalid_Time for a utc_time outside 1950..=2049, and Invalid_Length for a content length over max(u32) or an encoding longer than max(int).
  encode :: proc(v: Value, dst: []byte) -> (n: int, err: Error)

  // Returns the number of bytes encode/marshal write for `v`, including its identifier and length octets, or max(int) for a value they reject.
  encoded_len :: proc(v: Value) -> int

  // Reads one element and requires its tag to match exactly.
  expect :: proc(r: ^Cursor, tag: Tag) -> (content: []byte, err: Error)

  // Builds a GeneralizedTime ("YYYYMMDDHHMMSSZ", RFC 5280 DER profile: Zulu, seconds present, no fractional part). The inverse of read_generalized_time.
  generalized_time :: proc(at: dt.Time) -> Value

  // Builds an INTEGER from content octets that are ALREADY a minimal two's-complement encoding (e.g. a serial preserved verbatim from read_integer_bytes). No normalization is applied.
  integer_raw :: proc(content: []byte) -> Value

  // Builds an INTEGER from an unsigned big-endian magnitude: leading zero octets are dropped (minimal encoding) and a single 0x00 sign octet is inserted when the top bit would otherwise read as negative. An empty or all-zero magnitude encodes as 0. The inverse of read_unsigned_integer_bytes.
  integer_unsigned :: proc(magnitude: []byte) -> Value

  // Reports whether the Cursor has been fully consumed.
  is_empty :: proc(r: ^Cursor) -> bool

  // Encodes `v` into a freshly allocated slice the caller owns. Returns the same errors as encode.
  marshal :: proc(v: Value, allocator := context.allocator) -> (out: []byte, err: Error)

  // Builds a NULL (empty content).
  null :: proc() -> Value

  // Builds an OBJECT IDENTIFIER from already-encoded content octets (the form PKIX OIDs are held and compared in, e.g. the package's known-OID constants). The content is emitted verbatim; the caller owns its validity.
  object_identifier :: proc(content: []byte) -> Value

  // Builds an OCTET STRING wrapping `content`.
  octet_string :: proc(content: []byte) -> Value

  // Builds an OCTET STRING whose content is the DER encoding of `children`, the form X.509 Extension.extnValue uses to carry an extension's value. The OCTET STRING stays primitive (0x04); its content is just the children's concatenated DER, so this reuses the constructed-content machinery without a wrapper octet.
  octet_string_wrap :: proc(children: []Value) -> Value

  // Decodes validated OID content octets (from read_oid) into their integer arcs, e.g. {1, 2, 840, 113549, 1, 1, 1}. Arcs beyond u64 (legal per X.660, see Arc_Overflow) are not representable; compare such OIDs by their raw bytes instead.
  oid_components :: proc(raw: []byte, allocator := context.allocator) -> (arcs: []u64, err: Error)

  // Renders OID content octets in dotted-decimal form ("1.2.840.113549.1.1.1") for diagnostics. The arcs are streamed directly into the result; the only allocation is the returned string.
  oid_to_string :: proc(raw: []byte, allocator := context.allocator) -> (str: string, err: Error)

  // Decodes the next element's tag without consuming anything.
  peek_tag :: proc(r: ^Cursor) -> (tag: Tag, err: Error)

  // Builds a primitive value with `tag` and the exact `content` octets (emitted verbatim). The caller owns canonical-form correctness.
  primitive :: proc(tag: Tag, content: []byte) -> Value

  // Builds a value whose encoding IS `encoded` verbatim, a complete already-DER-encoded element spliced in as-is (no tag/length added). The composition primitive for nesting an independently-marshalled structure (a signed CertificationRequestInfo, a pre-built TBSCertificate) inside a parent without re-encoding it.
  raw :: proc(encoded: []byte) -> Value

  // Reads one complete TLV element of any tag, returning the tag and a view of the content octets.
  read_any :: proc(r: ^Cursor) -> (tag: Tag, content: []byte, err: Error)

  // Reads a BIT STRING, returning the payload octets and the count of unused trailing bits in the final octet. DER: primitive form only, unused count 0..7 (0 if the payload is empty), and the unused bits themselves must be zero.
  read_bit_string :: proc(r: ^Cursor) -> (bits: []byte, unused: int, err: Error)

  // Reads a BIT STRING that must be a whole number of octets (unused == 0).
  read_bit_string_octets :: proc(r: ^Cursor) -> (octets: []byte, err: Error)

  // Reads a BOOLEAN. DER: exactly one octet, 0x00 or 0xFF.
  read_boolean :: proc(r: ^Cursor) -> (value: bool, err: Error)

  // Handles `[number] EXPLICIT ... OPTIONAL`: if the next element is the given constructed context-specific tag, it is consumed and a sub-cursor over its content returned with present=true. Otherwise nothing is consumed.
  read_explicit :: proc(r: ^Cursor, number: u32) -> (inner: Cursor, present: bool, err: Error)

  // Reads a GeneralizedTime in the RFC 5280 DER profile: "YYYYMMDDHHMMSSZ", Zulu only, no fractional seconds.
  read_generalized_time :: proc(r: ^Cursor) -> (value: dt.Time, err: Error)

  // Reads an INTEGER that must fit in an i64.
  read_i64 :: proc(r: ^Cursor) -> (value: i64, err: Error)

  // Reads an INTEGER and returns the validated, minimally-encoded two's-complement content octets.
  read_integer_bytes :: proc(r: ^Cursor) -> (content: []byte, err: Error)

  // Reads a NULL (content must be empty).
  read_null :: proc(r: ^Cursor) -> Error

  // Reads an OCTET STRING (primitive form only).
  read_octet_string :: proc(r: ^Cursor) -> (octets: []byte, err: Error)

  // Reads an OBJECT IDENTIFIER and returns a view of its content octets, validated for minimal base-128 encoding. The validation is structural only: arc magnitude is unbounded per X.660, so PKIX consumers should compare these bytes directly against known-OID constants. oid_components/oid_to_string decode arcs when needed, reporting Arc_Overflow for arcs beyond u64.
  read_oid :: proc(r: ^Cursor) -> (raw: []byte, err: Error)

  // Enters a SEQUENCE, returning a sub-cursor over its content.
  read_sequence :: proc(r: ^Cursor) -> (seq: Cursor, err: Error)

  // Enters a SET, returning a sub-cursor over its content. NOTE: DER requires SET OF contents to be sorted; this cursor does not verify ordering, consumers that care (none in PKIX cert parsing) must check.
  read_set :: proc(r: ^Cursor) -> (set: Cursor, err: Error)

  // Reads either time form, PKIX Validity uses UTCTime for dates through 2049 and GeneralizedTime from 2050 on.
  read_time :: proc(r: ^Cursor) -> (value: dt.Time, err: Error)

  // Reads a non-negative INTEGER and returns its magnitude octets with any leading 0x00 sign octet stripped.
  read_unsigned_integer_bytes :: proc(r: ^Cursor) -> (magnitude: []byte, err: Error)

  // read_utc_time reads a UTCTime in the RFC 5280 DER profile: "YYMMDDHHMMSSZ", with the sliding century window (00-49 → 20xx, 50-99 → 19xx).
  read_utc_time :: proc(r: ^Cursor) -> (value: dt.Time, err: Error)

  // Returns the number of unconsumed bytes.
  remaining :: proc(r: ^Cursor) -> int

  // Builds a SEQUENCE from its sub-values (borrowed).
  sequence :: proc(children: []Value) -> Value

  // Builds a SET from its sub-values, emitted in the given order. DER SET OF requires components sorted by their encoding (X.690 section 11.6); this constructor does NOT sort, so a SET OF with more than one element must be given pre-sorted (a single-element RDN, the common PKIX case, is trivially ordered).
  set :: proc(children: []Value) -> Value

  // Builds a SET OF from its sub-values, sorted into the DER canonical order (X.690 section 11.6: component encodings ascending, shorter padded with trailing 0-octets). Unlike the other constructors this one ALLOCATES, it must encode each child to compare them, and it sorts `children` in place; the returned Value then borrows that reordered slice as usual. Scratch is taken from and released to `allocator`. 0/1-element sets need no work.
  set_of :: proc(children: []Value, allocator := context.allocator) -> (value: Value, err: Error)

  // Consumes one complete element of any tag.
  skip :: proc(r: ^Cursor) -> Error

  // Builds a UTCTime or GeneralizedTime, auto-selecting the form per the RFC 5280 profile: UTCTime for instants in 1950..=2049, GeneralizedTime otherwise. (X.509 validity dates are written this way.)
  time :: proc(at: dt.Time) -> Value

  // universal builds a UNIVERSAL-class tag.
  universal :: proc(number: Tag_Number, constructed := false) -> Tag

  // Builds a UTCTime ("YYMMDDHHMMSSZ", RFC 5280 DER profile). Appropriate for instants in 1950..=2049; the sliding-window century is what the reader (read_utc_time) decodes, so encode and marshal return Invalid_Time outside that range; use generalized_time there.
  utc_time :: proc(at: dt.Time) -> Value
