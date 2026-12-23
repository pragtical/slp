// Package cryptotest provides deterministic random source testing.
package cryptotest // import "testing/cryptotest"

// SetGlobalRandom sets a global, deterministic cryptographic randomness source for the duration of test t. It affects crypto/rand, and all implicit sources of cryptographic randomness in the crypto/... packages.
func SetGlobalRandom(t *testing.T, seed uint64)
