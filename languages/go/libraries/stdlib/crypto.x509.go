// Package x509 implements a subset of the X.509 standard.
package x509 // import "crypto/x509"

// CertPool is a set of certificates.
type CertPool struct{}

  // Clone returns a copy of s.
  func (v CertPool) Clone() *CertPool

  // AddCert adds a certificate to a pool.
  func (v CertPool) AddCert(cert *Certificate)

  // AppendCertsFromPEM attempts to parse a series of PEM encoded certificates. It appends any certificates found to s and reports whether any certificates were successfully parsed.
  func (v CertPool) AppendCertsFromPEM(pemCerts []byte) (ok bool)

  // Subjects returns a list of the DER-encoded subjects of all of the certificates in the pool.
  func (v CertPool) Subjects() [][]byte

  // Equal reports whether s and other are equal.
  func (v CertPool) Equal(other *CertPool) bool

  // AddCertWithConstraint adds a certificate to the pool with the additional constraint. When Certificate.Verify builds a chain which is rooted by cert, it will additionally pass the whole chain to constraint to determine its validity. If constraint returns a non-nil error, the chain will be discarded. constraint may be called concurrently from multiple goroutines.
  func (v CertPool) AddCertWithConstraint(cert *Certificate, constraint func([]*Certificate) error)

// NewCertPool returns a new, empty CertPool.
func NewCertPool() *CertPool

// SystemCertPool returns a copy of the system cert pool.
func SystemCertPool() (*CertPool, error)

// An OID represents an ASN.1 OBJECT IDENTIFIER.
type OID struct{}

  // AppendText implements [encoding.TextAppender]
  func (v OID) AppendText(b []byte) ([]byte, error)

  // MarshalText implements [encoding.TextMarshaler]
  func (v OID) MarshalText() ([]byte, error)

  // UnmarshalText implements [encoding.TextUnmarshaler]
  func (v OID) UnmarshalText(text []byte) error

  // AppendBinary implements [encoding.BinaryAppender]
  func (v OID) AppendBinary(b []byte) ([]byte, error)

  // MarshalBinary implements [encoding.BinaryMarshaler]
  func (v OID) MarshalBinary() ([]byte, error)

  // UnmarshalBinary implements [encoding.BinaryUnmarshaler]
  func (v OID) UnmarshalBinary(b []byte) error

  // Equal returns true when oid and other represents the same Object Identifier.
  func (v OID) Equal(other OID) bool

  // EqualASN1OID returns whether an OID equals an asn1.ObjectIdentifier. If asn1.ObjectIdentifier cannot represent the OID specified by oid, because a component of OID requires more than 31 bits, it returns false.
  func (v OID) EqualASN1OID(other asn1.ObjectIdentifier) bool

  // String returns the string representation of the Object Identifier.
  func (v OID) String() string

// ParseOID parses a Object Identifier string, represented by ASCII numbers separated by dots.
func ParseOID(oid string) (OID, error)

// OIDFromInts creates a new OID using ints, each integer is a separate component.
func OIDFromInts(oid []uint64) (OID, error)

// OIDFromASN1OID creates a new OID using asn1OID.
func OIDFromASN1OID(asn1OID asn1.ObjectIdentifier) (OID, error)

// ParseCertificate parses a single certificate from the given ASN.1 DER data.
func ParseCertificate(der []byte) (*Certificate, error)

// ParseCertificates parses one or more certificates from the given ASN.1 DER data. The certificates must be concatenated with no intermediate padding.
func ParseCertificates(der []byte) ([]*Certificate, error)

// ParseRevocationList parses a X509 v2 [Certificate] Revocation List from the given ASN.1 DER data.
func ParseRevocationList(der []byte) (*RevocationList, error)

// Pem cipher representation used by `crypto/x509`. Pass to `x509.EncryptPEMBlock()`.
type PEMCipher struct{}

// Possible values for the EncryptPEMBlock encryption algorithm.
const PEMCipherDES PEMCipher

// Possible values for the EncryptPEMBlock encryption algorithm.
const PEMCipher3DES PEMCipher

// Possible values for the EncryptPEMBlock encryption algorithm.
const PEMCipherAES128 PEMCipher

// Possible values for the EncryptPEMBlock encryption algorithm.
const PEMCipherAES192 PEMCipher

// Possible values for the EncryptPEMBlock encryption algorithm.
const PEMCipherAES256 PEMCipher

// IsEncryptedPEMBlock returns whether the PEM block is password encrypted according to RFC 1423.
func IsEncryptedPEMBlock(b *pem.Block) bool

// IncorrectPasswordError is returned when an incorrect password is detected.
var IncorrectPasswordError

