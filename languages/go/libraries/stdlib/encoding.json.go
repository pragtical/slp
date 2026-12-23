// Package json implements encoding and decoding of JSON as defined in RFC 7159.
package json // import "encoding/json"

// Unmarshal parses the JSON-encoded data and stores the result in the value pointed to by v. If v is nil or not a pointer, Unmarshal returns an [InvalidUnmarshalError].
func Unmarshal(data []byte, v any) error

// Unmarshaler is the interface implemented by types that can unmarshal a JSON description of themselves. The input can be assumed to be a valid encoding of a JSON value. UnmarshalJSON must copy the JSON data if it wishes to retain the data after returning.
type Unmarshaler struct{}

// An UnmarshalTypeError describes a JSON value that was not appropriate for a value of a specific Go type.
type UnmarshalTypeError struct{}

  // description of JSON value - "bool", "array", "number -5"
  Value string

  // type of Go value it could not be assigned to
  Type reflect.Type

  // error occurred after reading Offset bytes
  Offset int64

  // name of the root type containing the field
  Struct string

  // the full path from root node to the value
  Field string

  // may be nil
  Err error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnmarshalTypeError) Error() string

  // Expose the underlying error to `errors.Is` and `errors.As`.
  func (v UnmarshalTypeError) Unwrap() error

// An UnmarshalFieldError describes a JSON object key that led to an unexported (and therefore unwritable) struct field.
type UnmarshalFieldError struct{}

  // Key recorded by `UnmarshalFieldError`. Access this field on the json package’s `UnmarshalFieldError` value.
  Key string

  // Type recorded by `UnmarshalFieldError`. Access this field on the json package’s `UnmarshalFieldError` value.
  Type reflect.Type

  // Field recorded by `UnmarshalFieldError`. Access this field on the json package’s `UnmarshalFieldError` value.
  Field reflect.StructField

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnmarshalFieldError) Error() string

// An InvalidUnmarshalError describes an invalid argument passed to [Unmarshal]. (The argument to [Unmarshal] must be a non-nil pointer.)
type InvalidUnmarshalError struct{}

  // Type recorded by `InvalidUnmarshalError`. Access this field on the json package’s `InvalidUnmarshalError` value.
  Type reflect.Type

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v InvalidUnmarshalError) Error() string

// A Number represents a JSON number literal.
type Number struct{}

  // String returns the literal text of the number.
  func (v Number) String() string

  // Float64 returns the number as a float64.
  func (v Number) Float64() (float64, error)

  // Int64 returns the number as an int64.
  func (v Number) Int64() (int64, error)

  // MarshalJSONTo implements [jsonv2.MarshalerTo].
  func (v Number) MarshalJSONTo(enc *jsontext.Encoder) error

  // UnmarshalJSONFrom implements [jsonv2.UnmarshalerFrom].
  func (v Number) UnmarshalJSONFrom(dec *jsontext.Decoder) error

// Marshal returns the JSON encoding of v.
func Marshal(v any) ([]byte, error)

// MarshalIndent is like [Marshal] but applies [Indent] to format the output. Each JSON element in the output will begin on a new line beginning with prefix followed by one or more copies of indent according to the indentation nesting.
func MarshalIndent(v any, prefix, indent string) ([]byte, error)

// Marshaler is the interface implemented by types that can marshal themselves into valid JSON.
type Marshaler struct{}

// An UnsupportedTypeError is returned by [Marshal] when attempting to encode an unsupported value type.
type UnsupportedTypeError struct{}

  // Type recorded by `UnsupportedTypeError`. Access this field on the json package’s `UnsupportedTypeError` value.
  Type reflect.Type

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnsupportedTypeError) Error() string

// An UnsupportedValueError is returned by [Marshal] when attempting to encode an unsupported value.
type UnsupportedValueError struct{}

  // Value recorded by `UnsupportedValueError`. Access this field on the json package’s `UnsupportedValueError` value.
  Value reflect.Value

  // String recorded by `UnsupportedValueError`. Access this field on the json package’s `UnsupportedValueError` value.
  Str string

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnsupportedValueError) Error() string

// Before Go 1.2, an InvalidUTF8Error was returned by [Marshal] when attempting to encode a string value with invalid UTF-8 sequences. As of Go 1.2, [Marshal] instead coerces the string to valid UTF-8 by replacing invalid bytes with the Unicode replacement rune U+FFFD.
type InvalidUTF8Error struct{}

  // the whole string value that caused the error
  S string

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v InvalidUTF8Error) Error() string

