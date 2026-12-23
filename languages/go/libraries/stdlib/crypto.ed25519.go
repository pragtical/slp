// Package ed25519 implements the Ed25519 signature algorithm.
package ed25519 // import "crypto/ed25519"

// PublicKeySize is the size, in bytes, of public keys as used in this package.
const PublicKeySize

// PrivateKeySize is the size, in bytes, of private keys as used in this package.
const PrivateKeySize

// SignatureSize is the size, in bytes, of signatures generated and verified by this package.
const SignatureSize

// SeedSize is the size, in bytes, of private key seeds. These are the private key representations used by RFC 8032.
const SeedSize

// PublicKey is the type of Ed25519 public keys.
type PublicKey struct{}

  // Equal reports whether pub and x have the same value.
  func (v PublicKey) Equal(x crypto.PublicKey) bool

// PrivateKey is the type of Ed25519 private keys. It implements [crypto.Signer].
type PrivateKey struct{}

  // Public returns the [PublicKey] corresponding to priv.
  func (v PrivateKey) Public() crypto.PublicKey

  // Equal reports whether priv and x have the same value.
  func (v PrivateKey) Equal(x crypto.PrivateKey) bool

  // Seed returns the private key seed corresponding to priv. It is provided for interoperability with RFC 8032. RFC 8032's private keys correspond to seeds in this package.
  func (v PrivateKey) Seed() []byte

  // Sign signs the given message with priv. rand is ignored and can be nil.
  func (v PrivateKey) Sign(rand io.Reader, message []byte, opts crypto.SignerOpts) (signature []byte, err error)

// Options can be used with [PrivateKey.Sign] or [VerifyWithOptions] to select Ed25519 variants.
type Options struct{}

  // Hash can be zero for regular Ed25519, or crypto.SHA512 for Ed25519ph.
  Hash crypto.Hash

  // Context, if not empty, selects Ed25519ctx or provides the context string for Ed25519ph. It can be at most 255 bytes in length.
  Context string

  // HashFunc returns o.Hash.
  func (v Options) HashFunc() crypto.Hash

// GenerateKey generates a public/private key pair using entropy from random.
func GenerateKey(random io.Reader) (PublicKey, PrivateKey, error)

// NewKeyFromSeed calculates a private key from a seed. It will panic if len(seed) is not [SeedSize]. This function is provided for interoperability with RFC 8032. RFC 8032's private keys correspond to seeds in this package.
func NewKeyFromSeed(seed []byte) PrivateKey

// Sign signs the message with privateKey and returns a signature. It will panic if len(privateKey) is not [PrivateKeySize].
func Sign(privateKey PrivateKey, message []byte) []byte

// Verify reports whether sig is a valid signature of message by publicKey. It will panic if len(publicKey) is not [PublicKeySize].
func Verify(publicKey PublicKey, message, sig []byte) bool

// VerifyWithOptions reports whether sig is a valid signature of message by publicKey. A valid signature is indicated by returning a nil error. It will panic if len(publicKey) is not [PublicKeySize].
func VerifyWithOptions(publicKey PublicKey, message, sig []byte, opts *Options) error
