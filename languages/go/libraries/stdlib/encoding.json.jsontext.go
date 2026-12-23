// Package jsontext implements syntactic processing of JSON as specified in RFC 4627, RFC 7159, RFC 7493, RFC 8259, and RFC 8785.
package jsontext // import "encoding/json/jsontext"

// Decoder is a streaming decoder for raw JSON tokens and values. It is used to read a stream of top-level JSON values, each separated by optional whitespace characters.
type Decoder struct{}

  // Reset resets a decoder such that it is reading afresh from r and configured with the provided options. Reset must not be called on a Decoder passed to the [encoding/json/v2.UnmarshalerFrom.UnmarshalJSONFrom] method or the [encoding/json/v2.UnmarshalFromFunc] function.
  func (v Decoder) Reset(r io.Reader, opts ...Options)

  // Options returns the options used to construct the decoder and may additionally contain semantic options passed to a [encoding/json/v2.UnmarshalDecode] call.
  func (v Decoder) Options() Options

  // PeekKind retrieves the next token kind, but does not advance the read offset.
  func (v Decoder) PeekKind() Kind

  // SkipValue is semantically equivalent to calling [Decoder.ReadValue] and discarding the result, except that memory is not wasted trying to hold the entire result.
  func (v Decoder) SkipValue() error

  // ReadToken reads the next [Token], advancing the read offset. The returned token is only valid until the next Peek, Read, or Skip call. It returns [io.EOF] if there are no more tokens.
  func (v Decoder) ReadToken() (Token, error)

  // ReadValue returns the next raw JSON value, advancing the read offset. The value is stripped of any leading or trailing whitespace and contains the exact bytes of the input, which may contain invalid UTF-8 if [AllowInvalidUTF8] is specified.
  func (v Decoder) ReadValue() (Value, error)

  // InputOffset returns the current input byte offset. It gives the location of the next byte immediately after the most recently returned token or value. The number of bytes actually read from the underlying [io.Reader] may be more than this offset due to internal buffering.
  func (v Decoder) InputOffset() int64

  // UnreadBuffer returns the data remaining in the unread buffer, which may contain zero or more bytes. This is the data already consumed from the input [io.Reader], but not yet read by a [Decoder.ReadToken] or [Decoder.ReadValue] call. It may contain bytes that do not form valid JSON, since it has not yet been validated according to the JSON grammar. The exact amount of buffered data is an implementation detail of the Decoder and may change over time.
  func (v Decoder) UnreadBuffer() []byte

  // StackDepth returns the depth of the state machine for JSON data that has already been read. Each level on the stack represents a nested JSON object or array. It is incremented whenever a [BeginObject] or [BeginArray] token is encountered and decremented whenever an [EndObject] or [EndArray] token is encountered.
  func (v Decoder) StackDepth() int

  // StackIndex returns information about the specified stack level. It must be a number between 0 and [Decoder.StackDepth], inclusive. For each level, it reports the kind:
  func (v Decoder) StackIndex(i int) (Kind, int64)

  // StackPointer returns a JSON Pointer (RFC 6901) to the most recently read value.
  func (v Decoder) StackPointer() Pointer

// NewDecoder constructs a new streaming decoder reading from r.
func NewDecoder(r io.Reader, opts ...Options) *Decoder

// Encoder is a streaming encoder to raw JSON tokens and values. It is used to write a stream of top-level JSON values, each terminated with a newline character.
type Encoder struct{}

  // Reset resets an encoder such that it is writing afresh to w and configured with the provided options. Reset must not be called on an Encoder passed to the [encoding/json/v2.MarshalerTo.MarshalJSONTo] method or the [encoding/json/v2.MarshalToFunc] function.
  func (v Encoder) Reset(w io.Writer, opts ...Options)

  // Options returns the options used to construct the encoder and may additionally contain semantic options passed to a [encoding/json/v2.MarshalEncode] call.
  func (v Encoder) Options() Options

  // WriteToken writes the next token and advances the internal write offset.
  func (v Encoder) WriteToken(t Token) error

  // WriteValue writes the next raw value and advances the internal write offset. The Encoder does not simply copy the provided value verbatim, but parses it to ensure that it is syntactically valid and reformats it according to how the Encoder is configured to format whitespace and strings. If [AllowInvalidUTF8] is specified, then any invalid UTF-8 is mangled as the Unicode replacement character, U+FFFD.
  func (v Encoder) WriteValue(v Value) error

  // OutputOffset returns the current output byte offset. It gives the location of the next byte immediately after the most recently written token or value. The number of bytes actually written to the underlying [io.Writer] may be less than this offset due to internal buffering.
  func (v Encoder) OutputOffset() int64

  // AvailableBuffer returns a zero-length buffer with a possible non-zero capacity. This buffer is intended to be used to populate a [Value] being passed to an immediately succeeding [Encoder.WriteValue] call.
  func (v Encoder) AvailableBuffer() []byte

  // StackDepth returns the depth of the state machine for written JSON data. Each level on the stack represents a nested JSON object or array. It is incremented whenever a [BeginObject] or [BeginArray] token is encountered and decremented whenever an [EndObject] or [EndArray] token is encountered.
  func (v Encoder) StackDepth() int

  // StackIndex returns information about the specified stack level. It must be a number between 0 and [Encoder.StackDepth], inclusive. For each level, it reports the kind:
  func (v Encoder) StackIndex(i int) (Kind, int64)

  // StackPointer returns a JSON Pointer (RFC 6901) to the most recently written value.
  func (v Encoder) StackPointer() Pointer

