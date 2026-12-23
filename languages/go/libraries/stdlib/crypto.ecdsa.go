// Package ecdsa implements the Elliptic Curve Digital Signature Algorithm, as defined in [FIPS 186-5].
package ecdsa // import "crypto/ecdsa"

// PublicKey represents an ECDSA public key.
type PublicKey struct{}

  // Embedded field `elliptic.Curve`. Access it with `v.Curve` to select this component explicitly.
  Curve elliptic.Curve

  // X, Y are the coordinates of the public key point.
  X *big.Int

  // X, Y are the coordinates of the public key point.
  Y *big.Int

  // ECDH returns k as a [ecdh.PublicKey]. It returns an error if the key is invalid according to the definition of [ecdh.Curve.NewPublicKey], or if the Curve is not supported by crypto/ecdh.
  func (v PublicKey) ECDH() (*ecdh.PublicKey, error)

  // Equal reports whether pub and x have the same value.
  func (v PublicKey) Equal(x crypto.PublicKey) bool

  // Bytes encodes the public key as an uncompressed point according to SEC 1, Version 2.0, Section 2.3.3 (also known as the X9.62 uncompressed format). It returns an error if the public key is invalid.
  func (v PublicKey) Bytes() ([]byte, error)

// ParseUncompressedPublicKey parses a public key encoded as an uncompressed point according to SEC 1, Version 2.0, Section 2.3.3 (also known as the X9.62 uncompressed format). It returns an error if the point is not in uncompressed form, is not on the curve, or is the point at infinity.
func ParseUncompressedPublicKey(curve elliptic.Curve, data []byte) (*PublicKey, error)

// PrivateKey represents an ECDSA private key.
type PrivateKey struct{}

  // Embedded field `PublicKey`. Access it with `v.PublicKey` to select this component explicitly.
  PublicKey PublicKey

  // D is the private scalar value.
  D *big.Int

  // ECDH returns k as a [ecdh.PrivateKey]. It returns an error if the key is invalid according to the definition of [ecdh.Curve.NewPrivateKey], or if the Curve is not supported by [crypto/ecdh].
  func (v PrivateKey) ECDH() (*ecdh.PrivateKey, error)

  // Public returns the public key corresponding to priv.
  func (v PrivateKey) Public() crypto.PublicKey

  // Equal reports whether priv and x have the same value.
  func (v PrivateKey) Equal(x crypto.PrivateKey) bool

  // Bytes encodes the private key as a fixed-length big-endian integer according to SEC 1, Version 2.0, Section 2.3.6 (sometimes referred to as the raw format). It returns an error if the private key is invalid.
  func (v PrivateKey) Bytes() ([]byte, error)

  // Sign signs a hash (which should be the result of hashing a larger message with opts.HashFunc()) using the private key, priv. If the hash is longer than the bit-length of the private key's curve order, the hash will be truncated to that length. It returns the ASN.1 encoded signature, like [SignASN1].
  func (v PrivateKey) Sign(random io.Reader, digest []byte, opts crypto.SignerOpts) ([]byte, error)

// ParseRawPrivateKey parses a private key encoded as a fixed-length big-endian integer, according to SEC 1, Version 2.0, Section 2.3.6 (sometimes referred to as the raw format). It returns an error if the value is not reduced modulo the curve's order, or if it's zero.
func ParseRawPrivateKey(curve elliptic.Curve, data []byte) (*PrivateKey, error)

// GenerateKey generates a new ECDSA private key for the specified curve.
func GenerateKey(c elliptic.Curve, r io.Reader) (*PrivateKey, error)

// SignASN1 signs a hash (which should be the result of hashing a larger message) using the private key, priv. If the hash is longer than the bit-length of the private key's curve order, the hash will be truncated to that length. It returns the ASN.1 encoded signature.
func SignASN1(r io.Reader, priv *PrivateKey, hash []byte) ([]byte, error)

// VerifyASN1 verifies the ASN.1 encoded signature, sig, of hash using the public key, pub. Its return value records whether the signature is valid.
func VerifyASN1(pub *PublicKey, hash, sig []byte) bool

// Sign signs a hash (which should be the result of hashing a larger message) using the private key, priv. If the hash is longer than the bit-length of the private key's curve order, the hash will be truncated to that length. It returns the signature as a pair of integers. Most applications should use [SignASN1] instead of dealing directly with r, s.
func Sign(rand io.Reader, priv *PrivateKey, hash []byte) (r, s *big.Int, err error)

// Verify verifies the signature in r, s of hash using the public key, pub. Its return value records whether the signature is valid. Most applications should use VerifyASN1 instead of dealing directly with r, s.
func Verify(pub *PublicKey, hash []byte, r, s *big.Int) bool
