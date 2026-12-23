// Package rc4 implements RC4 encryption, as defined in Bruce Schneier's Applied Cryptography.
package rc4 // import "crypto/rc4"

// A Cipher is an instance of RC4 using a particular key.
type Cipher struct{}

  // Reset zeros the key data and makes the [Cipher] unusable.
  func (v Cipher) Reset()

  // XORKeyStream sets dst to the result of XORing src with the key stream. Dst and src must overlap entirely or not at all.
  func (v Cipher) XORKeyStream(dst, src []byte)

// Reports key size error in `crypto/rc4`. Inspect it with `errors.As` to recover typed failure details.
type KeySizeError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v KeySizeError) Error() string

// NewCipher creates and returns a new [Cipher]. The key argument should be the RC4 key, at least 1 byte and at most 256 bytes.
func NewCipher(key []byte) (*Cipher, error)