// DecryptPEMBlock takes a PEM block encrypted according to RFC 1423 and the password used to encrypt it and returns a slice of decrypted DER encoded bytes. It inspects the DEK-Info header to determine the algorithm used for decryption. If no DEK-Info header is present, an error is returned. If an incorrect password is detected an [IncorrectPasswordError] is returned. Because of deficiencies in the format, it's not always possible to detect an incorrect password. In these cases no error will be returned but the decrypted DER bytes will be random noise.
func DecryptPEMBlock(b *pem.Block, password []byte) ([]byte, error)

// EncryptPEMBlock returns a PEM block of the specified type holding the given DER encoded data encrypted with the specified algorithm and password according to RFC 1423.
func EncryptPEMBlock(rand io.Reader, blockType string, data, password []byte, alg PEMCipher) (*pem.Block, error)

// ParsePKCS1PrivateKey parses an [RSA] private key in PKCS #1, ASN.1 DER form.
func ParsePKCS1PrivateKey(der []byte) (*rsa.PrivateKey, error)

// MarshalPKCS1PrivateKey converts an [RSA] private key to PKCS #1, ASN.1 DER form.
func MarshalPKCS1PrivateKey(key *rsa.PrivateKey) []byte

// ParsePKCS1PublicKey parses an [RSA] public key in PKCS #1, ASN.1 DER form.
func ParsePKCS1PublicKey(der []byte) (*rsa.PublicKey, error)

// MarshalPKCS1PublicKey converts an [RSA] public key to PKCS #1, ASN.1 DER form.
func MarshalPKCS1PublicKey(key *rsa.PublicKey) []byte

// ParsePKCS8PrivateKey parses an unencrypted private key in PKCS #8, ASN.1 DER form.
func ParsePKCS8PrivateKey(der []byte) (key any, err error)

// MarshalPKCS8PrivateKey converts a private key to PKCS #8, ASN.1 DER form.
func MarshalPKCS8PrivateKey(key any) ([]byte, error)

// SetFallbackRoots sets the roots to use during certificate verification, if no custom roots are specified and a platform verifier or a system certificate pool is not available (for instance in a container which does not have a root certificate bundle). SetFallbackRoots will panic if roots is nil.
func SetFallbackRoots(roots *CertPool)

// ParseECPrivateKey parses an EC private key in SEC 1, ASN.1 DER form.
func ParseECPrivateKey(der []byte) (*ecdsa.PrivateKey, error)

// MarshalECPrivateKey converts an EC private key to SEC 1, ASN.1 DER form.
func MarshalECPrivateKey(key *ecdsa.PrivateKey) ([]byte, error)

// Invalid reason representation used by `crypto/x509`. Use the package’s named type when exchanging values with this API.
type InvalidReason struct{}

// NotAuthorizedToSign results when a certificate is signed by another which isn't marked as a CA certificate.
const NotAuthorizedToSign InvalidReason

// Expired results when a certificate has expired, based on the time given in the VerifyOptions.
const Expired InvalidReason

// CANotAuthorizedForThisName results when an intermediate or root certificate has a name constraint which doesn't permit a DNS or other name (including IP address) in the leaf certificate.
const CANotAuthorizedForThisName InvalidReason

// TooManyIntermediates results when a path length constraint is violated.
const TooManyIntermediates InvalidReason

// IncompatibleUsage results when the certificate's key usage indicates that it may only be used for a different purpose.
const IncompatibleUsage InvalidReason

// NameMismatch results when the subject name of a parent certificate does not match the issuer name in the child.
const NameMismatch InvalidReason

// NameConstraintsWithoutSANs is a legacy error and is no longer returned.
const NameConstraintsWithoutSANs InvalidReason

// UnconstrainedName results when a CA certificate contains permitted name constraints, but leaf certificate contains a name of an unsupported or unconstrained type.
const UnconstrainedName InvalidReason

// TooManyConstraints results when the number of comparison operations needed to check a certificate exceeds the limit set by VerifyOptions.MaxConstraintComparisions. This limit exists to prevent pathological certificates can consuming excessive amounts of CPU time to verify.
const TooManyConstraints InvalidReason

// CANotAuthorizedForExtKeyUsage results when an intermediate or root certificate does not permit a requested extended key usage.
const CANotAuthorizedForExtKeyUsage InvalidReason

// NoValidChains results when there are no valid chains to return.
const NoValidChains InvalidReason

