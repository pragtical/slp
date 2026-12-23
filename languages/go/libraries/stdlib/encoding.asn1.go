// Package asn1 implements parsing of DER-encoded ASN.1 data structures, as defined in ITU-T Rec X.690.
package asn1 // import "encoding/asn1"

// A StructuralError suggests that the ASN.1 data is valid, but the Go type which is receiving it doesn't match.
type StructuralError struct{}

  // Message recorded by `StructuralError`. Access this field on the asn1 package’s `StructuralError` value.
  Msg string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v StructuralError) Error() string

// A SyntaxError suggests that the ASN.1 data is invalid.
type SyntaxError struct{}

  // Message recorded by `SyntaxError`. Access this field on the asn1 package’s `SyntaxError` value.
  Msg string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v SyntaxError) Error() string

// BitString is the structure to use when you want an ASN.1 BIT STRING type. A bit string is padded up to the nearest byte in memory and the number of valid bits is recorded. Padding bits will be zero.
type BitString struct{}

  // bits packed into bytes.
  Bytes []byte

  // length in bits.
  BitLength int

  // At returns the bit at the given index. If the index is out of range it returns 0.
  func (v BitString) At(i int) int

  // RightAlign returns a slice where the padding bits are at the beginning. The slice may share memory with the BitString.
  func (v BitString) RightAlign() []byte

// NullRawValue is a [RawValue] with its Tag set to the ASN.1 NULL type tag (5).
var NullRawValue

// NullBytes contains bytes representing the DER-encoded ASN.1 NULL type.
var NullBytes

// An ObjectIdentifier represents an ASN.1 OBJECT IDENTIFIER.
type ObjectIdentifier struct{}

  // Equal reports whether oi and other represent the same identifier.
  func (v ObjectIdentifier) Equal(other ObjectIdentifier) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ObjectIdentifier) String() string

// An Enumerated is represented as a plain int.
type Enumerated struct{}

// A Flag accepts any data and is set to true if present.
type Flag struct{}

// A RawValue represents an undecoded ASN.1 object.
type RawValue struct{}

  // Class recorded by `RawValue`. Access this field on the asn1 package’s `RawValue` value.
  Class int

  // Tag recorded by `RawValue`. Access this field on the asn1 package’s `RawValue` value.
  Tag int

  // Is compound recorded by `RawValue`. Access this field on the asn1 package’s `RawValue` value.
  IsCompound bool

  // Bytes recorded by `RawValue`. The slice preserves the order of the entries.
  Bytes []byte

  // includes the tag and length
  FullBytes []byte

// RawContent is used to signal that the undecoded, DER data needs to be preserved for a struct. To use it, the first field of the struct must have this type. It's an error for any of the other fields to have this type.
type RawContent struct{}

// Unmarshal parses the DER-encoded ASN.1 data structure b and uses the reflect package to fill in an arbitrary value pointed at by val. Because Unmarshal uses the reflect package, the structs being written to must use upper case field names. If val is nil or not a pointer, Unmarshal returns an error.
func Unmarshal(b []byte, val any) (rest []byte, err error)

// UnmarshalWithParams allows field parameters to be specified for the top-level element. The form of the params is the same as the field tags.
func UnmarshalWithParams(b []byte, val any, params string) (rest []byte, err error)

// ASN.1 tags represent the type of the following object.
const TagBoolean

// ASN.1 tags represent the type of the following object.
const TagInteger

// ASN.1 tags represent the type of the following object.
const TagBitString

// ASN.1 tags represent the type of the following object.
const TagOctetString

// ASN.1 tags represent the type of the following object.
const TagNull

// ASN.1 tags represent the type of the following object.
const TagOID

// ASN.1 tags represent the type of the following object.
const TagEnum

// ASN.1 tags represent the type of the following object.
const TagUTF8String

// ASN.1 tags represent the type of the following object.
const TagSequence

// ASN.1 tags represent the type of the following object.
const TagSet

// ASN.1 tags represent the type of the following object.
const TagNumericString

// ASN.1 tags represent the type of the following object.
const TagPrintableString

// ASN.1 tags represent the type of the following object.
const TagT61String

// ASN.1 tags represent the type of the following object.
const TagIA5String

// ASN.1 tags represent the type of the following object.
const TagUTCTime

// ASN.1 tags represent the type of the following object.
const TagGeneralizedTime

// ASN.1 tags represent the type of the following object.
const TagGeneralString

// ASN.1 tags represent the type of the following object.
const TagBMPString

// ASN.1 class types represent the namespace of the tag.
const ClassUniversal

// ASN.1 class types represent the namespace of the tag.
const ClassApplication

// ASN.1 class types represent the namespace of the tag.
const ClassContextSpecific

// ASN.1 class types represent the namespace of the tag.
const ClassPrivate

// Marshal returns the ASN.1 encoding of val.
func Marshal(val any) ([]byte, error)

// MarshalWithParams allows field parameters to be specified for the top-level element. The form of the params is the same as the field tags.
func MarshalWithParams(val any, params string) ([]byte, error)
