// Package hpke implements Hybrid Public Key Encryption (HPKE) as defined in [RFC 9180].
package hpke // import "crypto/hpke"

// The AEAD is one of the three components of an HPKE ciphersuite, implementing symmetric encryption.
type AEAD struct{}

  // ID for `AEAD`. Returns `uint16`.
  func (v AEAD) ID() uint16

// NewAEAD returns the AEAD implementation for the given AEAD ID.
func NewAEAD(id uint16) (AEAD, error)

// AES128GCM returns an AES-128-GCM AEAD implementation.
func AES128GCM() AEAD

// AES256GCM returns an AES-256-GCM AEAD implementation.
func AES256GCM() AEAD

// ChaCha20Poly1305 returns a ChaCha20Poly1305 AEAD implementation.
func ChaCha20Poly1305() AEAD

// ExportOnly returns a placeholder AEAD implementation that cannot encrypt or decrypt, but only export secrets with [Sender.Export] or [Recipient.Export].
func ExportOnly() AEAD

// Sender is a sending HPKE context. It is instantiated with a specific KEM encapsulation key (i.e. the public key), and it is stateful, incrementing the nonce counter for each [Sender.Seal] call.
type Sender struct{}

  // Seal encrypts the provided plaintext, optionally binding to the additional public data aad.
  func (v Sender) Seal(aad, plaintext []byte) ([]byte, error)

  // Export produces a secret value derived from the shared key between sender and recipient. length must be at most 65,535.
  func (v Sender) Export(exporterContext string, length int) ([]byte, error)

// Recipient is a receiving HPKE context. It is instantiated with a specific KEM decapsulation key (i.e. the secret key), and it is stateful, incrementing the nonce counter for each successful [Recipient.Open] call.
type Recipient struct{}

  // Open decrypts the provided ciphertext, optionally binding to the additional public data aad, or returns an error if decryption fails.
  func (v Recipient) Open(aad, ciphertext []byte) ([]byte, error)

  // Export produces a secret value derived from the shared key between sender and recipient. length must be at most 65,535.
  func (v Recipient) Export(exporterContext string, length int) ([]byte, error)

// NewSender returns a sending HPKE context for the provided KEM encapsulation key (i.e. the public key), and using the ciphersuite defined by the combination of KEM, KDF, and AEAD.
func NewSender(pk PublicKey, kdf KDF, aead AEAD, info []byte) (enc []byte, s *Sender, err error)

// NewRecipient returns a receiving HPKE context for the provided KEM decapsulation key (i.e. the secret key), and using the ciphersuite defined by the combination of KEM, KDF, and AEAD.
func NewRecipient(enc []byte, k PrivateKey, kdf KDF, aead AEAD, info []byte) (*Recipient, error)

// Seal instantiates a single-use HPKE sending HPKE context like [NewSender], and then encrypts the provided plaintext like [Sender.Seal] (with no aad). Seal returns the concatenation of the encapsulated key and the ciphertext.
func Seal(pk PublicKey, kdf KDF, aead AEAD, info, plaintext []byte) ([]byte, error)

// Open instantiates a single-use HPKE receiving HPKE context like [NewRecipient], and then decrypts the provided ciphertext like [Recipient.Open] (with no aad). ciphertext must be the concatenation of the encapsulated key and the actual ciphertext.
func Open(k PrivateKey, kdf KDF, aead AEAD, info, ciphertext []byte) ([]byte, error)

// The KDF is one of the three components of an HPKE ciphersuite, implementing key derivation.
type KDF struct{}

  // ID for `KDF`. Returns `uint16`.
  func (v KDF) ID() uint16

// NewKDF returns the KDF implementation for the given KDF ID.
func NewKDF(id uint16) (KDF, error)

// HKDFSHA256 returns an HKDF-SHA256 KDF implementation.
func HKDFSHA256() KDF

// HKDFSHA384 returns an HKDF-SHA384 KDF implementation.
func HKDFSHA384() KDF