// NewEncoder constructs a new streaming encoder writing to w configured with the provided options. It flushes the internal buffer when the buffer is sufficiently full or when a top-level value has been written.
func NewEncoder(w io.Writer, opts ...Options) *Encoder

// SyntacticError is a description of an error that occurred when encoding or decoding JSON according to the grammar.
type SyntacticError struct{}

  // ByteOffset indicates that an error occurred at or after this byte offset.
  ByteOffset int64

  // JSONPointer indicates that an error occurred within this JSON value as indicated using the JSON Pointer notation (see RFC 6901).
  JSONPointer Pointer

  // Err is the underlying error.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v SyntacticError) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v SyntacticError) Unwrap() error

// Internal is for internal use only. This is exempt from the Go compatibility agreement.
var Internal exporter

// Options configures [NewEncoder], [Encoder.Reset], [NewDecoder], and [Decoder.Reset] with specific features. Each function takes in a variadic list of options, where properties set in later options override the value of previously set properties.
type Options struct{}

// AllowDuplicateNames specifies that JSON objects may contain duplicate member names. Disabling the duplicate name check may provide performance benefits, but breaks compliance with RFC 7493, section 2.3. The input or output will still be compliant with RFC 8259, which leaves the handling of duplicate names as unspecified behavior.
func AllowDuplicateNames(v bool) Options

// AllowInvalidUTF8 specifies that JSON strings may contain invalid UTF-8, which will be mangled as the Unicode replacement character, U+FFFD. This causes the encoder or decoder to break compliance with RFC 7493, section 2.1, and RFC 8259, section 8.1.
func AllowInvalidUTF8(v bool) Options

// EscapeForHTML specifies that '<', '>', and '&' characters within JSON strings should be escaped as a hexadecimal Unicode codepoint (e.g., \u003c) so that the output is safe to embed within HTML.
func EscapeForHTML(v bool) Options

// EscapeForJS specifies that U+2028 and U+2029 characters within JSON strings should be escaped as a hexadecimal Unicode codepoint (e.g., \u2028) so that the output is valid to embed within JavaScript. See RFC 8259, section 12.
func EscapeForJS(v bool) Options

// PreserveRawStrings specifies that when encoding a raw JSON string in a [Token] or [Value], pre-escaped sequences in a JSON string are preserved to the output. However, raw strings still respect [EscapeForHTML] and [EscapeForJS] such that the relevant characters are escaped. If [AllowInvalidUTF8] is enabled, bytes of invalid UTF-8 are preserved to the output.
func PreserveRawStrings(v bool) Options

// CanonicalizeRawInts specifies that when encoding a raw JSON integer number (i.e., a number without a fraction and exponent) in a [Token] or [Value], the number is canonicalized according to RFC 8785, section 3.2.2.3. As a special case, the number -0 is canonicalized as 0.
func CanonicalizeRawInts(v bool) Options

// CanonicalizeRawFloats specifies that when encoding a raw JSON floating-point number (i.e., a number with a fraction or exponent) in a [Token] or [Value], the number is canonicalized according to RFC 8785, section 3.2.2.3. As a special case, the number -0 is canonicalized as 0.
func CanonicalizeRawFloats(v bool) Options

// ReorderRawObjects specifies that when encoding a raw JSON object in a [Value], the object members are reordered according to RFC 8785, section 3.2.3.
func ReorderRawObjects(v bool) Options