// CertificateInvalidError results when an odd error occurs. Users of this library probably want to handle all these errors uniformly.
type CertificateInvalidError struct{}

  // Cert recorded by `CertificateInvalidError`. Can be nil when the corresponding information is absent.
  Cert *Certificate

  // Reason recorded by `CertificateInvalidError`. Access this field on the x509 package’s `CertificateInvalidError` value.
  Reason InvalidReason

  // Detail recorded by `CertificateInvalidError`. Access this field on the x509 package’s `CertificateInvalidError` value.
  Detail string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v CertificateInvalidError) Error() string

// HostnameError results when the set of authorized names doesn't match the requested name.
type HostnameError struct{}

  // Certificate recorded by `HostnameError`. Can be nil when the corresponding information is absent.
  Certificate *Certificate

  // Host recorded by `HostnameError`. Access this field on the x509 package’s `HostnameError` value.
  Host string

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v HostnameError) Error() string

// UnknownAuthorityError results when the certificate issuer is unknown
type UnknownAuthorityError struct{}

  // Cert recorded by `UnknownAuthorityError`. Can be nil when the corresponding information is absent.
  Cert *Certificate

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnknownAuthorityError) Error() string

// SystemRootsError results when we fail to load the system root certificates.
type SystemRootsError struct{}

  // Underlying failure. Use `errors.Is` or `errors.As` to examine the cause without parsing the message.
  Err error

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v SystemRootsError) Error() string

  // Return the underlying error so `errors.Is` and `errors.As` can traverse the error chain.
  func (v SystemRootsError) Unwrap() error

// VerifyOptions contains parameters for Certificate.Verify.
type VerifyOptions struct{}

  // DNSName, if set, is checked against the leaf certificate with Certificate.VerifyHostname or the platform verifier.
  DNSName string

  // Intermediates is an optional pool of certificates that are not trust anchors, but can be used to form a chain from the leaf certificate to a root certificate.
  Intermediates *CertPool

  // Roots is the set of trusted root certificates the leaf certificate needs to chain up to. If nil, the system roots or the platform verifier are used.
  Roots *CertPool

  // CurrentTime is used to check the validity of all certificates in the chain. If zero, the current time is used.
  CurrentTime time.Time

  // KeyUsages specifies which Extended Key Usage values are acceptable. A chain is accepted if it allows any of the listed values. An empty list means ExtKeyUsageServerAuth. To accept any key usage, include ExtKeyUsageAny.
  KeyUsages []ExtKeyUsage

  // MaxConstraintComparisions is the maximum number of comparisons to perform when checking a given certificate's name constraints. If zero, a sensible default is used. This limit prevents pathological certificates from consuming excessive amounts of CPU time when validating. It does not apply to the platform verifier.
  MaxConstraintComparisions int

  // CertificatePolicies specifies which certificate policy OIDs are acceptable during policy validation. An empty CertificatePolices field implies any valid policy is acceptable.
  CertificatePolicies []OID

