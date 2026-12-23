// Package xml implements a simple XML 1.0 parser that understands XML name spaces.
package xml // import "encoding/xml"

// Header is a generic XML header suitable for use with the output of [Marshal]. This is not automatically added to any output of this package, it is provided as a convenience.
const Header

// Marshal returns the XML encoding of v.
func Marshal(v any) ([]byte, error)

// Marshaler is the interface implemented by objects that can marshal themselves into valid XML elements.
type Marshaler struct{}

  // Write the receiver as XML using the provided encoder and starting element. Return any encoding error.
  func (v Marshaler) MarshalXML(e *Encoder, start StartElement) error

// MarshalerAttr is the interface implemented by objects that can marshal themselves into valid XML attributes.
type MarshalerAttr struct{}

  // Marshal XML attribute for `MarshalerAttr`. Check the returned error before using the result.
  func (v MarshalerAttr) MarshalXMLAttr(name Name) (Attr, error)

// MarshalIndent works like [Marshal], but each XML element begins on a new indented line that starts with prefix and is followed by one or more copies of indent according to the nesting depth.
func MarshalIndent(v any, prefix, indent string) ([]byte, error)

// An Encoder writes XML data to an output stream.
type Encoder struct{}

  // Indent sets the encoder to generate XML in which each element begins on a new indented line that starts with prefix and is followed by one or more copies of indent according to the nesting depth.
  func (v Encoder) Indent(prefix, indent string)

  // Encode writes the XML encoding of v to the stream.
  func (v Encoder) Encode(v any) error

  // EncodeElement writes the XML encoding of v to the stream, using start as the outermost tag in the encoding.
  func (v Encoder) EncodeElement(v any, start StartElement) error

  // EncodeToken writes the given XML token to the stream. It returns an error if [StartElement] and [EndElement] tokens are not properly matched.
  func (v Encoder) EncodeToken(t Token) error

  // Flush flushes any buffered XML to the underlying writer. See the [Encoder.EncodeToken] documentation for details about when it is necessary.
  func (v Encoder) Flush() error

  // Close the Encoder, indicating that no more data will be written. It flushes any buffered XML to the underlying writer and returns an error if the written XML is invalid (e.g. by containing unclosed elements).
  func (v Encoder) Close() error

// NewEncoder returns a new encoder that writes to w.
func NewEncoder(w io.Writer) *Encoder

// UnsupportedTypeError is returned when [Marshal] encounters a type that cannot be converted into XML.
type UnsupportedTypeError struct{}

  // Type recorded by `UnsupportedTypeError`. Access this field on the xml package’s `UnsupportedTypeError` value.
  Type reflect.Type

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnsupportedTypeError) Error() string

// Unmarshal parses the XML-encoded data and stores the result in the value pointed to by v, which must be an arbitrary struct, slice, or string. Well-formed data that does not fit into v is discarded.
func Unmarshal(data []byte, v any) error

// A Decoder represents an XML parser reading a particular input stream. The parser assumes that its input is encoded in UTF-8.
type Decoder struct{}

  // Decode works like [Unmarshal], except it reads the decoder stream to find the start element.
  func (v Decoder) Decode(v any) error

  // DecodeElement works like [Unmarshal] except that it takes a pointer to the start XML element to decode into v. It is useful when a client reads some raw XML tokens itself but also wants to defer to [Unmarshal] for some elements.
  func (v Decoder) DecodeElement(v any, start *StartElement) error

  // Skip reads tokens until it has consumed the end element matching the most recent start element already consumed, skipping nested structures. It returns nil if it finds an end element matching the start element; otherwise it returns an error describing the problem.
  func (v Decoder) Skip() error

  // Strict defaults to true, enforcing the requirements of the XML specification. If set to false, the parser allows input containing common mistakes: * If an element is missing an end tag, the parser invents end tags as necessary to keep the return values from Token properly balanced. * In attribute values and character data, unknown or malformed character entities (sequences beginning with &) are left alone.
  Strict bool

  // When Strict == false, AutoClose indicates a set of elements to consider closed immediately after they are opened, regardless of whether an end element is present.
  AutoClose []string

  // Entity can be used to map non-standard entity names to string replacements. The parser behaves as if these standard mappings are present in the map, regardless of the actual map content:
  Entity map[string]string

  // CharsetReader, if non-nil, defines a function to generate charset-conversion readers, converting from the provided non-UTF-8 charset into UTF-8. If CharsetReader is nil or returns an error, parsing stops with an error. One of the CharsetReader's result values must be non-nil.
  CharsetReader func(charset string, input io.Reader) (io.Reader, error)

  // DefaultSpace sets the default name space used for unadorned tags, as if the entire XML stream were wrapped in an element containing the attribute xmlns="DefaultSpace".
  DefaultSpace string

  // Token returns the next XML token in the input stream. At the end of the input stream, Token returns nil, [io.EOF].
  func (v Decoder) Token() (Token, error)

  // RawToken is like [Decoder.Token] but does not verify that start and end elements match and does not translate name space prefixes to their corresponding URLs.
  func (v Decoder) RawToken() (Token, error)

  // InputOffset returns the input stream byte offset of the current decoder position. The offset gives the location of the end of the most recently returned token and the beginning of the next token.
  func (v Decoder) InputOffset() int64

  // InputPos returns the line of the current decoder position and the 1 based input position of the line. The position gives the location of the end of the most recently returned token.
  func (v Decoder) InputPos() (line, column int)

