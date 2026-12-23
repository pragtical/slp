// Package sha1 implements the SHA-1 hash algorithm as defined in RFC 3174.
package sha1 // import "crypto/sha1"

// The size of a SHA-1 checksum in bytes.
const Size

// The blocksize of SHA-1 in bytes.
const BlockSize

// New returns a new [hash.Hash] computing the SHA1 checksum. The Hash also implements [encoding.BinaryMarshaler], [encoding.BinaryAppender] and [encoding.BinaryUnmarshaler] to marshal and unmarshal the internal state of the hash.
func New() hash.Hash

// Sum returns the SHA-1 checksum of the data.
func Sum(data []byte) [Size]byte