// A Certificate represents an X.509 certificate.
type Certificate struct{}

  // Verify attempts to verify c by building one or more chains from c to a certificate in opts.Roots, using certificates in opts.Intermediates if needed. If successful, it returns one or more chains where the first element of the chain is c and the last element is from opts.Roots.
  func (v Certificate) Verify(opts VerifyOptions) ([][]*Certificate, error)

  // VerifyHostname returns nil if c is a valid certificate for the named host. Otherwise it returns an error describing the mismatch.
  func (v Certificate) VerifyHostname(h string) error

  // Complete ASN.1 DER content (certificate, signature algorithm and signature).
  Raw []byte

  // Certificate part of raw ASN.1 DER content.
  RawTBSCertificate []byte

  // DER encoded SubjectPublicKeyInfo.
  RawSubjectPublicKeyInfo []byte

  // DER encoded Subject
  RawSubject []byte

  // DER encoded Issuer
  RawIssuer []byte

  // DER encoded AlgorithmIdentifier
  RawSignatureAlgorithm []byte

  // Encoded signature covering the signed part of the certificate or request.
  Signature []byte

  // Algorithm identifier used to interpret the signature bytes.
  SignatureAlgorithm SignatureAlgorithm

  // Algorithm used to interpret the subject’s public key.
  PublicKeyAlgorithm PublicKeyAlgorithm

  // Public key recorded by `Certificate`. Access this field on the x509 package’s `Certificate` value.
  PublicKey any

  // Version recorded by `Certificate`. Access this field on the x509 package’s `Certificate` value.
  Version int

  // Serial number recorded by `Certificate`. Can be nil when the corresponding information is absent.
  SerialNumber *big.Int

  // Issuer recorded by `Certificate`. Access this field on the x509 package’s `Certificate` value.
  Issuer pkix.Name

  // Subject recorded by `Certificate`. Access this field on the x509 package’s `Certificate` value.
  Subject pkix.Name

  // Validity bounds.
  NotBefore time.Time

  // Validity bounds.
  NotAfter time.Time

  // Key usage recorded by `Certificate`. Access this field on the x509 package’s `Certificate` value.
  KeyUsage KeyUsage

  // Extensions contains raw X.509 extensions. When parsing certificates, this can be used to extract non-critical extensions that are not parsed by this package. When marshaling certificates, the Extensions field is ignored, see ExtraExtensions.
  Extensions []pkix.Extension

  // ExtraExtensions contains extensions to be copied, raw, into any marshaled certificates. Values override any extensions that would otherwise be produced based on the other fields. The ExtraExtensions field is not populated when parsing certificates, see Extensions.
  ExtraExtensions []pkix.Extension

  // UnhandledCriticalExtensions contains a list of extension IDs that were not (fully) processed when parsing. Verify will fail if this slice is non-empty, unless verification is delegated to an OS library which understands all the critical extensions.
  UnhandledCriticalExtensions []asn1.ObjectIdentifier

  // Sequence of extended key usages.
  ExtKeyUsage []ExtKeyUsage

  // Encountered extended key usages unknown to this package.
  UnknownExtKeyUsage []asn1.ObjectIdentifier

  // BasicConstraintsValid indicates whether IsCA, MaxPathLen, and MaxPathLenZero are valid.
  BasicConstraintsValid bool

  // Is ca recorded by `Certificate`. Access this field on the x509 package’s `Certificate` value.
  IsCA bool

  // MaxPathLen and MaxPathLenZero indicate the presence and value of the BasicConstraints' "pathLenConstraint".
  MaxPathLen int

  // MaxPathLenZero indicates that BasicConstraintsValid==true and MaxPathLen==0 should be interpreted as an actual maximum path length of zero. Otherwise, that combination is interpreted as MaxPathLen not being set.
  MaxPathLenZero bool

  // Subject key ID recorded by `Certificate`. The slice preserves the order of the entries.
  SubjectKeyId []byte

  // Authority key ID recorded by `Certificate`. The slice preserves the order of the entries.
  AuthorityKeyId []byte

  // RFC 5280, 4.2.2.1 (Authority Information Access)
  OCSPServer []string

  // Issuing certificate URL recorded by `Certificate`. The slice preserves the order of the entries.
  IssuingCertificateURL []string

  // Subject Alternate Name values. (Note that these values may not be valid if invalid values were contained within a parsed certificate. For example, an element of DNSNames may not be a valid DNS domain name.)
  DNSNames []string

  // Email addresses recorded by `Certificate`. The slice preserves the order of the entries.
  EmailAddresses []string

  // IP addresses recorded by `Certificate`. The slice preserves the order of the entries.
  IPAddresses []net.IP

  // Ur is recorded by `Certificate`. The slice preserves the order of the entries.
  URIs []*url.URL

  // Name constraints
  PermittedDNSDomainsCritical bool

  // Permitted DNS domains recorded by `Certificate`. The slice preserves the order of the entries.
  PermittedDNSDomains []string

  // Excluded DNS domains recorded by `Certificate`. The slice preserves the order of the entries.
  ExcludedDNSDomains []string

  // Permitted IP ranges recorded by `Certificate`. The slice preserves the order of the entries.
  PermittedIPRanges []*net.IPNet

  // Excluded IP ranges recorded by `Certificate`. The slice preserves the order of the entries.
  ExcludedIPRanges []*net.IPNet

  // Permitted email addresses recorded by `Certificate`. The slice preserves the order of the entries.
  PermittedEmailAddresses []string

  // Excluded email addresses recorded by `Certificate`. The slice preserves the order of the entries.
  ExcludedEmailAddresses []string

  // Permitted URI domains recorded by `Certificate`. The slice preserves the order of the entries.
  PermittedURIDomains []string

  // Excluded URI domains recorded by `Certificate`. The slice preserves the order of the entries.
  ExcludedURIDomains []string

  // CRL Distribution Points
  CRLDistributionPoints []string

  // PolicyIdentifiers contains asn1.ObjectIdentifiers, the components of which are limited to int32. If a certificate contains a policy which cannot be represented by asn1.ObjectIdentifier, it will not be included in PolicyIdentifiers, but will be present in Policies, which contains all parsed policy OIDs. See CreateCertificate for context about how this field and the Policies field interact.
  PolicyIdentifiers []asn1.ObjectIdentifier

  // Policies contains all policy identifiers included in the certificate. See CreateCertificate for context about how this field and the PolicyIdentifiers field interact. In Go 1.22, encoding/gob cannot handle and ignores this field.
  Policies []OID

  // InhibitAnyPolicy and InhibitAnyPolicyZero indicate the presence and value of the inhibitAnyPolicy extension.
  InhibitAnyPolicy int

  // InhibitAnyPolicyZero indicates that InhibitAnyPolicy==0 should be interpreted as an actual maximum path length of zero. Otherwise, that combination is interpreted as InhibitAnyPolicy not being set.
  InhibitAnyPolicyZero bool

  // InhibitPolicyMapping and InhibitPolicyMappingZero indicate the presence and value of the inhibitPolicyMapping field of the policyConstraints extension.
  InhibitPolicyMapping int

  // InhibitPolicyMappingZero indicates that InhibitPolicyMapping==0 should be interpreted as an actual maximum path length of zero. Otherwise, that combination is interpreted as InhibitAnyPolicy not being set.
  InhibitPolicyMappingZero bool

  // RequireExplicitPolicy and RequireExplicitPolicyZero indicate the presence and value of the requireExplicitPolicy field of the policyConstraints extension.
  RequireExplicitPolicy int

  // RequireExplicitPolicyZero indicates that RequireExplicitPolicy==0 should be interpreted as an actual maximum path length of zero. Otherwise, that combination is interpreted as InhibitAnyPolicy not being set.
  RequireExplicitPolicyZero bool

  // PolicyMappings contains a list of policy mappings included in the certificate.
  PolicyMappings []PolicyMapping

  // Equal for `Certificate`. Returns `bool`.
  func (v Certificate) Equal(other *Certificate) bool

  // CheckSignatureFrom verifies that the signature on c is a valid signature from parent.
  func (v Certificate) CheckSignatureFrom(parent *Certificate) error

  // CheckSignature verifies that signature is a valid signature over signed from c's public key.
  func (v Certificate) CheckSignature(algo SignatureAlgorithm, signed, signature []byte) error

  // CheckCRLSignature checks that the signature in crl is from c.
  func (v Certificate) CheckCRLSignature(crl *pkix.CertificateList) error

  // CreateCRL returns a DER encoded CRL, signed by this Certificate, that contains the given list of revoked certificates.
  func (v Certificate) CreateCRL(rand io.Reader, priv any, revokedCerts []pkix.RevokedCertificate, now, expiry time.Time) (crlBytes []byte, err error)

