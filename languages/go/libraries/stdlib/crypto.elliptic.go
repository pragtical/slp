// Package elliptic implements the standard NIST P-224, P-256, P-384, and P-521 elliptic curves over prime fields.
package elliptic // import "crypto/elliptic"

// A Curve represents a short-form Weierstrass curve with a=-3.
type Curve struct{}

  // Params returns the parameters for the curve.
  func (v Curve) Params() *CurveParams

  // IsOnCurve reports whether the given (x,y) lies on the curve.
  func (v Curve) IsOnCurve(x, y *big.Int) bool

  // Add returns the sum of (x1,y1) and (x2,y2).
  func (v Curve) Add(x1, y1, x2, y2 *big.Int) (x, y *big.Int)

  // Double returns 2*(x,y).
  func (v Curve) Double(x1, y1 *big.Int) (x, y *big.Int)

  // ScalarMult returns k*(x,y) where k is an integer in big-endian form.
  func (v Curve) ScalarMult(x1, y1 *big.Int, k []byte) (x, y *big.Int)

  // ScalarBaseMult returns k*G, where G is the base point of the group and k is an integer in big-endian form.
  func (v Curve) ScalarBaseMult(k []byte) (x, y *big.Int)

// GenerateKey returns a public/private key pair. The private key is generated using the given reader, which must return random data.
func GenerateKey(curve Curve, rand io.Reader) (priv []byte, x, y *big.Int, err error)

// Marshal converts a point on the curve into the uncompressed form specified in SEC 1, Version 2.0, Section 2.3.3. If the point is not on the curve (or is the conventional point at infinity), the behavior is undefined.
func Marshal(curve Curve, x, y *big.Int) []byte

// MarshalCompressed converts a point on the curve into the compressed form specified in SEC 1, Version 2.0, Section 2.3.3. If the point is not on the curve (or is the conventional point at infinity), the behavior is undefined.
func MarshalCompressed(curve Curve, x, y *big.Int) []byte

// Unmarshal converts a point, serialized by [Marshal], into an x, y pair. It is an error if the point is not in uncompressed form, is not on the curve, or is the point at infinity. On error, x = nil.
func Unmarshal(curve Curve, data []byte) (x, y *big.Int)

// UnmarshalCompressed converts a point, serialized by [MarshalCompressed], into an x, y pair. It is an error if the point is not in compressed form, is not on the curve, or is the point at infinity. On error, x = nil.
func UnmarshalCompressed(curve Curve, data []byte) (x, y *big.Int)

// P224 returns a [Curve] which implements NIST P-224 (FIPS 186-3, section D.2.2), also known as secp224r1. The CurveParams.Name of this [Curve] is "P-224".
func P224() Curve

// P256 returns a [Curve] which implements NIST P-256 (FIPS 186-3, section D.2.3), also known as secp256r1 or prime256v1. The CurveParams.Name of this [Curve] is "P-256".
func P256() Curve

// P384 returns a [Curve] which implements NIST P-384 (FIPS 186-3, section D.2.4), also known as secp384r1. The CurveParams.Name of this [Curve] is "P-384".
func P384() Curve

// P521 returns a [Curve] which implements NIST P-521 (FIPS 186-3, section D.2.5), also known as secp521r1. The CurveParams.Name of this [Curve] is "P-521".
func P521() Curve

// CurveParams contains the parameters of an elliptic curve and also provides a generic, non-constant time implementation of [Curve].
type CurveParams struct{}

  // the order of the underlying field
  P *big.Int

  // the order of the base point
  N *big.Int

  // the constant of the curve equation
  B *big.Int

  // (x,y) of the base point
  Gx *big.Int

  // (x,y) of the base point
  Gy *big.Int

  // the size of the underlying field
  BitSize int

  // the canonical name of the curve
  Name string

  // Returns `curve`.
  func (v CurveParams) Params() *CurveParams

  // IsOnCurve implements [Curve.IsOnCurve].
  func (v CurveParams) IsOnCurve(x, y *big.Int) bool

  // Add implements [Curve.Add].
  func (v CurveParams) Add(x1, y1, x2, y2 *big.Int) (*big.Int, *big.Int)

  // Double implements [Curve.Double].
  func (v CurveParams) Double(x1, y1 *big.Int) (*big.Int, *big.Int)

  // ScalarMult implements [Curve.ScalarMult].
  func (v CurveParams) ScalarMult(Bx, By *big.Int, k []byte) (*big.Int, *big.Int)

  // ScalarBaseMult implements [Curve.ScalarBaseMult].
  func (v CurveParams) ScalarBaseMult(k []byte) (*big.Int, *big.Int)