// A MarshalerError represents an error from calling a [Marshaler.MarshalJSON] or [encoding.TextMarshaler.MarshalText] method.
type MarshalerError struct{}

  // Type recorded by `MarshalerError`. Access this field on the json package’s `MarshalerError` value.
  Type reflect.Type

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v MarshalerError) Error() string

  // Unwrap returns the underlying error.
  func (v MarshalerError) Unwrap() error

// HTMLEscape appends to dst the JSON-encoded src with <, >, &, U+2028 and U+2029 characters inside string literals changed to \u003c, \u003e, \u0026, \u2028, \u2029 so that the JSON will be safe to embed inside HTML <script> tags. For historical reasons, web browsers don't honor standard HTML escaping within <script> tags, so an alternative JSON encoding must be used.
func HTMLEscape(dst *bytes.Buffer, src []byte)

// Compact appends to dst the JSON-encoded src with insignificant space characters elided.
func Compact(dst *bytes.Buffer, src []byte) error

// Indent appends to dst an indented form of the JSON-encoded src. Each element in a JSON object or array begins on a new, indented line beginning with prefix followed by one or more copies of indent according to the indentation nesting. The data appended to dst does not begin with the prefix nor any indentation, to make it easier to embed inside other formatted JSON data. Although leading space characters (space, tab, carriage return, newline) at the beginning of src are dropped, trailing space characters at the end of src are preserved and copied to dst. For example, if src has no trailing spaces, neither will dst; if src ends in a trailing newline, so will dst.
func Indent(dst *bytes.Buffer, src []byte, prefix, indent string) error

// Options are a set of options to configure the v2 "json" package to operate with v1 semantics for particular features. Values of this type can be passed to v2 functions like [jsonv2.Marshal] or [jsonv2.Unmarshal]. Instead of referencing this type, use [jsonv2.Options].
type Options struct{}

// DefaultOptionsV1 is the full set of all options that define v1 semantics. It is equivalent to the following boolean options being set to true:
func DefaultOptionsV1() Options

// CallMethodsWithLegacySemantics specifies that calling of type-provided marshal and unmarshal methods follow legacy semantics:
func CallMethodsWithLegacySemantics(v bool) Options

// FormatByteArrayAsArray specifies that a Go [N]byte is formatted as a normal Go array in contrast to the v2 default of formatting [N]byte as using binary data encoding (RFC 4648).
func FormatByteArrayAsArray(v bool) Options

// FormatBytesWithLegacySemantics specifies that handling of []~byte and [N]~byte types follow legacy semantics:
func FormatBytesWithLegacySemantics(v bool) Options

// FormatDurationAsNano specifies that a [time.Duration] is formatted as a JSON number representing the number of nanoseconds in contrast to the v2 default of reporting an error.
func FormatDurationAsNano(v bool) Options

// MatchCaseSensitiveDelimiter specifies that underscores and dashes are not to be ignored when performing case-insensitive name matching which occurs under [jsonv2.MatchCaseInsensitiveNames] or the `case:ignore` tag option. Thus, case-insensitive name matching is identical to [strings.EqualFold]. Use of this option diminishes the ability of case-insensitive matching to be able to match common case variants (e.g., "foo_bar" with "fooBar").
func MatchCaseSensitiveDelimiter(v bool) Options

// MergeWithLegacySemantics specifies that unmarshaling into a non-zero Go value follows legacy semantics:
func MergeWithLegacySemantics(v bool) Options

// OmitEmptyWithLegacySemantics specifies that the `omitempty` tag option follows a definition of empty where a field is omitted if the Go value is false, 0, a nil pointer, a nil interface value, or any empty array, slice, map, or string. This overrides the v2 semantic where a field is empty if the value marshals as a JSON null or an empty JSON string, object, or array.
func OmitEmptyWithLegacySemantics(v bool) Options

// ParseBytesWithLooseRFC4648 specifies that when parsing binary data encoded as "base32" or "base64", to ignore the presence of '\r' and '\n' characters. In contrast, the v2 default is to report an error in order to be strictly compliant with RFC 4648, section 3.3, which specifies that non-alphabet characters must be rejected.
func ParseBytesWithLooseRFC4648(v bool) Options

