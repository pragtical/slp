// Package mlkem implements the quantum-resistant key encapsulation method ML-KEM (formerly known as Kyber), as specified in [NIST FIPS 203].
package mlkem // import "crypto/mlkem"

// SharedKeySize is the size of a shared key produced by ML-KEM.
const SharedKeySize

// SeedSize is the size of a seed used to generate a decapsulation key.
const SeedSize

// CiphertextSize768 is the size of a ciphertext produced by ML-KEM-768.
const CiphertextSize768

// EncapsulationKeySize768 is the size of an ML-KEM-768 encapsulation key.
const EncapsulationKeySize768

// CiphertextSize1024 is the size of a ciphertext produced by ML-KEM-1024.
const CiphertextSize1024

// EncapsulationKeySize1024 is the size of an ML-KEM-1024 encapsulation key.
const EncapsulationKeySize1024

// DecapsulationKey768 is the secret key used to decapsulate a shared key from a ciphertext. It includes various precomputed values.
type DecapsulationKey768 struct{}

  // Bytes returns the decapsulation key as a 64-byte seed in the "d || z" form.
  func (v DecapsulationKey768) Bytes() []byte

  // Decapsulate generates a shared key from a ciphertext and a decapsulation key. If the ciphertext is not the correct length, Decapsulate returns an error. A ciphertext that is the correct length but otherwise invalid will not return an error; instead, it will produce a shared key that does not match the sender's, according to FIPS 203.
  func (v DecapsulationKey768) Decapsulate(ciphertext []byte) (sharedKey []byte, err error)

  // EncapsulationKey returns the public encapsulation key necessary to produce ciphertexts.
  func (v DecapsulationKey768) EncapsulationKey() *EncapsulationKey768

  // Encapsulator returns the encapsulation key, like [DecapsulationKey768.EncapsulationKey].
  func (v DecapsulationKey768) Encapsulator() crypto.Encapsulator

// GenerateKey768 generates a new decapsulation key, drawing random bytes from a secure source. The decapsulation key must be kept secret.
func GenerateKey768() (*DecapsulationKey768, error)

// NewDecapsulationKey768 expands a decapsulation key from a 64-byte seed in the "d || z" form. The seed must be uniformly random.
func NewDecapsulationKey768(seed []byte) (*DecapsulationKey768, error)

// An EncapsulationKey768 is the public key used to produce ciphertexts to be decapsulated by the corresponding DecapsulationKey768.
type EncapsulationKey768 struct{}

  // Bytes returns the encapsulation key as a byte slice.
  func (v EncapsulationKey768) Bytes() []byte

  // Encapsulate generates a shared key and an associated ciphertext from an encapsulation key, drawing random bytes from a secure source.
  func (v EncapsulationKey768) Encapsulate() (sharedKey, ciphertext []byte)

// NewEncapsulationKey768 parses an encapsulation key from its encoded form. If the encapsulation key is not valid, NewEncapsulationKey768 returns an error.
func NewEncapsulationKey768(encapsulationKey []byte) (*EncapsulationKey768, error)

// DecapsulationKey1024 is the secret key used to decapsulate a shared key from a ciphertext. It includes various precomputed values.
type DecapsulationKey1024 struct{}

  // Bytes returns the decapsulation key as a 64-byte seed in the "d || z" form.
  func (v DecapsulationKey1024) Bytes() []byte

  // Decapsulate generates a shared key from a ciphertext and a decapsulation key. If the ciphertext is not the correct length, Decapsulate returns an error. A ciphertext that is the correct length but otherwise invalid will not return an error; instead, it will produce a shared key that does not match the sender's, according to FIPS 203.
  func (v DecapsulationKey1024) Decapsulate(ciphertext []byte) (sharedKey []byte, err error)

  // EncapsulationKey returns the public encapsulation key necessary to produce ciphertexts.
  func (v DecapsulationKey1024) EncapsulationKey() *EncapsulationKey1024

  // Encapsulator returns the encapsulation key, like [DecapsulationKey1024.EncapsulationKey].
  func (v DecapsulationKey1024) Encapsulator() crypto.Encapsulator

// GenerateKey1024 generates a new decapsulation key, drawing random bytes from a secure source. The decapsulation key must be kept secret.
func GenerateKey1024() (*DecapsulationKey1024, error)

// NewDecapsulationKey1024 expands a decapsulation key from a 64-byte seed in the "d || z" form. The seed must be uniformly random.
func NewDecapsulationKey1024(seed []byte) (*DecapsulationKey1024, error)

// An EncapsulationKey1024 is the public key used to produce ciphertexts to be decapsulated by the corresponding DecapsulationKey1024.
type EncapsulationKey1024 struct{}

  // Bytes returns the encapsulation key as a byte slice.
  func (v EncapsulationKey1024) Bytes() []byte

  // Encapsulate generates a shared key and an associated ciphertext from an encapsulation key, drawing random bytes from a secure source.
  func (v EncapsulationKey1024) Encapsulate() (sharedKey, ciphertext []byte)

// NewEncapsulationKey1024 parses an encapsulation key from its encoded form. If the encapsulation key is not valid, NewEncapsulationKey1024 returns an error.
func NewEncapsulationKey1024(encapsulationKey []byte) (*EncapsulationKey1024, error)
