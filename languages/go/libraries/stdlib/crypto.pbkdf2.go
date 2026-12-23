// Package pbkdf2 implements the key derivation function PBKDF2 as defined in RFC 8018 (PKCS #5 v2.1).
package pbkdf2 // import "crypto/pbkdf2"

// Key derives a key from the password, salt and iteration count, returning a []byte of length keyLength that can be used as cryptographic key. The key is derived based on the method described as PBKDF2 with the HMAC variant using the supplied hash function.
func Key(h func() Hash, password string, salt []byte, iter, keyLength int) ([]byte, error)