// An UnmarshalError represents an error in the unmarshaling process.
type UnmarshalError struct{}

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v UnmarshalError) Error() string

// Unmarshaler is the interface implemented by objects that can unmarshal an XML element description of themselves.
type Unmarshaler struct{}

  // Decode the XML element starting at `start` into the receiver. Consume exactly one element, including its closing tag.
  func (v Unmarshaler) UnmarshalXML(d *Decoder, start StartElement) error

// UnmarshalerAttr is the interface implemented by objects that can unmarshal an XML attribute description of themselves.
type UnmarshalerAttr struct{}

  // Unmarshal XML attribute for `UnmarshalerAttr`. Check the returned error before using the result.
  func (v UnmarshalerAttr) UnmarshalXMLAttr(attr Attr) error

// A TagPathError represents an error in the unmarshaling process caused by the use of field tags with conflicting paths.
type TagPathError struct{}

  // Struct recorded by `TagPathError`. Access this field on the xml package’s `TagPathError` value.
  Struct reflect.Type

  // Field1 recorded by `TagPathError`. Access this field on the xml package’s `TagPathError` value.
  Field1 string

  // Tag1 recorded by `TagPathError`. Access this field on the xml package’s `TagPathError` value.
  Tag1 string

  // Field2 recorded by `TagPathError`. Access this field on the xml package’s `TagPathError` value.
  Field2 string

  // Tag2 recorded by `TagPathError`. Access this field on the xml package’s `TagPathError` value.
  Tag2 string

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v TagPathError) Error() string

// A SyntaxError represents a syntax error in the XML input stream.
type SyntaxError struct{}

  // Message recorded by `SyntaxError`. Access this field on the xml package’s `SyntaxError` value.
  Msg string

  // Line recorded by `SyntaxError`. Access this field on the xml package’s `SyntaxError` value.
  Line int

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v SyntaxError) Error() string

// A Name represents an XML name (Local) annotated with a name space identifier (Space). In tokens returned by [Decoder.Token], the Space identifier is given as a canonical URL, not the short prefix used in the document being parsed.
type Name struct{}

  // Space recorded by `Name`. Access this field on the xml package’s `Name` value.
  Space string

  // Local recorded by `Name`. Access this field on the xml package’s `Name` value.
  Local string

// An Attr represents an attribute in an XML element (Name=Value).
type Attr struct{}

  // Name recorded by `Attr`. Access this field on the xml package’s `Attr` value.
  Name Name

  // Value recorded by `Attr`. Access this field on the xml package’s `Attr` value.
  Value string

// A Token is an interface holding one of the token types: [StartElement], [EndElement], [CharData], [Comment], [ProcInst], or [Directive].
type Token struct{}

// A StartElement represents an XML start element.
type StartElement struct{}

  // Name recorded by `StartElement`. Access this field on the xml package’s `StartElement` value.
  Name Name

  // Attribute recorded by `StartElement`. The slice preserves the order of the entries.
  Attr []Attr

  // Copy creates a new copy of StartElement.
  func (v StartElement) Copy() StartElement

  // End returns the corresponding XML end element.
  func (v StartElement) End() EndElement

// An EndElement represents an XML end element.
type EndElement struct{}

  // Name recorded by `EndElement`. Access this field on the xml package’s `EndElement` value.
  Name Name

// A CharData represents XML character data (raw text), in which XML escape sequences have been replaced by the characters they represent.
type CharData struct{}

  // Copy creates a new copy of CharData.
  func (v CharData) Copy() CharData

// A Comment represents an XML comment of the form <!--comment-->. The bytes do not include the <!-- and --> comment markers.
type Comment struct{}

  // Copy creates a new copy of Comment.
  func (v Comment) Copy() Comment

// A ProcInst represents an XML processing instruction of the form <?target inst?>
type ProcInst struct{}

  // Target recorded by `ProcInst`. Access this field on the xml package’s `ProcInst` value.
  Target string

  // Inst recorded by `ProcInst`. The slice preserves the order of the entries.
  Inst []byte

  // Copy creates a new copy of ProcInst.
  func (v ProcInst) Copy() ProcInst

// A Directive represents an XML directive of the form <!text>. The bytes do not include the <! and > markers.
type Directive struct{}

  // Copy creates a new copy of Directive.
  func (v Directive) Copy() Directive

// CopyToken returns a copy of a Token.
func CopyToken(t Token) Token

// A TokenReader is anything that can decode a stream of XML tokens, including a [Decoder].
type TokenReader struct{}

  // Token for `TokenReader`. Check the returned error before using the result.
  func (v TokenReader) Token() (Token, error)

// NewDecoder creates a new XML parser reading from r. If r does not implement [io.ByteReader], NewDecoder will do its own buffering.
func NewDecoder(r io.Reader) *Decoder

// NewTokenDecoder creates a new XML parser using an underlying token stream.
func NewTokenDecoder(t TokenReader) *Decoder

// HTMLEntity is an entity map containing translations for the standard HTML entity characters.
var HTMLEntity map[string]string

// HTMLAutoClose is the set of HTML elements that should be considered to close automatically.
var HTMLAutoClose []string

// EscapeText writes to w the properly escaped XML equivalent of the plain text data s.
func EscapeText(w io.Writer, s []byte) error

// Escape is like [EscapeText] but omits the error return value. It is provided for backwards compatibility with Go 1.0. Code targeting Go 1.1 or later should use [EscapeText].
func Escape(w io.Writer, s []byte)