// ParsePKIXPublicKey parses a public key in PKIX, ASN.1 DER form. The encoded public key is a SubjectPublicKeyInfo structure (see RFC 5280, Section 4.1).
func ParsePKIXPublicKey(derBytes []byte) (pub any, err error)

// MarshalPKIXPublicKey converts a public key to PKIX, ASN.1 DER form. The encoded public key is a SubjectPublicKeyInfo structure (see RFC 5280, Section 4.1).
func MarshalPKIXPublicKey(pub any) ([]byte, error)

// Signature algorithm representation used by `crypto/x509`. Pass to `x509.Certificate.CheckSignature()`.
type SignatureAlgorithm struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v SignatureAlgorithm) String() string

// Value `0` of type `SignatureAlgorithm`. Compare against `x509.UnknownSignatureAlgorithm`.
const UnknownSignatureAlgorithm SignatureAlgorithm

// Unsupported.
const MD2WithRSA SignatureAlgorithm

// Only supported for signing, not verification.
const MD5WithRSA SignatureAlgorithm

// Only supported for signing, and verification of CRLs, CSRs, and OCSP responses.
const SHA1WithRSA SignatureAlgorithm

// Value `4` of type `SignatureAlgorithm`. Compare against `x509.SHA256WithRSA`.
const SHA256WithRSA SignatureAlgorithm

// Value `5` of type `SignatureAlgorithm`. Compare against `x509.SHA384WithRSA`.
const SHA384WithRSA SignatureAlgorithm

// Value `6` of type `SignatureAlgorithm`. Compare against `x509.SHA512WithRSA`.
const SHA512WithRSA SignatureAlgorithm

// Unsupported.
const DSAWithSHA1 SignatureAlgorithm

// Unsupported.
const DSAWithSHA256 SignatureAlgorithm

// Only supported for signing, and verification of CRLs, CSRs, and OCSP responses.
const ECDSAWithSHA1 SignatureAlgorithm

// Value `10` of type `SignatureAlgorithm`. Compare against `x509.ECDSAWithSHA256`.
const ECDSAWithSHA256 SignatureAlgorithm

// Value `11` of type `SignatureAlgorithm`. Compare against `x509.ECDSAWithSHA384`.
const ECDSAWithSHA384 SignatureAlgorithm

