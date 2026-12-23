// Package pkix contains shared, low level structures used for ASN.1 parsing and serialization of X.509 certificates, CRL and OCSP.
package pkix // import "crypto/x509/pkix"

// AlgorithmIdentifier represents the ASN.1 structure of the same name. See RFC 5280, section 4.1.1.2.
type AlgorithmIdentifier struct{}

  // Algorithm component of the X.509 `AlgorithmIdentifier` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Algorithm asn1.ObjectIdentifier

  // Parameters component of the X.509 `AlgorithmIdentifier` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Parameters asn1.RawValue

// Rdn sequence representation used by `crypto/x509/pkix`. Pass to `pkix.Name.FillFromRDNSequence()`.
type RDNSequence struct{}

  // String returns a string representation of the sequence r, roughly following the RFC 2253 Distinguished Names syntax.
  func (v RDNSequence) String() string

// Group of attribute values occupying one relative distinguished name in an X.509 name sequence.
type RelativeDistinguishedNameSET struct{}

// AttributeTypeAndValue mirrors the ASN.1 structure of the same name in RFC 5280, Section 4.1.2.4.
type AttributeTypeAndValue struct{}

  // Type component of the X.509 `AttributeTypeAndValue` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Type asn1.ObjectIdentifier

  // Value component of the X.509 `AttributeTypeAndValue` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Value any

// AttributeTypeAndValueSET represents a set of ASN.1 sequences of [AttributeTypeAndValue] sequences from RFC 2986 (PKCS #10).
type AttributeTypeAndValueSET struct{}

  // Type component of the X.509 `AttributeTypeAndValueSET` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Type asn1.ObjectIdentifier

  // Value component of the X.509 `AttributeTypeAndValueSET` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Value [][]AttributeTypeAndValue

// Extension represents the ASN.1 structure of the same name. See RFC 5280, section 4.2.
type Extension struct{}

  // ID component of the X.509 `Extension` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Id asn1.ObjectIdentifier

  // If true, a verifier that cannot process the extension must reject the certificate.
  Critical bool

  // Value component of the X.509 `Extension` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Value []byte

// Name represents an X.509 distinguished name. This only includes the common elements of a DN. Note that Name is only an approximation of the X.509 structure. If an accurate representation is needed, asn1.Unmarshal the raw subject or issuer as an [RDNSequence].
type Name struct{}

  // Country component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Country []string

  // Organization component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Organization []string

  // Organizational unit component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  OrganizationalUnit []string

  // Locality component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Locality []string

  // Province component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Province []string

  // Street address component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  StreetAddress []string

  // Postal code component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  PostalCode []string

  // Serial number component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  SerialNumber string

  // Common name component of the X.509 `Name` structure. Preserve it when encoding or decoding the ASN.1 representation.
  CommonName string

  // Names contains all parsed attributes. When parsing distinguished names, this can be used to extract non-standard attributes that are not parsed by this package. When marshaling to RDNSequences, the Names field is ignored, see ExtraNames.
  Names []AttributeTypeAndValue

  // ExtraNames contains attributes to be copied, raw, into any marshaled distinguished names. Values override any attributes with the same OID. The ExtraNames field is not populated when parsing, see Names.
  ExtraNames []AttributeTypeAndValue

  // FillFromRDNSequence populates n from the provided [RDNSequence]. Multi-entry RDNs are flattened, all entries are added to the relevant n fields, and the grouping is not preserved.
  func (v Name) FillFromRDNSequence(rdns *RDNSequence)

  // ToRDNSequence converts n into a single [RDNSequence]. The following attributes are encoded as multi-value RDNs:
  func (v Name) ToRDNSequence() (ret RDNSequence)

  // String returns the string form of n, roughly following the RFC 2253 Distinguished Names syntax.
  func (v Name) String() string

// CertificateList represents the ASN.1 structure of the same name. See RFC 5280, section 5.1. Use Certificate.CheckCRLSignature to verify the signature.
type CertificateList struct{}

  // Tbs cert list component of the X.509 `CertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  TBSCertList TBSCertificateList

  // Algorithm identifier used to interpret the signature bytes.
  SignatureAlgorithm AlgorithmIdentifier

  // Signature value component of the X.509 `CertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  SignatureValue asn1.BitString

  // HasExpired reports whether certList should have been updated by now.
  func (v CertificateList) HasExpired(now time.Time) bool

// TBSCertificateList represents the ASN.1 structure of the same name. See RFC 5280, section 5.1.
type TBSCertificateList struct{}

  // Raw component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Raw asn1.RawContent

  // Version component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Version int

  // Encoded signature covering the signed part of the certificate or request.
  Signature AlgorithmIdentifier

  // Issuer component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Issuer RDNSequence

  // This update component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  ThisUpdate time.Time

  // Next update component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  NextUpdate time.Time

  // Revoked certificates component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  RevokedCertificates []RevokedCertificate

  // Extensions component of the X.509 `TBSCertificateList` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Extensions []Extension

// RevokedCertificate represents the ASN.1 structure of the same name. See RFC 5280, section 5.1.
type RevokedCertificate struct{}

  // Serial number component of the X.509 `RevokedCertificate` structure. Preserve it when encoding or decoding the ASN.1 representation.
  SerialNumber *big.Int

  // Revocation time component of the X.509 `RevokedCertificate` structure. Preserve it when encoding or decoding the ASN.1 representation.
  RevocationTime time.Time

  // Extensions component of the X.509 `RevokedCertificate` structure. Preserve it when encoding or decoding the ASN.1 representation.
  Extensions []Extension