// SpaceAfterColon specifies that the JSON output should emit a space character after each colon separator following a JSON object name. If false, then no space character appears after the colon separator.
func SpaceAfterColon(v bool) Options

// SpaceAfterComma specifies that the JSON output should emit a space character after each comma separator following a JSON object value or array element. If false, then no space character appears after the comma separator.
func SpaceAfterComma(v bool) Options

// Multiline specifies that the JSON output should expand to multiple lines, where every JSON object member or JSON array element appears on a new, indented line according to the nesting depth.
func Multiline(v bool) Options

// WithIndent specifies that the encoder should emit multiline output where each element in a JSON object or array begins on a new, indented line beginning with the indent prefix (see [WithIndentPrefix]) followed by one or more copies of indent according to the nesting depth. The indent must be composed of only space and tab characters.
func WithIndent(indent string) Options

// WithIndentPrefix specifies that the encoder should emit multiline output where each element in a JSON object or array begins on a new, indented line beginning with the indent prefix followed by one or more copies of indent (see [WithIndent]) according to the nesting depth. The prefix must be composed of only space and tab characters.
func WithIndentPrefix(prefix string) Options

// AppendQuote appends a double-quoted JSON string literal representing src to dst and returns the extended buffer. It uses the minimal string representation per RFC 8785, section 3.2.2.2. Invalid UTF-8 bytes are replaced with the Unicode replacement character and an error is returned at the end indicating the presence of invalid UTF-8. The dst must not overlap with the src.
func AppendQuote(dst []byte, src Bytes) ([]byte, error)

// AppendUnquote appends the decoded interpretation of src as a double-quoted JSON string literal to dst and returns the extended buffer. The input src must be a JSON string without any surrounding whitespace. Invalid UTF-8 bytes are replaced with the Unicode replacement character and an error is returned at the end indicating the presence of invalid UTF-8. Any trailing bytes after the JSON string literal results in an error. The dst must not overlap with the src.
func AppendUnquote(dst []byte, src Bytes) ([]byte, error)

// ErrDuplicateName indicates that a JSON token could not be encoded or decoded because it results in a duplicate JSON object name. This error is directly wrapped within a [SyntacticError] when produced.
var ErrDuplicateName

// ErrNonStringName indicates that a JSON token could not be encoded or decoded because it is not a string, as required for JSON object names according to RFC 8259, section 4. This error is directly wrapped within a [SyntacticError] when produced.
var ErrNonStringName

// Pointer is a JSON Pointer (RFC 6901) that references a particular JSON value relative to the root of the top-level JSON value.
type Pointer struct{}

  // IsValid reports whether p is a valid JSON Pointer according to RFC 6901. Note that the concatenation of two valid pointers produces a valid pointer.
  func (v Pointer) IsValid() bool

  // Contains reports whether the JSON value that p points to is equal to or contains the JSON value that pc points to.
  func (v Pointer) Contains(pc Pointer) bool

  // Parent strips off the last token and returns the remaining pointer. The parent of an empty Pointer is the empty string.
  func (v Pointer) Parent() Pointer

  // LastToken returns the last token in the pointer. The last token of an empty Pointer is the empty string.
  func (v Pointer) LastToken() string

  // AppendToken appends a token to the end of p and returns the full pointer.
  func (v Pointer) AppendToken(tok string) Pointer

  // Tokens returns an iterator over the reference tokens in the JSON pointer, from first to last.
  func (v Pointer) Tokens() iter.Seq[string]

// Token represents a lexical JSON token, which may be one of the following: - a JSON literal (i.e., null, true, or false) - a JSON string (e.g., "hello, world!") - a JSON number (e.g., 123.456) - a begin or end delimiter for a JSON object (i.e., { or } ) - a begin or end delimiter for a JSON array (i.e., [ or ] )
type Token struct{}

  // Clone returns a copy of the token with a value that is not backed by the [Decoder] buffer and therefore remains valid past subsequent [Decoder] calls. It has no effect on tokens produced by constructor functions, since those are already self-contained.
  func (v Token) Clone() Token

  // Bool returns the value for a JSON boolean. It panics if the token kind is not a JSON boolean.
  func (v Token) Bool() bool

  // String returns the unescaped string value for a JSON string. For other JSON kinds, this returns the raw JSON representation.
  func (v Token) String() string

  // Float32 returns the floating-point value for a JSON number parsed according to 32 bits of precision.
  func (v Token) Float32() (float32, error)

  // Float returns the floating-point value for a JSON number parsed according to 64 bits of precision.
  func (v Token) Float() (float64, error)

  // Int returns the signed integer value for a JSON number.
  func (v Token) Int() (int64, error)

  // Uint returns the unsigned integer value for a JSON number.
  func (v Token) Uint() (uint64, error)

  // Kind returns the token kind.
  func (v Token) Kind() Kind

