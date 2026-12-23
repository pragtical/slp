// Package md5 implements the MD5 hash algorithm as defined in RFC 1321.
package md5 // import "crypto/md5"

// The size of an MD5 checksum in bytes.
const Size

// The blocksize of MD5 in bytes.
const BlockSize

// New returns a new [hash.Hash] computing the MD5 checksum. The Hash also implements [encoding.BinaryMarshaler], [encoding.BinaryAppender] and [encoding.BinaryUnmarshaler] to marshal and unmarshal the internal state of the hash.
func New() hash.Hash

// Sum returns the MD5 checksum of the data.
func Sum(data []byte) [Size]byte
