// Package des implements the Data Encryption Standard (DES) and the Triple Data Encryption Algorithm (TDEA) as defined in U.S. Federal Information Processing Standards Publication 46-3.
package des // import "crypto/des"

// The DES block size in bytes.
const BlockSize

// Reports key size error in `crypto/des`. Inspect it with `errors.As` to recover typed failure details.
type KeySizeError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v KeySizeError) Error() string

// NewCipher creates and returns a new [cipher.Block].
func NewCipher(key []byte) (cipher.Block, error)

// NewTripleDESCipher creates and returns a new [cipher.Block].
func NewTripleDESCipher(key []byte) (cipher.Block, error)
