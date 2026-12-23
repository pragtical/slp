// Package crypto collects common cryptographic constants.
package crypto // import "crypto"

// Hash identifies a cryptographic hash function that is implemented in another package.
type Hash struct{}

  // HashFunc simply returns the value of h so that [Hash] implements [SignerOpts].
  func (v Hash) HashFunc() Hash

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Hash) String() string

  // Size returns the length, in bytes, of a digest resulting from the given hash function. It doesn't require that the hash function in question be linked into the program.
  func (v Hash) Size() int

  // New returns a new hash.Hash calculating the given hash function. New panics if the hash function is not linked into the binary.
  func (v Hash) New() hash.Hash

  // Available reports whether the given hash function is linked into the binary.
  func (v Hash) Available() bool

// import golang.org/x/crypto/md4
const MD4 Hash

// import crypto/md5
const MD5 Hash

// import crypto/sha1
const SHA1 Hash

// import crypto/sha256
const SHA224 Hash

// import crypto/sha256
const SHA256 Hash

// import crypto/sha512
const SHA384 Hash

// import crypto/sha512
const SHA512 Hash

// no implementation; MD5+SHA1 used for TLS RSA
const MD5SHA1 Hash

// import golang.org/x/crypto/ripemd160
const RIPEMD160 Hash

// import crypto/sha3
const SHA3_224 Hash

// import crypto/sha3
const SHA3_256 Hash

// import crypto/sha3
const SHA3_384 Hash

// import crypto/sha3
const SHA3_512 Hash

// import crypto/sha512
const SHA512_224 Hash

// import crypto/sha512
const SHA512_256 Hash

// import golang.org/x/crypto/blake2s
const BLAKE2s_256 Hash

// import golang.org/x/crypto/blake2b
const BLAKE2b_256 Hash

// import golang.org/x/crypto/blake2b
const BLAKE2b_384 Hash

// import golang.org/x/crypto/blake2b
const BLAKE2b_512 Hash

// MLDSAMu is a sentinel value for a [pre-hashed μ message representative]. It has no implementation, but is used as a [SignerOpts.HashFunc] return value for [crypto/mldsa.PrivateKey.Sign].
const MLDSAMu Hash

// RegisterHash registers a function that returns a new instance of the given hash function. This is intended to be called from the init function in packages that implement hash functions.
func RegisterHash(h Hash, f func() hash.Hash)

// PublicKey represents a public key using an unspecified algorithm.
type PublicKey struct{}

// PrivateKey represents a private key using an unspecified algorithm.
type PrivateKey struct{}

// Signer is an interface for an opaque private key that can be used for signing operations. For example, an RSA key kept in a hardware module.
type Signer struct{}

  // Public returns the public key corresponding to the opaque, private key.
  func (v Signer) Public() PublicKey

  // Sign signs digest with the private key, possibly using entropy from rand. For an RSA key, the resulting signature should be either a PKCS #1 v1.5 or PSS signature (as indicated by opts). For an (EC)DSA key, it should be a DER-serialised, ASN.1 signature structure.
  func (v Signer) Sign(rand io.Reader, digest []byte, opts SignerOpts) (signature []byte, err error)

// MessageSigner is an interface for an opaque private key that can be used for signing operations where the message is not pre-hashed by the caller. It is a superset of the Signer interface so that it can be passed to APIs which accept Signer, which may try to do an interface upgrade.
type MessageSigner struct{}

  // Sign message for `MessageSigner`. Check the returned error before using the result.
  func (v MessageSigner) SignMessage(rand io.Reader, msg []byte, opts SignerOpts) (signature []byte, err error)

// SignerOpts contains options for signing with a [Signer].
type SignerOpts struct{}

  // HashFunc returns an identifier for the hash function used to produce the message passed to Signer.Sign, or else zero to indicate that no hashing was done.
  func (v SignerOpts) HashFunc() Hash

// Decrypter is an interface for an opaque private key that can be used for asymmetric decryption operations. An example would be an RSA key kept in a hardware module.
type Decrypter struct{}

  // Public returns the public key corresponding to the opaque, private key.
  func (v Decrypter) Public() PublicKey

  // Decrypt decrypts msg. The opts argument should be appropriate for the primitive used. See the documentation in each implementation for details.
  func (v Decrypter) Decrypt(rand io.Reader, msg []byte, opts DecrypterOpts) (plaintext []byte, err error)

// Decrypter options representation used by `crypto`. Pass to `crypto.Decrypter.Decrypt()` and `rsa.PrivateKey.Decrypt()`.
type DecrypterOpts struct{}

// SignMessage signs msg with signer. If signer implements [MessageSigner], [MessageSigner.SignMessage] is called directly. Otherwise, msg is hashed with opts.HashFunc() and signed with [Signer.Sign].
func SignMessage(signer Signer, rand io.Reader, msg []byte, opts SignerOpts) (signature []byte, err error)

// Decapsulator is an interface for an opaque private KEM key that can be used for decapsulation operations. For example, an ML-KEM key kept in a hardware module.
type Decapsulator struct{}

  // Encapsulator for `Decapsulator`. Returns `Encapsulator`.
  func (v Decapsulator) Encapsulator() Encapsulator

  // Decapsulate for `Decapsulator`. Check the returned error before using the result.
  func (v Decapsulator) Decapsulate(ciphertext []byte) (sharedKey []byte, err error)

// Encapsulator is an interface for a public KEM key that can be used for encapsulation operations.
type Encapsulator struct{}

  // Bytes for `Encapsulator`. Returns `[]byte`.
  func (v Encapsulator) Bytes() []byte

  // Encapsulate for `Encapsulator`. Returns `(sharedKey, ciphertext []byte)`.
  func (v Encapsulator) Encapsulate() (sharedKey, ciphertext []byte)