// Value `12` of type `SignatureAlgorithm`. Compare against `x509.ECDSAWithSHA512`.
const ECDSAWithSHA512 SignatureAlgorithm

// Value `13` of type `SignatureAlgorithm`. Compare against `x509.SHA256WithRSAPSS`.
const SHA256WithRSAPSS SignatureAlgorithm

// Value `14` of type `SignatureAlgorithm`. Compare against `x509.SHA384WithRSAPSS`.
const SHA384WithRSAPSS SignatureAlgorithm

// Value `15` of type `SignatureAlgorithm`. Compare against `x509.SHA512WithRSAPSS`.
const SHA512WithRSAPSS SignatureAlgorithm

// Value `16` of type `SignatureAlgorithm`. Compare against `x509.PureEd25519`.
const PureEd25519 SignatureAlgorithm

// Value `17` of type `SignatureAlgorithm`. Compare against `x509.MLDSA44`.
const MLDSA44 SignatureAlgorithm

// Value `18` of type `SignatureAlgorithm`. Compare against `x509.MLDSA65`.
const MLDSA65 SignatureAlgorithm

// Value `19` of type `SignatureAlgorithm`. Compare against `x509.MLDSA87`.
const MLDSA87 SignatureAlgorithm

// Public key algorithm representation used by `crypto/x509`. Inspect `String` on the resulting value.
type PublicKeyAlgorithm struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v PublicKeyAlgorithm) String() string

// Value `0` of type `PublicKeyAlgorithm`. Compare against `x509.UnknownPublicKeyAlgorithm`.
const UnknownPublicKeyAlgorithm PublicKeyAlgorithm

// Value `1` of type `PublicKeyAlgorithm`. Compare against `x509.RSA`.
const RSA PublicKeyAlgorithm

// Only supported for parsing.
const DSA PublicKeyAlgorithm

// Value `3` of type `PublicKeyAlgorithm`. Compare against `x509.ECDSA`.
const ECDSA PublicKeyAlgorithm

// Value `4` of type `PublicKeyAlgorithm`. Compare against `x509.Ed25519`.
const Ed25519 PublicKeyAlgorithm

// Value `5` of type `PublicKeyAlgorithm`. Compare against `x509.MLDSA`.
const MLDSA PublicKeyAlgorithm

// KeyUsage represents the set of actions that are valid for a given key. It's a bitmap of the KeyUsage* constants.
type KeyUsage struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v KeyUsage) String() string

// digitalSignature
const KeyUsageDigitalSignature KeyUsage

// contentCommitment
const KeyUsageContentCommitment KeyUsage

// keyEncipherment
const KeyUsageKeyEncipherment KeyUsage

// dataEncipherment
const KeyUsageDataEncipherment KeyUsage

// keyAgreement
const KeyUsageKeyAgreement KeyUsage

// keyCertSign
const KeyUsageCertSign KeyUsage

// cRLSign
const KeyUsageCRLSign KeyUsage

// encipherOnly
const KeyUsageEncipherOnly KeyUsage

// decipherOnly
const KeyUsageDecipherOnly KeyUsage

// ExtKeyUsage represents an extended set of actions that are valid for a given key. Each of the ExtKeyUsage* constants define a unique action.
type ExtKeyUsage struct{}

  // OID returns the ASN.1 object identifier of the EKU.
  func (v ExtKeyUsage) OID() OID

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ExtKeyUsage) String() string

// anyExtendedKeyUsage
const ExtKeyUsageAny ExtKeyUsage

// serverAuth
const ExtKeyUsageServerAuth ExtKeyUsage

// clientAuth
const ExtKeyUsageClientAuth ExtKeyUsage

// codeSigning
const ExtKeyUsageCodeSigning ExtKeyUsage

// emailProtection
const ExtKeyUsageEmailProtection ExtKeyUsage

// ipsecEndSystem
const ExtKeyUsageIPSECEndSystem ExtKeyUsage

// ipsecTunnel
const ExtKeyUsageIPSECTunnel ExtKeyUsage

// ipsecUser
const ExtKeyUsageIPSECUser ExtKeyUsage

// timeStamping
const ExtKeyUsageTimeStamping ExtKeyUsage

// OCSPSigning
const ExtKeyUsageOCSPSigning ExtKeyUsage

// msSGC
const ExtKeyUsageMicrosoftServerGatedCrypto ExtKeyUsage

// nsSGC
const ExtKeyUsageNetscapeServerGatedCrypto ExtKeyUsage

// msCodeCom
const ExtKeyUsageMicrosoftCommercialCodeSigning ExtKeyUsage

// msKernelCode
const ExtKeyUsageMicrosoftKernelCodeSigning ExtKeyUsage