// HKDFSHA512 returns an HKDF-SHA512 KDF implementation.
func HKDFSHA512() KDF

// SHAKE128 returns a SHAKE128 KDF implementation.
func SHAKE128() KDF

// SHAKE256 returns a SHAKE256 KDF implementation.
func SHAKE256() KDF

// A KEM is a Key Encapsulation Mechanism, one of the three components of an HPKE ciphersuite.
type KEM struct{}

  // ID returns the HPKE KEM identifier.
  func (v KEM) ID() uint16

  // GenerateKey generates a new key pair.
  func (v KEM) GenerateKey() (PrivateKey, error)

  // NewPublicKey deserializes a public key from bytes.
  func (v KEM) NewPublicKey([]byte) (PublicKey, error)

  // NewPrivateKey deserializes a private key from bytes.
  func (v KEM) NewPrivateKey([]byte) (PrivateKey, error)

  // DeriveKeyPair derives a key pair from the given input keying material.
  func (v KEM) DeriveKeyPair(ikm []byte) (PrivateKey, error)

// NewKEM returns the KEM implementation for the given KEM ID.
func NewKEM(id uint16) (KEM, error)

// A PublicKey is an instantiation of a KEM (one of the three components of an HPKE ciphersuite) with an encapsulation key (i.e. the public key).
type PublicKey struct{}

  // KEM returns the instantiated KEM.
  func (v PublicKey) KEM() KEM

  // Bytes returns the public key as the output of SerializePublicKey.
  func (v PublicKey) Bytes() []byte

// A PrivateKey is an instantiation of a KEM (one of the three components of an HPKE ciphersuite) with a decapsulation key (i.e. the secret key).
type PrivateKey struct{}

  // KEM returns the instantiated KEM.
  func (v PrivateKey) KEM() KEM

  // Bytes returns the private key as the output of SerializePrivateKey, as defined in RFC 9180.
  func (v PrivateKey) Bytes() ([]byte, error)

  // PublicKey returns the corresponding PublicKey.
  func (v PrivateKey) PublicKey() PublicKey

// DHKEM returns a KEM implementing one of
func DHKEM(curve ecdh.Curve) KEM

// NewDHKEMPublicKey returns a PublicKey implementing
func NewDHKEMPublicKey(pub *ecdh.PublicKey) (PublicKey, error)

// NewDHKEMPrivateKey returns a PrivateKey implementing
func NewDHKEMPrivateKey(priv ecdh.KeyExchanger) (PrivateKey, error)

// MLKEM768X25519 returns a KEM implementing MLKEM768-X25519 (a.k.a. X-Wing) from draft-ietf-hpke-pq.
func MLKEM768X25519() KEM

// MLKEM768P256 returns a KEM implementing MLKEM768-P256 from draft-ietf-hpke-pq.
func MLKEM768P256() KEM

// MLKEM1024P384 returns a KEM implementing MLKEM1024-P384 from draft-ietf-hpke-pq.
func MLKEM1024P384() KEM

// NewHybridPublicKey returns a PublicKey implementing one of
func NewHybridPublicKey(pq crypto.Encapsulator, t *ecdh.PublicKey) (PublicKey, error)

// NewHybridPrivateKey returns a PrivateKey implementing
func NewHybridPrivateKey(pq crypto.Decapsulator, t ecdh.KeyExchanger) (PrivateKey, error)

// MLKEM768 returns a KEM implementing ML-KEM-768 from draft-ietf-hpke-pq.
func MLKEM768() KEM

// MLKEM1024 returns a KEM implementing ML-KEM-1024 from draft-ietf-hpke-pq.
func MLKEM1024() KEM

// NewMLKEMPublicKey returns a KEMPublicKey implementing
func NewMLKEMPublicKey(pub crypto.Encapsulator) (PublicKey, error)

// NewMLKEMPrivateKey returns a KEMPrivateKey implementing
func NewMLKEMPrivateKey(priv crypto.Decapsulator) (PrivateKey, error)
