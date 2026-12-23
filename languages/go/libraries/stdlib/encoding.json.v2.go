// Package json implements semantic processing of JSON as specified in RFC 8259.
package json // import "encoding/json/v2"

// Marshal serializes a Go value as a []byte according to the provided marshal and encode options (while ignoring unmarshal or decode options). It does not terminate the output with a newline.
func Marshal(in any, opts ...Options) (out []byte, err error)

// MarshalWrite serializes a Go value into an [io.Writer] according to the provided marshal and encode options (while ignoring unmarshal or decode options). It does not terminate the output with a newline. See [Marshal] for details about the conversion of a Go value into JSON.
func MarshalWrite(out io.Writer, in any, opts ...Options) (err error)

// MarshalEncode serializes a Go value into an [jsontext.Encoder] according to the provided marshal or encode options (while ignoring unmarshal or decode options). The options provided take precedence over options already applied on the [jsontext.Encoder] and only apply for the duration of the marshal call.
func MarshalEncode(out *jsontext.Encoder, in any, opts ...Options) (err error)

// Unmarshal decodes a []byte input into a Go value according to the provided unmarshal and decode options (while ignoring marshal or encode options). The input must be a single JSON value with optional whitespace interspersed. The output must be a non-nil pointer.
func Unmarshal(in []byte, out any, opts ...Options) (err error)

// UnmarshalRead deserializes a Go value from an [io.Reader] according to the provided unmarshal and decode options (while ignoring marshal or encode options). The input must be a single JSON value with optional whitespace interspersed. It consumes the entirety of [io.Reader] until [io.EOF] is encountered, without reporting an error for EOF. The output must be a non-nil pointer. See [Unmarshal] for details about the conversion of JSON into a Go value.
func UnmarshalRead(in io.Reader, out any, opts ...Options) (err error)

// UnmarshalDecode deserializes a Go value from a [jsontext.Decoder] according to the provided unmarshal or decode options (while ignoring marshal or encode options). The options provided take precedence over options already applied on the [jsontext.Decoder] and only apply for the duration of the unmarshal call.
func UnmarshalDecode(in *jsontext.Decoder, out any, opts ...Options) (err error)

// Marshalers is a list of functions that may override the marshal behavior of specific types. Populate [WithMarshalers] to use it with [Marshal], [MarshalWrite], or [MarshalEncode]. A nil *Marshalers is equivalent to an empty list. There are no exported fields or methods on Marshalers.
type Marshalers struct{}

// JoinMarshalers constructs a flattened list of marshal functions. If multiple functions in the list are applicable for a value of a given type, then those earlier in the list take precedence over those that come later. If a function returns [errors.ErrUnsupported], then the next applicable function is called, otherwise the default marshaling behavior is used.
func JoinMarshalers(ms ...*Marshalers) *Marshalers

// Unmarshalers is a list of functions that may override the unmarshal behavior of specific types. Populate [WithUnmarshalers] to use it with [Unmarshal], [UnmarshalRead], or [UnmarshalDecode]. A nil *Unmarshalers is equivalent to an empty list. There are no exported fields or methods on Unmarshalers.
type Unmarshalers struct{}

// JoinUnmarshalers constructs a flattened list of unmarshal functions. If multiple functions in the list are applicable for a value of a given type, then those earlier in the list take precedence over those that come later. If a function returns [errors.ErrUnsupported], then the next applicable function is called, otherwise the default unmarshaling behavior is used.
func JoinUnmarshalers(us ...*Unmarshalers) *Unmarshalers

// MarshalFunc constructs a type-specific marshaler that specifies how to marshal values of type T. T can be any type except a named pointer. The function is always provided with a non-nil pointer value if T is an interface or pointer type.
func MarshalFunc(fn func(T) ([]byte, error)) *Marshalers

// MarshalToFunc constructs a type-specific marshaler that specifies how to marshal values of type T. T can be any type except a named pointer. The function is always provided with a non-nil pointer value if T is an interface or pointer type.
func MarshalToFunc(fn func(*jsontext.Encoder, T) error) *Marshalers

// UnmarshalFunc constructs a type-specific unmarshaler that specifies how to unmarshal values of type T. T must be an unnamed pointer or an interface type. The function is always provided with a non-nil pointer value.
func UnmarshalFunc(fn func([]byte, T) error) *Unmarshalers

// UnmarshalFromFunc constructs a type-specific unmarshaler that specifies how to unmarshal values of type T. T must be an unnamed pointer or an interface type. The function is always provided with a non-nil pointer value.
func UnmarshalFromFunc(fn func(*jsontext.Decoder, T) error) *Unmarshalers

// Marshaler is implemented by types that can marshal themselves. It is recommended that types implement [MarshalerTo] unless the implementation is trying to avoid directly depending on the "jsontext" package.
type Marshaler struct{}

  // Marshal JSON for `Marshaler`. Check the returned error before using the result.
  func (v Marshaler) MarshalJSON() ([]byte, error)