// PolicyMapping represents a policy mapping entry in the policyMappings extension.
type PolicyMapping struct{}

  // IssuerDomainPolicy contains a policy OID the issuing certificate considers equivalent to SubjectDomainPolicy in the subject certificate.
  IssuerDomainPolicy OID

  // SubjectDomainPolicy contains a OID the issuing certificate considers equivalent to IssuerDomainPolicy in the subject certificate.
  SubjectDomainPolicy OID

// ErrUnsupportedAlgorithm results from attempting to perform an operation that involves algorithms that are not currently implemented.
var ErrUnsupportedAlgorithm

// An InsecureAlgorithmError indicates that the [SignatureAlgorithm] used to generate the signature is not secure, and the signature has been rejected.
type InsecureAlgorithmError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v InsecureAlgorithmError) Error() string

// ConstraintViolationError results when a requested usage is not permitted by a certificate. For example: checking a signature when the public key isn't a certificate signing key.
type ConstraintViolationError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v ConstraintViolationError) Error() string

// Unhandled critical extension representation used by `crypto/x509`. Inspect `Error` on the resulting value.
type UnhandledCriticalExtension struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnhandledCriticalExtension) Error() string

// CreateCertificate creates a new X.509 v3 certificate based on a template. The following members of template are currently used:
func CreateCertificate(rand io.Reader, template, parent *Certificate, pub, priv any) ([]byte, error)

// ParseCRL parses a CRL from the given bytes. It's often the case that PEM encoded CRLs will appear where they should be DER encoded, so this function will transparently handle PEM encoding as long as there isn't any leading garbage.
func ParseCRL(crlBytes []byte) (*pkix.CertificateList, error)

// ParseDERCRL parses a DER encoded CRL from the given bytes.
func ParseDERCRL(derBytes []byte) (*pkix.CertificateList, error)

// CertificateRequest represents a PKCS #10, certificate signature request.
type CertificateRequest struct{}

  // Complete ASN.1 DER content (CSR, signature algorithm and signature).
  Raw []byte

  // Certificate request info part of raw ASN.1 DER content.
  RawTBSCertificateRequest []byte

  // DER encoded SubjectPublicKeyInfo.
  RawSubjectPublicKeyInfo []byte

  // DER encoded Subject.
  RawSubject []byte

  // DER encoded AlgorithmIdentifier.
  RawSignatureAlgorithm []byte

  // Version recorded by `CertificateRequest`. Access this field on the x509 package’s `CertificateRequest` value.
  Version int

  // Encoded signature covering the signed part of the certificate or request.
  Signature []byte

  // Algorithm identifier used to interpret the signature bytes.
  SignatureAlgorithm SignatureAlgorithm

  // Algorithm used to interpret the subject’s public key.
  PublicKeyAlgorithm PublicKeyAlgorithm

  // Public key recorded by `CertificateRequest`. Access this field on the x509 package’s `CertificateRequest` value.
  PublicKey any

  // Subject recorded by `CertificateRequest`. Access this field on the x509 package’s `CertificateRequest` value.
  Subject pkix.Name

  // Attributes contains the CSR attributes that can parse as pkix.AttributeTypeAndValueSET.
  Attributes []pkix.AttributeTypeAndValueSET

  // Extensions contains all requested extensions, in raw form. When parsing CSRs, this can be used to extract extensions that are not parsed by this package.
  Extensions []pkix.Extension

  // ExtraExtensions contains extensions to be copied, raw, into any CSR marshaled by CreateCertificateRequest. Values override any extensions that would otherwise be produced based on the other fields but are overridden by any extensions specified in Attributes.
  ExtraExtensions []pkix.Extension

  // Subject Alternate Name values.
  DNSNames []string

  // Email addresses recorded by `CertificateRequest`. The slice preserves the order of the entries.
  EmailAddresses []string

  // IP addresses recorded by `CertificateRequest`. The slice preserves the order of the entries.
  IPAddresses []net.IP

  // Ur is recorded by `CertificateRequest`. The slice preserves the order of the entries.
  URIs []*url.URL

  // CheckSignature reports whether the signature on c is valid.
  func (v CertificateRequest) CheckSignature() error

// CreateCertificateRequest creates a new certificate request based on a template. The following members of template are used:
func CreateCertificateRequest(rand io.Reader, template *CertificateRequest, priv any) (csr []byte, err error)

// ParseCertificateRequest parses a single certificate request from the given ASN.1 DER data.
func ParseCertificateRequest(asn1Data []byte) (*CertificateRequest, error)

