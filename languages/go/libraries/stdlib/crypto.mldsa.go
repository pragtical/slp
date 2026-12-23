// Package mldsa implements the post-quantum ML-DSA signature scheme specified in [FIPS 204].
package mldsa // import "crypto/mldsa"

// Private key size identifier in `crypto/mldsa`. Refer to it as `mldsa.PrivateKeySize` in comparisons.
const PrivateKeySize

// Mldsa44 public key size identifier in `crypto/mldsa`. Refer to it as `mldsa.MLDSA44PublicKeySize` in comparisons.
const MLDSA44PublicKeySize

// Mldsa65 public key size identifier in `crypto/mldsa`. Refer to it as `mldsa.MLDSA65PublicKeySize` in comparisons.
const MLDSA65PublicKeySize

// Mldsa87 public key size identifier in `crypto/mldsa`. Refer to it as `mldsa.MLDSA87PublicKeySize` in comparisons.
const MLDSA87PublicKeySize

// Mldsa44 signature size identifier in `crypto/mldsa`. Refer to it as `mldsa.MLDSA44SignatureSize` in comparisons.
const MLDSA44SignatureSize

// Mldsa65 signature size identifier in `crypto/mldsa`. Refer to it as `mldsa.MLDSA65SignatureSize` in comparisons.
const MLDSA65SignatureSize

// Mldsa87 signature size identifier in `crypto/mldsa`. Refer to it as `mldsa.MLDSA87SignatureSize` in comparisons.
const MLDSA87SignatureSize

// Parameters represents one of the fixed parameter sets defined in FIPS 204.
type Parameters struct{}

  // PublicKeySize returns the size of public keys for this parameter set, in bytes.
  func (v Parameters) PublicKeySize() int

  // SignatureSize returns the size of signatures for this parameter set, in bytes.
  func (v Parameters) SignatureSize() int

  // String returns the name of the parameter set, e.g. "ML-DSA-44".
  func (v Parameters) String() string

// MLDSA44 returns the ML-DSA-44 parameter set defined in FIPS 204.
func MLDSA44() Parameters

// MLDSA65 returns the ML-DSA-65 parameter set defined in FIPS 204.
func MLDSA65() Parameters

// MLDSA87 returns the ML-DSA-87 parameter set defined in FIPS 204.
func MLDSA87() Parameters

// Options contains additional options for signing and verifying ML-DSA signatures.
type Options struct{}

  // Context can be used to distinguish signatures created for different purposes. It must be at most 255 bytes long, and it is empty by default.
  Context string

  // HashFunc returns zero, to implement the [crypto.SignerOpts] interface.
  func (v Options) HashFunc() crypto.Hash

// PrivateKey is an in-memory ML-DSA private key. It implements [crypto.Signer] and the informal extended [crypto.PrivateKey] interface.
type PrivateKey struct{}

  // Public returns the corresponding [PublicKey] for this private key.
  func (v PrivateKey) Public() crypto.PublicKey

  // Equal reports whether sk and x are the same key (i.e. they are derived from the same seed).
  func (v PrivateKey) Equal(x crypto.PrivateKey) bool

  // PublicKey returns the corresponding [PublicKey] for this private key.
  func (v PrivateKey) PublicKey() *PublicKey

  // Bytes returns the private key seed.
  func (v PrivateKey) Bytes() []byte

  // Sign returns a signature of the given message using this private key.
  func (v PrivateKey) Sign(_ io.Reader, message []byte, opts crypto.SignerOpts) (signature []byte, err error)

  // SignDeterministic works like [PrivateKey.Sign], but the signature is deterministic.
  func (v PrivateKey) SignDeterministic(message []byte, opts crypto.SignerOpts) (signature []byte, err error)

// GenerateKey generates a new random ML-DSA private key.
func GenerateKey(params Parameters) (*PrivateKey, error)

// NewPrivateKey decodes an ML-DSA private key from the given seed.
func NewPrivateKey(params Parameters, seed []byte) (*PrivateKey, error)

// PublicKey is an ML-DSA public key. It implements the informal extended [crypto.PublicKey] interface.
type PublicKey struct{}

  // Bytes returns the public key encoding.
  func (v PublicKey) Bytes() []byte

  // Equal reports whether pk and x are the same key (i.e. they have the same encoding).
  func (v PublicKey) Equal(x crypto.PublicKey) bool

  // Parameters returns the parameters associated with this public key.
  func (v PublicKey) Parameters() Parameters

// NewPublicKey creates a new ML-DSA public key from the given encoding.
func NewPublicKey(params Parameters, encoding []byte) (*PublicKey, error)

// Verify reports whether signature is a valid signature of message by pk. If opts is nil, it's equivalent to the zero value of Options.
func Verify(pk *PublicKey, message []byte, signature []byte, opts *Options) error
