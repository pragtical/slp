// Package mime implements parts of the MIME spec.
package mime // import "mime"

// A WordEncoder is an RFC 2047 encoded-word encoder.
type WordEncoder struct{}

  // Encode returns the encoded-word form of s. If s is ASCII without special characters, it is returned unchanged. The provided charset is the IANA charset name of s. It is case insensitive.
  func (v WordEncoder) Encode(charset, s string) string

// BEncoding represents Base64 encoding scheme as defined by RFC 2045.
const BEncoding

// QEncoding represents the Q-encoding scheme as defined by RFC 2047.
const QEncoding

// A WordDecoder decodes MIME headers containing RFC 2047 encoded-words.
type WordDecoder struct{}

  // CharsetReader, if non-nil, defines a function to generate charset-conversion readers, converting from the provided charset into UTF-8. Charsets are always lower-case. utf-8, iso-8859-1 and us-ascii charsets are handled by default. One of the CharsetReader's result values must be non-nil.
  CharsetReader func(charset string, input io.Reader) (io.Reader, error)

  // Decode decodes an RFC 2047 encoded-word.
  func (v WordDecoder) Decode(word string) (string, error)

  // DecodeHeader decodes all encoded-words of the given string. It returns an error if and only if [WordDecoder.CharsetReader] of d returns an error.
  func (v WordDecoder) DecodeHeader(header string) (string, error)

// FormatMediaType serializes mediatype t and the parameters param as a media type conforming to RFC 2045 and RFC 2616. The type and parameter names are written in lower-case. When any of the arguments result in a standard violation then FormatMediaType returns the empty string.
func FormatMediaType(t string, param map[string]string) string

// ErrInvalidMediaParameter is returned by [ParseMediaType] if the media type value was found but there was an error parsing the optional parameters
var ErrInvalidMediaParameter

// ParseMediaType parses a media type value and any optional parameters, per RFC 1521. Media types are the values in Content-Type and Content-Disposition headers (RFC 2183). On success, ParseMediaType returns the media type converted to lowercase and trimmed of white space and a non-nil map. If there is an error parsing the optional parameter, the media type will be returned along with the error [ErrInvalidMediaParameter]. The returned map, params, maps from the lowercase attribute to the attribute value with its case preserved.
func ParseMediaType(v string) (mediatype string, params map[string]string, err error)

// TypeByExtension returns the MIME type associated with the file extension ext. The extension ext should begin with a leading dot, as in ".html". When ext has no associated type, TypeByExtension returns "".
func TypeByExtension(ext string) string

// ExtensionsByType returns the extensions known to be associated with the MIME type typ. The returned extensions will each begin with a leading dot, as in ".html". When typ has no associated extensions, ExtensionsByType returns an nil slice.
func ExtensionsByType(typ string) ([]string, error)

// AddExtensionType sets the MIME type associated with the extension ext to typ. The extension should begin with a leading dot, as in ".html".
func AddExtensionType(ext, typ string) error