// RevocationListEntry represents an entry in the revokedCertificates sequence of a CRL.
type RevocationListEntry struct{}

  // Raw contains the raw bytes of the revokedCertificates entry. It is set when parsing a CRL; it is ignored when generating a CRL.
  Raw []byte

  // SerialNumber represents the serial number of a revoked certificate. It is both used when creating a CRL and populated when parsing a CRL. It must not be nil.
  SerialNumber *big.Int

  // RevocationTime represents the time at which the certificate was revoked. It is both used when creating a CRL and populated when parsing a CRL. It must not be the zero time.
  RevocationTime time.Time

  // ReasonCode represents the reason for revocation, using the integer enum values specified in RFC 5280 Section 5.3.1. When creating a CRL, the zero value will result in the reasonCode extension being omitted. When parsing a CRL, the zero value may represent either the reasonCode extension being absent (which implies the default revocation reason of 0/Unspecified), or it may represent the reasonCode extension being present and explicitly containing a value of 0/Unspecified (which should not happen according to the DER encoding rules, but can and does happen anyway).
  ReasonCode int

  // Extensions contains raw X.509 extensions. When parsing CRL entries, this can be used to extract non-critical extensions that are not parsed by this package. When marshaling CRL entries, the Extensions field is ignored, see ExtraExtensions.
  Extensions []pkix.Extension

  // ExtraExtensions contains extensions to be copied, raw, into any marshaled CRL entries. Values override any extensions that would otherwise be produced based on the other fields. The ExtraExtensions field is not populated when parsing CRL entries, see Extensions.
  ExtraExtensions []pkix.Extension

// RevocationList represents a [Certificate] Revocation List (CRL) as specified by RFC 5280.
type RevocationList struct{}

  // Raw contains the complete ASN.1 DER content of the CRL (tbsCertList, signatureAlgorithm, and signatureValue.)
  Raw []byte

  // RawTBSRevocationList contains just the tbsCertList portion of the ASN.1 DER.
  RawTBSRevocationList []byte

  // RawIssuer contains the DER encoded Issuer.
  RawIssuer []byte

  // RawSignatureAlgorithm contains the DER encoded signature algorithm as a PKIX AlgorithmIdentifier.
  RawSignatureAlgorithm []byte

  // Issuer contains the DN of the issuing certificate.
  Issuer pkix.Name

  // AuthorityKeyId is used to identify the public key associated with the issuing certificate. It is populated from the authorityKeyIdentifier extension when parsing a CRL. It is ignored when creating a CRL; the extension is populated from the issuing certificate itself.
  AuthorityKeyId []byte

  // Encoded signature covering the signed part of the certificate or request.
  Signature []byte

  // SignatureAlgorithm is used to determine the signature algorithm to be used when signing the CRL. If 0 the default algorithm for the signing key will be used.
  SignatureAlgorithm SignatureAlgorithm

  // RevokedCertificateEntries represents the revokedCertificates sequence in the CRL. It is used when creating a CRL and also populated when parsing a CRL. When creating a CRL, it may be empty or nil, in which case the revokedCertificates ASN.1 sequence will be omitted from the CRL entirely.
  RevokedCertificateEntries []RevocationListEntry

  // RevokedCertificates is used to populate the revokedCertificates sequence in the CRL if RevokedCertificateEntries is empty. It may be empty or nil, in which case an empty CRL will be created.
  RevokedCertificates []pkix.RevokedCertificate

  // Number is used to populate the X.509 v2 cRLNumber extension in the CRL, which should be a monotonically increasing sequence number for a given CRL scope and CRL issuer. It is also populated from the cRLNumber extension when parsing a CRL.
  Number *big.Int

  // ThisUpdate is used to populate the thisUpdate field in the CRL, which indicates the issuance date of the CRL.
  ThisUpdate time.Time

  // NextUpdate is used to populate the nextUpdate field in the CRL, which indicates the date by which the next CRL will be issued. NextUpdate must be greater than ThisUpdate.
  NextUpdate time.Time

  // Extensions contains raw X.509 extensions. When creating a CRL, the Extensions field is ignored, see ExtraExtensions.
  Extensions []pkix.Extension

  // ExtraExtensions contains any additional extensions to add directly to the CRL.
  ExtraExtensions []pkix.Extension

  // CheckSignatureFrom verifies that the signature on rl is a valid signature from issuer.
  func (v RevocationList) CheckSignatureFrom(parent *Certificate) error

// CreateRevocationList creates a new X.509 v2 [Certificate] Revocation List, according to RFC 5280, based on template.
func CreateRevocationList(rand io.Reader, template *RevocationList, issuer *Certificate, priv crypto.Signer) ([]byte, error)
