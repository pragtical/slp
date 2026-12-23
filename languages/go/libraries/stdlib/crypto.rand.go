// Package rand implements a cryptographically secure random number generator.
package rand // import "crypto/rand"

// Reader is a global, shared instance of a cryptographically secure random number generator. It is safe for concurrent use.
var Reader io.Reader

// Read fills b with cryptographically secure random bytes. It never returns an error, and always fills b entirely.
func Read(b []byte) (n int, err error)

// Text returns a cryptographically random string using the standard RFC 4648 base32 alphabet for use when a secret string, token, password, or other text is needed. The result contains at least 128 bits of randomness, enough to prevent brute force guessing attacks and to make the likelihood of collisions vanishingly small. A future version may return longer texts as needed to maintain those properties.
func Text() string

// Prime returns a number of the given bit length that is prime with high probability. Prime will return error for any error returned by rand.Read or if bits < 2.
func Prime(r io.Reader, bits int) (*big.Int, error)

// Int returns a uniform random value in [0, max). It panics if max <= 0, and returns an error if rand.Read returns one.
func Int(rand io.Reader, max *big.Int) (n *big.Int, err error)
