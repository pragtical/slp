import "core:crypto/x509"


// X.509 v3 certificate parsing, signature verification, and chain (path) validation.
package x509
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid. The allocator determines the lifetime of the returned storage.
  destroy :: proc(cert: ^Certificate, allocator := context.allocator)

  // dn_get returns the value of the first attribute of `type` (e.g. .Common_Name), and whether one was present.
  dn_get :: proc(attrs: []DN_Attribute, type: DN_Attribute_Type) -> (value: string, ok: bool)

  // dn_string renders `attrs` as an RFC 4514 string ("CN=leaf,O=Acme,C=US"): RDNs in reverse order, short names for the recognized attributes and the dotted OID for `Other`, with RFC 4514 section 2.4 special characters escaped. The returned string is the caller's to free.
  dn_string :: proc(attrs: []DN_Attribute, allocator := context.allocator) -> string

  // marshal_certificate wraps a (separately signed) TBSCertificate into a complete X.509 Certificate. `signature_algorithm` must match the one inside the TBS (RFC 5280 section 4.1.1.2). The slice is the caller's to free.
  marshal_certificate :: proc(tbs_der: []byte, signature_algorithm: Signature_Algorithm, signature: []byte, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_csr wraps a (separately signed) CertificationRequestInfo into a complete PKCS#10 CertificationRequest. `signature` is the raw signature value over `cri_der`, a DER ECDSA-Sig-Value for ECDSA, the 64-byte value for Ed25519, and `signature_algorithm` selects the matching AlgorithmIdentifier. The slice is the caller's to free.
  marshal_csr :: proc(cri_der: []byte, signature_algorithm: Signature_Algorithm, signature: []byte, allocator := context.allocator) -> (csr_der: []byte, err: Error)

  // marshal_csr_info encodes the CertificationRequestInfo, the to-be-signed portion of a PKCS#10 CSR (RFC 2986): version v1, the subject DN, the subject public key, and the attributes set. Sign the returned bytes and pass them with the signature to marshal_csr. The slice is the caller's to free; `subject`, `key`, and `extensions` need not outlive the call.
  marshal_csr_info :: proc(subject: []DN_Attribute, key: Public_Key, extensions: [][]byte = nil, allocator := context.allocator) -> (cri_der: []byte, err: Error)

  // marshal_dn encodes `attrs` as a DER Name (RDNSequence): one single-valued RelativeDistinguishedName per attribute, in the given order. The returned slice is the caller's to free; the attribute value bytes are copied into it, so `attrs` need not outlive the call.
  marshal_dn :: proc(attrs: []DN_Attribute, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_ext_basic_constraints encodes id-ce-basicConstraints: BasicConstraints ::= SEQUENCE { cA BOOLEAN DEFAULT FALSE, pathLenConstraint INTEGER OPTIONAL } cA is emitted only when `is_ca`; pathLenConstraint only when is_ca and `max_path_len` >= 0 (a negative value means "absent").
  marshal_ext_basic_constraints :: proc(is_ca: bool, max_path_len: int, critical: bool, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_ext_ext_key_usage encodes id-ce-extKeyUsage: ExtKeyUsageSyntax ::= SEQUENCE SIZE (1..MAX) OF KeyPurposeId in EKU_Bit order.
  marshal_ext_ext_key_usage :: proc(eku: Ext_Key_Usage, critical: bool, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_ext_key_usage encodes id-ce-keyUsage as a KeyUsage BIT STRING, minimally (trailing zero bits dropped, per DER named bit strings).
  marshal_ext_key_usage :: proc(usage: Key_Usage, critical: bool, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_ext_san encodes id-ce-subjectAltName: GeneralNames ::= SEQUENCE OF GeneralName emitting dNSName [2] IA5String entries (in order) followed by iPAddress [7] OCTET STRING entries. IP values are the raw 4- or 16-octet address.
  marshal_ext_san :: proc(dns_names: []string, ip_addresses: [][]byte, critical: bool, allocator := context.allocator) -> (der: []byte, err: Error)

  // Serializes `key` as a DER PKCS#8 PrivateKeyInfo. The crypto has already happened; this only nests the raw bytes. An unknown algorithm yields .Unsupported_Algorithm. The returned slice is the caller's to free.
  marshal_pkcs8 :: proc(key: Private_Key, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_spki encodes `key` as a DER SubjectPublicKeyInfo, the inverse of the SPKI decoding in parse(); the returned slice is the caller's to free. Unknown / unsupported key algorithms yield .Unsupported_Algorithm.
  marshal_spki :: proc(key: Public_Key, allocator := context.allocator) -> (der: []byte, err: Error)

  // marshal_tbs_certificate encodes a v3 TBSCertificate (RFC 5280 section 4.1), the to-be-signed portion of a certificate. Sign the returned bytes and pass them with the signature to marshal_certificate. The slice is the caller's to free; the inputs need not outlive the call.
  marshal_tbs_certificate :: proc(tbs: TBS_Certificate, allocator := context.allocator) -> (der: []byte, err: Error)

  // parse decodes one DER certificate. The returned Certificate holds views into `der`, which must outlive it; the allocated tables are released with destroy(). Trailing bytes after the certificate are an error.
  parse :: proc(der: []byte, allocator := context.allocator) -> (cert: Certificate, err: Error)

  // parse_dn decodes a DER Name (an RDNSequence, e.g. cert.raw_subject or cert.raw_issuer) into its attributes, the inverse of marshal_dn. Attributes outside the recognized set (see DN_Attribute_Type) come back as `Other` with their type OID in `oid`. The returned slice is the caller's to free; every `value` (and `oid`) is a VIEW into `der`, which must outlive the result.
  parse_dn :: proc(der: []byte, allocator := context.allocator) -> (attrs: []DN_Attribute, err: Error)

  // private_key_clear securely wipes the secret material `key` references. The byte buffers are the caller's: this clears their secret contents in place (the public modulus / exponent / point are left untouched; only the slice headers are dropped). The DER that marshal_pkcs8 returns also holds the key, so wipe and free it separately.
  private_key_clear :: proc(key: ^Private_Key)

  // serial_string formats the certificate serial as upper-case colon-separated hex ("07:44:76:…"). The serial is an opaque identifier (up to 20 octets) Allocated String
  serial_string :: proc(cert: ^Certificate, allocator := context.allocator) -> string

  // valid_at returns true if and only if (⟺) `now` falls within the certificate's validity window (inclusive on both ends, per RFC 5280 section 4.1.2.5). Obtain `now` from e.g. time.now().
  valid_at :: proc(cert: ^Certificate, now: time.Time) -> bool

  // verify_hostname checks `host` against the certificate's subject alternative names per RFC 6125:
  verify_hostname :: proc(cert: ^Certificate, host: string) -> Error

  // ============================================================ Signature verification and chain (path) validation.
  verify_signature :: proc(cert: ^Certificate, issuer: ^Certificate) -> Error