// MarshalerTo is implemented by types that can marshal themselves. It is recommended that types implement MarshalerTo instead of [Marshaler] since it is both more performant and more flexible. If a type implements both Marshaler and MarshalerTo, then MarshalerTo takes precedence. In such a case, both implementations should aim to have equivalent behavior for the default marshal options.
type MarshalerTo struct{}

  // Marshal JSON to for `MarshalerTo`. Check the returned error before using the result.
  func (v MarshalerTo) MarshalJSONTo(*jsontext.Encoder) error

// Unmarshaler is implemented by types that can unmarshal themselves. It is recommended that types implement [UnmarshalerFrom] unless the implementation is trying to avoid a direct dependency on the "jsontext" package.
type Unmarshaler struct{}

  // Unmarshal JSON for `Unmarshaler`. Check the returned error before using the result.
  func (v Unmarshaler) UnmarshalJSON([]byte) error

// UnmarshalerFrom is implemented by types that can unmarshal themselves. It is recommended that types implement UnmarshalerFrom instead of [Unmarshaler] since this is both more performant and more flexible. If a type implements both Unmarshaler and UnmarshalerFrom, then UnmarshalerFrom takes precedence. In such a case, both implementations should aim to have equivalent behavior for the default unmarshal options.
type UnmarshalerFrom struct{}

  // Unmarshal JSON from for `UnmarshalerFrom`. Check the returned error before using the result.
  func (v UnmarshalerFrom) UnmarshalJSONFrom(*jsontext.Decoder) error

// ErrUnknownName indicates that a JSON object member could not be unmarshaled because the name is not known to the target Go struct. This error is directly wrapped within a [SemanticError] when produced.
var ErrUnknownName

// SemanticError describes an error determining the meaning of JSON data as Go data, or vice versa.
type SemanticError struct{}

  // ByteOffset indicates that an error occurred at or after this byte offset.
  ByteOffset int64

  // JSONPointer indicates that an error occurred within this JSON value as indicated using the JSON Pointer notation (see RFC 6901).
  JSONPointer jsontext.Pointer

  // JSONKind is the JSON kind that could not be handled.
  JSONKind jsontext.Kind

  // JSONValue is the JSON number or string that could not be unmarshaled. It is not populated during marshaling.
  JSONValue jsontext.Value

  // GoType is the Go type that could not be handled.
  GoType reflect.Type

  // Err is the underlying error.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v SemanticError) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v SemanticError) Unwrap() error

// Options configure [Marshal], [MarshalWrite], [MarshalEncode], [Unmarshal], [UnmarshalRead], and [UnmarshalDecode] with specific features. Each function takes in a variadic list of options, where properties set in later options override the value of previously set properties.
type Options struct{}

// JoinOptions coalesces the provided list of options into a single Options. Properties set in later options override the value of previously set properties.
func JoinOptions(srcs ...Options) Options

// GetOption returns the value stored in opts with the provided setter, reporting whether the value is present. If not present, the returned value is the zero value for type T.
func GetOption(opts Options, setter func(T) Options) (T, bool)

// DefaultOptionsV2 is the full set of all options that define v2 semantics. It is equivalent to the set of options in [encoding/json.DefaultOptionsV1] all being set to false. All other options are not present.
func DefaultOptionsV2() Options

// StringifyNumbers specifies that types that would normally be encoded as a JSON number instead be encoded as a JSON string containing the equivalent JSON number value. When unmarshaling, the value is parsed from a JSON string containing the JSON number without any surrounding whitespace.
func StringifyNumbers(v bool) Options

// Deterministic specifies that marshaling the same input value will always serialize as the same output bytes.
func Deterministic(v bool) Options

// FormatNilSliceAsNull specifies that a nil Go slice should marshal as a JSON null instead of the default representation as an empty JSON array (or an empty JSON string in the case of ~[]byte).
func FormatNilSliceAsNull(v bool) Options

// FormatNilMapAsNull specifies that a nil Go map should marshal as a JSON null instead of the default representation as an empty JSON object.
func FormatNilMapAsNull(v bool) Options

// OmitZeroStructFields specifies that zero-valued fields of Go struct should be omitted from the marshaled output. A value is considered zero if its type has an "IsZero() bool" method that returns true, or if it lacks such a method and the value is a Go zero value. This option is equivalent to specifying the `omitzero` tag option on every field in a Go struct.
func OmitZeroStructFields(v bool) Options

// MatchCaseInsensitiveNames specifies that JSON object members are matched against Go struct fields using a case-insensitive match of the name. If a name matches multiple fields, the field whose name matches exactly is chosen. If there is none, an error is reported. Go struct fields explicitly marked with `case:strict` or `case:ignore` always use case-sensitive (or case-insensitive) name matching, regardless of the value of this option.
func MatchCaseInsensitiveNames(v bool) Options

// RejectUnknownMembers specifies that unknown members should be rejected when unmarshaling a JSON object.
func RejectUnknownMembers(v bool) Options

// WithMarshalers specifies a list of type-specific marshalers to use, which can be used to override the default marshal behavior for values of particular types.
func WithMarshalers(v *Marshalers) Options

// WithUnmarshalers specifies a list of type-specific unmarshalers to use, which can be used to override the default unmarshal behavior for values of particular types.
func WithUnmarshalers(v *Unmarshalers) Options
