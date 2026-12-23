// Package rsa implements RSA encryption as specified in PKCS #1 and RFC 8017.
package rsa // import "crypto/rsa"

// PSSSaltLengthAuto causes the salt in a PSS signature to be as large as possible when signing, and to be auto-detected when verifying.
const PSSSaltLengthAuto

// PSSSaltLengthEqualsHash causes the salt length to equal the length of the hash used in the signature.
const PSSSaltLengthEqualsHash

// PSSOptions contains options for creating and verifying PSS signatures.
type PSSOptions struct{}

  // SaltLength controls the length of the salt used in the PSS signature. It can either be a positive number of bytes, or one of the special PSSSaltLength constants.
  SaltLength int

  // Hash is the hash function used to generate the message digest. If not zero, it overrides the hash function passed to SignPSS. It's required when using PrivateKey.Sign.
  Hash crypto.Hash

  // HashFunc returns opts.Hash so that [PSSOptions] implements [crypto.SignerOpts].
  func (v PSSOptions) HashFunc() crypto.Hash

// SignPSS calculates the signature of digest using PSS.
func SignPSS(random io.Reader, priv *PrivateKey, hash crypto.Hash, digest []byte, opts *PSSOptions) ([]byte, error)

// VerifyPSS verifies a PSS signature.
func VerifyPSS(pub *PublicKey, hash crypto.Hash, digest []byte, sig []byte, opts *PSSOptions) error

// EncryptOAEP encrypts the given message with RSA-OAEP.
func EncryptOAEP(hash hash.Hash, random io.Reader, pub *PublicKey, msg []byte, label []byte) ([]byte, error)

// EncryptOAEPWithOptions encrypts the given message with RSA-OAEP using the provided options.
func EncryptOAEPWithOptions(random io.Reader, pub *PublicKey, msg []byte, opts *OAEPOptions) ([]byte, error)

// DecryptOAEP decrypts ciphertext using RSA-OAEP.
func DecryptOAEP(hash hash.Hash, random io.Reader, priv *PrivateKey, ciphertext []byte, label []byte) ([]byte, error)

// SignPKCS1v15 calculates the signature of hashed using RSASSA-PKCS1-V1_5-SIGN from RSA PKCS #1 v1.5. Note that hashed must be the result of hashing the input message using the given hash function. If hash is zero, hashed is signed directly. This isn't advisable except for interoperability.
func SignPKCS1v15(random io.Reader, priv *PrivateKey, hash crypto.Hash, hashed []byte) ([]byte, error)

// VerifyPKCS1v15 verifies an RSA PKCS #1 v1.5 signature. hashed is the result of hashing the input message using the given hash function and sig is the signature. A valid signature is indicated by returning a nil error. If hash is zero then hashed is used directly. This isn't advisable except for interoperability.
func VerifyPKCS1v15(pub *PublicKey, hash crypto.Hash, hashed []byte, sig []byte) error

// PKCS1v15DecryptOptions is for passing options to PKCS #1 v1.5 decryption using the [crypto.Decrypter] interface.
type PKCS1v15DecryptOptions struct{}

  // SessionKeyLen is the length of the session key that is being decrypted. If not zero, then a padding error during decryption will cause a random plaintext of this length to be returned rather than an error. These alternatives happen in constant time.
  SessionKeyLen int

// EncryptPKCS1v15 encrypts the given message with RSA and the padding scheme from PKCS #1 v1.5. The message must be no longer than the length of the public modulus minus 11 bytes.
func EncryptPKCS1v15(random io.Reader, pub *PublicKey, msg []byte) ([]byte, error)

// DecryptPKCS1v15 decrypts a plaintext using RSA and the padding scheme from PKCS #1 v1.5. The random parameter is legacy and ignored, and it can be nil.
func DecryptPKCS1v15(random io.Reader, priv *PrivateKey, ciphertext []byte) ([]byte, error)

// DecryptPKCS1v15SessionKey decrypts a session key using RSA and the padding scheme from PKCS #1 v1.5. The random parameter is legacy and ignored, and it can be nil.
func DecryptPKCS1v15SessionKey(random io.Reader, priv *PrivateKey, ciphertext []byte, key []byte) error

