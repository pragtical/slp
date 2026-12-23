// Package aes implements AES encryption (formerly Rijndael), as defined in U.S. Federal Information Processing Standards Publication 197.
package aes // import "crypto/aes"

// The AES block size in bytes.
const BlockSize

// Reports key size error in `crypto/aes`. Inspect it with `errors.As` to recover typed failure details.
type KeySizeError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v KeySizeError) Error() string

// NewCipher creates and returns a new [cipher.Block]. The key argument must be the AES key, either 16, 24, or 32 bytes to select AES-128, AES-192, or AES-256.
func NewCipher(key []byte) (cipher.Block, error)