// Token representing null in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var Null Token

// Token representing false in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var False Token

// Token representing true in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var True Token

// Token representing begin object in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var BeginObject Token

// Token representing end object in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var EndObject Token

// Token representing begin array in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var BeginArray Token

// Token representing end array in a JSON stream. Use it with `Encoder.WriteToken` when building a document incrementally.
var EndArray Token

// Bool constructs a Token representing a JSON boolean.
func Bool(b bool) Token

// String constructs a Token representing a JSON string. The provided string should contain valid UTF-8, otherwise invalid characters may be mangled as the Unicode replacement character.
func String(s string) Token

// Float32 constructs a Token representing a JSON number as a 32-bit floating-point number formatted according to ECMA-262, 10th edition, section 7.1.12.1, with the exception that -0 is still formatted as -0. The values NaN, +Inf, and -Inf will be represented as a JSON string with the values "NaN", "Infinity", and "-Infinity".
func Float32(n float32) Token

// Float constructs a Token representing a JSON number as a 64-bit floating-point number formatted according to ECMA-262, 10th edition, section 7.1.12.1 and RFC 8785, section 3.2.2.3. with the exception that -0 is still formatted as -0. The values NaN, +Inf, and -Inf will be represented as a JSON string with the values "NaN", "Infinity", and "-Infinity".
func Float(n float64) Token

// Int constructs a Token representing a JSON number from an int64.
func Int(n int64) Token

// Uint constructs a Token representing a JSON number from a uint64.
func Uint(n uint64) Token

// A Kind represents the kind of a JSON token.
type Kind struct{}

  // String returns a string representation of k.
  func (v Kind) String() string

// invalid kind
const KindInvalid Kind

// null
const KindNull Kind

// false
const KindFalse Kind

// true
const KindTrue Kind

// string
const KindString Kind

// number
const KindNumber Kind

// begin object
const KindBeginObject Kind

// end object
const KindEndObject Kind

// begin array
const KindBeginArray Kind

// end array
const KindEndArray Kind

// AppendFloat appends src to dst as a JSON number per RFC 8259, section 6.
func AppendFloat(dst []byte, src float64, bits int) []byte

// AppendFormat formats the JSON value in src and appends it to dst according to the specified options. See [Value.Format] for more details about the formatting behavior.
func AppendFormat(dst []byte, src Bytes, opts ...Options) ([]byte, error)

// Value represents a single raw JSON value, which may be one of the following: - a JSON literal (i.e., null, true, or false) - a JSON string (e.g., "hello, world!") - a JSON number (e.g., 123.456) - an entire JSON object (e.g., {"fizz":"buzz"} ) - an entire JSON array (e.g., [1,2,3] )
type Value struct{}

  // Clone returns a copy of v.
  func (v Value) Clone() Value

  // String returns the string formatting of v.
  func (v Value) String() string

  // IsValid reports whether the raw JSON value is syntactically valid according to the specified options.
  func (v Value) IsValid(opts ...Options) bool

  // Format formats the raw JSON value in place.
  func (v Value) Format(opts ...Options) error

  // Compact removes all whitespace from the raw JSON value.
  func (v Value) Compact(opts ...Options) error

  // Indent reformats the whitespace in the raw JSON value so that each element in a JSON object or array begins on an indented line according to the nesting.
  func (v Value) Indent(opts ...Options) error

  // Canonicalize canonicalizes the raw JSON value according to the JSON Canonicalization Scheme (JCS) as defined by RFC 8785. Canonicalization produces a JSON value with the same meaning as the original, but is stable in the sense that calling Canonicalize on a canonicalized value does nothing.
  func (v Value) Canonicalize(opts ...Options) error

  // MarshalJSON returns v as the JSON encoding of v. It performs no validation. If v is nil, then this returns a JSON null.
  func (v Value) MarshalJSON() ([]byte, error)

  // UnmarshalJSON sets v as the JSON encoding of b. It stores a copy of the provided raw JSON input without any validation.
  func (v Value) UnmarshalJSON(b []byte) error

  // Kind returns the starting token kind. For a valid value, this will never include [KindEndObject] or [KindEndArray].
  func (v Value) Kind() Kind