// A PublicKey represents the public part of an RSA key.
type PublicKey struct{}

  // modulus
  N *big.Int

  // public exponent
  E int

  // Size returns the modulus size in bytes. Raw signatures and ciphertexts for or by this public key will have the same size.
  func (v PublicKey) Size() int

  // Equal reports whether pub and x have the same value.
  func (v PublicKey) Equal(x crypto.PublicKey) bool

// OAEPOptions allows passing options to OAEP encryption and decryption through the [PrivateKey.Decrypt] and [EncryptOAEPWithOptions] functions.
type OAEPOptions struct{}

  // Hash is the hash function that will be used when generating the mask.
  Hash crypto.Hash

  // MGFHash is the hash function used for MGF1. If zero, Hash is used instead.
  MGFHash crypto.Hash

  // Label is an arbitrary byte string that must be equal to the value used when encrypting.
  Label []byte

// A PrivateKey represents an RSA key.
type PrivateKey struct{}

  // public part.
  PublicKey PublicKey

  // private exponent
  D *big.Int

  // prime factors of N, has >= 2 elements.
  Primes []*big.Int

  // Precomputed contains precomputed values that speed up RSA operations, if available. It must be generated by calling PrivateKey.Precompute and must not be modified afterwards.
  Precomputed PrecomputedValues

  // Public returns the public key corresponding to priv.
  func (v PrivateKey) Public() crypto.PublicKey

  // Equal reports whether priv and x have equivalent values. It ignores Precomputed values.
  func (v PrivateKey) Equal(x crypto.PrivateKey) bool

  // Sign signs digest with priv, reading randomness from rand. If opts is a *[PSSOptions] then the PSS algorithm will be used, otherwise PKCS #1 v1.5 will be used. digest must be the result of hashing the input message using opts.HashFunc().
  func (v PrivateKey) Sign(rand io.Reader, digest []byte, opts crypto.SignerOpts) ([]byte, error)

  // Decrypt decrypts ciphertext with priv. If opts is nil or of type *[PKCS1v15DecryptOptions] then PKCS #1 v1.5 decryption is performed. Otherwise opts must have type *[OAEPOptions] and OAEP decryption is done.
  func (v PrivateKey) Decrypt(rand io.Reader, ciphertext []byte, opts crypto.DecrypterOpts) (plaintext []byte, err error)

  // Validate performs basic sanity checks on the key. It returns nil if the key is valid, or else an error describing a problem.
  func (v PrivateKey) Validate() error

  // Precompute performs some calculations that speed up private key operations in the future. It is safe to run on non-validated private keys, and it can speed up future calls to [PrivateKey.Validate] for valid keys.
  func (v PrivateKey) Precompute()

// Precomputed values representation used by `crypto/rsa`. Inspect `Dp`, `Dq`, `Qinv` and `CRTValues` on the resulting value.
type PrecomputedValues struct{}

  // D mod (P-1) (or mod Q-1)
  Dp *big.Int

  // D mod (P-1) (or mod Q-1)
  Dq *big.Int

  // Q^-1 mod P
  Qinv *big.Int

  // CRTValues is used for the 3rd and subsequent primes. Due to a historical accident, the CRT for the first two primes is handled differently in PKCS #1 and interoperability is sufficiently important that we mirror this.
  CRTValues []CRTValue

// CRTValue contains the precomputed Chinese remainder theorem values.
type CRTValue struct{}

  // D mod (prime-1).
  Exp *big.Int

  // R·Coeff ≡ 1 mod Prime.
  Coeff *big.Int

  // product of primes prior to this (inc p and q).
  R *big.Int

// GenerateKey generates a random RSA private key of the given bit size.
func GenerateKey(random io.Reader, bits int) (*PrivateKey, error)

// GenerateMultiPrimeKey generates a multi-prime RSA keypair of the given bit size and the given random source.
func GenerateMultiPrimeKey(random io.Reader, nprimes int, bits int) (*PrivateKey, error)

// ErrMessageTooLong is returned when attempting to encrypt or sign a message which is too large for the size of the key. When using [SignPSS], this can also be returned if the size of the salt is too large.
var ErrMessageTooLong

// ErrDecryption represents a failure to decrypt a message. It is deliberately vague to avoid adaptive attacks.
var ErrDecryption

// ErrVerification represents a failure to verify a signature. It is deliberately vague to avoid adaptive attacks.
var ErrVerification
