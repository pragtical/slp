// Package hkdf implements the HMAC-based Extract-and-Expand Key Derivation Function (HKDF) as defined in RFC 5869.
package hkdf // import "crypto/hkdf"

// Extract generates a pseudorandom key for use with [Expand] from an input secret and an optional independent salt.
func Extract(h func() H, secret, salt []byte) ([]byte, error)

// Expand derives a key from the given hash, key, and optional context info, returning a []byte of length keyLength that can be used as cryptographic key. The extraction step is skipped.
func Expand(h func() H, pseudorandomKey []byte, info string, keyLength int) ([]byte, error)

// Key derives a key from the given hash, secret, salt and context info, returning a []byte of length keyLength that can be used as cryptographic key. Salt and info can be nil.
func Key(h func() Hash, secret, salt []byte, info string, keyLength int) ([]byte, error)
