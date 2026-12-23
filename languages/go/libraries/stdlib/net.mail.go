// Package mail implements parsing of mail messages.
package mail // import "net/mail"

// A Message represents a parsed mail message.
type Message struct{}

  // Metadata preceding the payload. Inspect its type and length before decoding the body.
  Header Header

  // Body recorded by `Message`. Access this field on the mail package’s `Message` value.
  Body io.Reader

// ReadMessage reads a message from r. The headers are parsed, and the body of the message will be available for reading from msg.Body.
func ReadMessage(r io.Reader) (msg *Message, err error)

// ParseDate parses an RFC 5322 date string.
func ParseDate(date string) (time.Time, error)

// A Header represents the key-value pairs in a mail message header.
type Header struct{}

  // Get gets the first value associated with the given key. It is case insensitive; CanonicalMIMEHeaderKey is used to canonicalize the provided key. If there are no values associated with the key, Get returns "". To access multiple values of a key, or to use non-canonical keys, access the map directly.
  func (v Header) Get(key string) string

  // Date parses the Date header field.
  func (v Header) Date() (time.Time, error)

  // AddressList parses the named header field as a list of addresses.
  func (v Header) AddressList(key string) ([]*Address, error)

// Indicates that the requested message header was absent. An explicitly empty field is a different case.
var ErrHeaderNotPresent

// Address represents a single mail address. An address such as "Barry Gibbs <bg@example.com>" is represented as Address{Name: "Barry Gibbs", Address: "bg@example.com"}.
type Address struct{}

  // Proper name; may be empty.
  Name string

  // user@domain
  Address string

  // String formats the address as a valid RFC 5322 address. If the address's name contains non-ASCII characters the name will be rendered according to RFC 2047.
  func (v Address) String() string

// ParseAddress parses a single RFC 5322 address, e.g. "Barry Gibbs <bg@example.com>"
func ParseAddress(address string) (*Address, error)

// ParseAddressList parses the given string as a list of addresses.
func ParseAddressList(list string) ([]*Address, error)

// An AddressParser is an RFC 5322 address parser.
type AddressParser struct{}

  // WordDecoder optionally specifies a decoder for RFC 2047 encoded-words.
  WordDecoder *mime.WordDecoder

  // Parse parses a single RFC 5322 address of the form "Gogh Fir <gf@example.com>" or "foo@example.com".
  func (v AddressParser) Parse(address string) (*Address, error)

  // ParseList parses the given string as a list of comma-separated addresses of the form "Gogh Fir <gf@example.com>" or "foo@example.com".
  func (v AddressParser) ParseList(list string) ([]*Address, error)