// ParseTimeWithLooseRFC3339 specifies that a [time.Time] parses according to loose adherence to RFC 3339. In particular, it permits historically incorrect representations, allowing for deviations in hour format, sub-second separator, and timezone representation. In contrast, the default v2 behavior is to strictly comply with the grammar specified in RFC 3339.
func ParseTimeWithLooseRFC3339(v bool) Options

// ReportErrorsWithLegacySemantics specifies that Marshal and Unmarshal should report errors with legacy semantics:
func ReportErrorsWithLegacySemantics(v bool) Options

// StringifyWithLegacySemantics specifies that the `string` tag option may stringify bools and string values. It only takes effect on fields where the top-level type is a bool, string, numeric kind, or a pointer to such a kind. In contrast, the v2 default only allows the `string` tag option on Go types that would have otherwise serialized as a JSON number, and stringifies the JSON number within a JSON string. In particular, the v2 default does not stringify Go bools and strings. If [ReportErrorsWithLegacySemantics] is false, then incorrect usages of `string` result in a runtime error.
func StringifyWithLegacySemantics(v bool) Options

// UnmarshalArrayFromAnyLength specifies that Go arrays can be unmarshaled from input JSON arrays of any length. If the JSON array is too short, then the remaining Go array elements are zeroed. If the JSON array is too long, then the excess JSON array elements are skipped over. In contrast, the v2 default expects that Go arrays be unmarshaled from input JSON arrays of the exact same length.
func UnmarshalArrayFromAnyLength(v bool) Options

// Valid reports whether data is a valid JSON encoding.
func Valid(data []byte) bool

// A SyntaxError is a description of a JSON syntax error. [Unmarshal] will return a SyntaxError if the JSON can't be parsed.
type SyntaxError struct{}

  // error occurred after reading Offset bytes
  Offset int64

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v SyntaxError) Error() string

// A Decoder reads and decodes JSON values from an input stream.
type Decoder struct{}

  // UseNumber causes the Decoder to unmarshal a number into an interface value as a [Number] instead of as a float64.
  func (v Decoder) UseNumber()

  // DisallowUnknownFields causes the Decoder to return an error when the destination is a struct and the input contains object keys which do not match any non-ignored, exported fields in the destination.
  func (v Decoder) DisallowUnknownFields()

  // Decode reads the next JSON-encoded value from its input and stores it in the value pointed to by v.
  func (v Decoder) Decode(v any) error

  // Buffered returns a reader of the data remaining in the unread buffer, which may contain zero or more bytes. This is the data already consumed from the input [io.Reader], but not yet read by a [Decoder.Decode] or [Decoder.Token] call. It may contain bytes that do not form valid JSON as it has not yet been validated according to the JSON grammar. The exact amount of buffered data is an implementation detail of the Decoder and may change over time.
  func (v Decoder) Buffered() io.Reader

  // Token returns the next JSON token in the input stream. At the end of the input stream, Token returns nil, [io.EOF].
  func (v Decoder) Token() (Token, error)

  // More reports whether there is another element in the current array or object being parsed.
  func (v Decoder) More() bool

  // InputOffset returns the input stream byte offset of the current decoder position. The offset gives the location of the end of the most recently returned token and the beginning of the next token.
  func (v Decoder) InputOffset() int64

// NewDecoder returns a new decoder that reads from r.
func NewDecoder(r io.Reader) *Decoder

// An Encoder writes JSON values to an output stream.
type Encoder struct{}

  // Encode writes the JSON encoding of v to the stream, followed by a newline character.
  func (v Encoder) Encode(v any) error

  // SetIndent instructs the encoder to format each subsequent encoded value as if indented by the package-level function Indent(dst, src, prefix, indent). Calling SetIndent("", "") disables indentation.
  func (v Encoder) SetIndent(prefix, indent string)

  // SetEscapeHTML specifies whether problematic HTML characters should be escaped inside JSON quoted strings. The default behavior is to escape &, <, and > to \u0026, \u003c, and \u003e to avoid certain safety problems that can arise when embedding JSON in HTML.
  func (v Encoder) SetEscapeHTML(on bool)

// NewEncoder returns a new encoder that writes to w.
func NewEncoder(w io.Writer) *Encoder

// RawMessage is a raw encoded JSON value. It implements [Marshaler] and [Unmarshaler] and can be used to delay JSON decoding or precompute a JSON encoding.
type RawMessage struct{}

// A Token holds a value of one of these types:
type Token struct{}

// A Delim is a JSON array or object delimiter, one of [ ] { or }.
type Delim struct{}

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v Delim) String() string
