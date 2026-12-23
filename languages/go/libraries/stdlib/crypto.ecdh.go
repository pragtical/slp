// Package ecdh implements Elliptic Curve Diffie-Hellman over NIST curves and Curve25519.
package ecdh // import "crypto/ecdh"

// Curve representation used by `crypto/ecdh`. Pass to `elliptic.GenerateKey()` and `elliptic.Marshal()`.
type Curve struct{}

  // GenerateKey generates a random PrivateKey.
  func (v Curve) GenerateKey(rand io.Reader) (*PrivateKey, error)

  // NewPrivateKey checks that key is valid and returns a PrivateKey.
  func (v Curve) NewPrivateKey(key []byte) (*PrivateKey, error)

  // NewPublicKey checks that key is valid and returns a PublicKey.
  func (v Curve) NewPublicKey(key []byte) (*PublicKey, error)

// PublicKey is an ECDH public key, usually a peer's ECDH share sent over the wire.
type PublicKey struct{}

  // Bytes returns a copy of the encoding of the public key.
  func (v PublicKey) Bytes() []byte

  // Equal returns whether x represents the same public key as k.
  func (v PublicKey) Equal(x crypto.PublicKey) bool

  // Returns `k.curve`.
  func (v PublicKey) Curve() Curve

// KeyExchanger is an interface for an opaque private key that can be used for key exchange operations. For example, an ECDH key kept in a hardware module.
type KeyExchanger struct{}

  // Public key for `KeyExchanger`. Returns `*PublicKey`.
  func (v KeyExchanger) PublicKey() *PublicKey

  // Curve for `KeyExchanger`. Returns `Curve`.
  func (v KeyExchanger) Curve() Curve

  // Ecdh for `KeyExchanger`. Check the returned error before using the result.
  func (v KeyExchanger) ECDH(*PublicKey) ([]byte, error)

// PrivateKey is an ECDH private key, usually kept secret.
type PrivateKey struct{}

  // ECDH performs an ECDH exchange and returns the shared secret. The [PrivateKey] and [PublicKey] must use the same curve.
  func (v PrivateKey) ECDH(remote *PublicKey) ([]byte, error)

  // Bytes returns a copy of the encoding of the private key.
  func (v PrivateKey) Bytes() []byte

  // Equal returns whether x represents the same private key as k.
  func (v PrivateKey) Equal(x crypto.PrivateKey) bool

  // Returns `k.curve`.
  func (v PrivateKey) Curve() Curve

  // Returns `k.publicKey`.
  func (v PrivateKey) PublicKey() *PublicKey

  // Public implements the implicit interface of all standard library private keys. See the docs of [crypto.PrivateKey].
  func (v PrivateKey) Public() crypto.PublicKey

// P256 returns a [Curve] which implements NIST P-256 (FIPS 186-3, section D.2.3), also known as secp256r1 or prime256v1.
func P256() Curve

// P384 returns a [Curve] which implements NIST P-384 (FIPS 186-3, section D.2.4), also known as secp384r1.
func P384() Curve

// P521 returns a [Curve] which implements NIST P-521 (FIPS 186-3, section D.2.5), also known as secp521r1.
func P521() Curve

// X25519 returns a [Curve] which implements the X25519 function over Curve25519 (RFC 7748, Section 5).
func X25519() Curve
