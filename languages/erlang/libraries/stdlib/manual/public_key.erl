-doc """
Erlang/OTP public_key module. Call its exports as `public_key:Function(Args)`.
""".
-module(public_key).

  -doc """
  Clears any loaded CA certificates, returns true if any was loaded.
  """.
  -spec cacerts_clear() -> boolean().

  -doc """
  Returns the trusted CA certificates if any are loaded, otherwise uses cacerts_load/0 to load them. The function fails if no cacerts could be loaded.
  """.
  -spec cacerts_get() -> [combined_cert()].

  -doc """
  Loads the OS supplied trusted CA certificates.
  """.
  -spec cacerts_load() -> ok | {error, Reason :: term()}.

  -doc """
  Loads the trusted CA certificates from a file.
  """.
  -spec cacerts_load(File :: file:filename_all()) -> ok | {error, Reason :: term()}.

  -doc """
  Computes shared secret.
  Types: `OthersECDHkey :: #'ECPoint'{point :: term()}, MyECDHkey :: #'ECPrivateKey'{version :: term(), privateKey :: term(), parameters :: term(), publicKey :: term(), attributes :: term()}, SharedSecret :: binary()`.
  """.
  -spec compute_key(OthersECDHkey, MyECDHkey) -> SharedSecret.

  -doc """
  Computes shared secret.
  Types: `OthersDHkey :: crypto:dh_public(), MyDHkey :: crypto:dh_private(), DHparms :: #'DHParameter'{prime :: term(), base :: term(), privateValueLength :: term()}, SharedSecret :: binary()`.
  """.
  -spec compute_key(OthersDHkey, MyDHkey, DHparms) -> SharedSecret.

  -doc """
  Equivalent to decrypt_private(CipherText, Key, []).
  Types: `CipherText :: binary(), Key :: rsa_private_key(), PlainText :: binary()`.
  """.
  -spec decrypt_private(CipherText, Key) -> PlainText.

  -doc """
  Public-key decryption using the private key. See also crypto:private_decrypt/4
  Types: `CipherText :: binary(), Key :: rsa_private_key(), Options :: crypto:pk_encrypt_decrypt_opts(), PlainText :: binary()`.
  """.
  -spec decrypt_private(CipherText, Key, Options) -> PlainText.

  -doc """
  Equivalent to decrypt_public(CipherText, Key, []).
  Types: `CipherText :: binary(), Key :: rsa_public_key(), PlainText :: binary()`.
  """.
  -spec decrypt_public(CipherText, Key) -> PlainText.

  -doc """
  Public-key decryption using the public key. See also crypto:public_decrypt/4
  Types: `CipherText :: binary(), Key :: rsa_public_key(), Options :: crypto:pk_encrypt_decrypt_opts(), PlainText :: binary()`.
  """.
  -spec decrypt_public(CipherText, Key, Options) -> PlainText.

  -doc """
  Decodes a public-key ASN.1 DER encoded entity.
  Types: `Asn1Type :: asn1_type(), Der :: der_encoded(), Entity :: term()`.
  """.
  -spec der_decode(Asn1Type, Der) -> Entity.

  -doc """
  Encodes a public-key entity with ASN.1 DER encoding.
  Types: `Asn1Type :: asn1_type(), Entity :: term(), Der :: binary()`.
  """.
  -spec der_encode(Asn1Type, Entity) -> Der.

  -doc """
  Selects a group for Diffie-Hellman key exchange with the key size in the range MinSize...MaxSize and as close to SuggestedSize as possible. If Groups == undefined a default set will be used, otherwise the group is selected from Groups.
  Types: `MinSize :: pos_integer(), SuggestedSize :: pos_integer(), MaxSize :: pos_integer(), Groups :: undefined | [{Size, [Group]}], Size :: pos_integer(), Group :: {G, P}, G :: pos_integer(), P :: pos_integer()`.
  """.
  -spec dh_gex_group(MinSize, SuggestedSize, MaxSize, Groups) -> {ok, {Size, Group}} | {error, term()}.

  -doc """
  Equivalent to encrypt_private(PlainText, Key, []).
  Types: `PlainText :: binary(), Key :: rsa_private_key(), CipherText :: binary()`.
  """.
  -spec encrypt_private(PlainText, Key) -> CipherText.

  -doc """
  Public-key encryption using the private key.
  Types: `PlainText :: binary(), Key :: rsa_private_key(), Options :: crypto:pk_encrypt_decrypt_opts() | custom_key_opts(), CipherText :: binary()`.
  """.
  -spec encrypt_private(PlainText, Key, Options) -> CipherText.

  -doc """
  Equivalent to encrypt_public(PlainText, Key, []).
  Types: `PlainText :: binary(), Key :: rsa_public_key(), CipherText :: binary()`.
  """.
  -spec encrypt_public(PlainText, Key) -> CipherText.

  -doc """
  Public-key encryption using the public key. See also crypto:public_encrypt/4.
  Types: `PlainText :: binary(), Key :: rsa_public_key(), Options :: crypto:pk_encrypt_decrypt_opts(), CipherText :: binary()`.
  """.
  -spec encrypt_public(PlainText, Key, Options) -> CipherText.

  -doc """
  Generates a new key pair. Note that except for Diffie-Hellman the public key is included in the private key structure. See also crypto:generate_key/2
  Types: `DHparams :: #'DHParameter'{prime :: term(), base :: term(), privateValueLength :: term()}, DHkeys :: {PublicDH :: binary(), PrivateDH :: binary()}, ECparams :: {namedCurve, oid() | atom()} | #'ECParameters'{version :: term(), fieldID :: term(), curve :: term(), base :: term(), order :: term(), cofactor :: term()}, ECkey :: #'ECPrivateKey'{version :: term(), privateKey :: term(), parameters :: term(), publicKey :: term(), attributes :: term()}, RSAparams :: {rsa, Size, PubExp}, Size :: pos_integer(), PubExp :: pos_integer(), RSAkey :: #'RSAPrivateKey'{version :: term(), modulus :: term(), publicExponent :: term(), privateExponent :: term(), prime1 :: term(), prime2 :: term(), exponent1 :: term(), exponent2 :: term(), coefficient :: term(), otherPrimeInfos :: term()}, MLDSA :: crypto:mldsa(), MLDSAKeys :: {#'ML-DSAPublicKey'{algorithm :: crypto:mldsa(), key :: binary()}, #'ML-DSAPrivateKey'{algorithm :: crypto:mldsa(), seed :: binary(), expandedkey :: binary()}}, SLHDSA :: crypto:slh_dsa(), SLHDSAKeys :: {#'SLH-DSAPublicKey'{algorithm :: crypto:slh_dsa(), key :: binary()}, #'SLH-DSAPrivateKey'{algorithm :: crypto:slh_dsa(), key :: binary()}}`.
  """.
  -spec generate_key(DHparams | ECparams | RSAparams | MLDSA | SLHDSA) -> DHkeys | ECkey | RSAkey | MLDSAKeys | SLHDSAKeys.

  -doc """
  Decodes PEM binary data and returns entries as ASN.1 DER encoded entities.
  """.
  -spec pem_decode(binary()) -> [pem_entry()].

  -doc """
  Creates a PEM binary.
  """.
  -spec pem_encode([pem_entry()]) -> binary().

  -doc """
  Equivalent to pem_entry_decode(PemEntry, "").
  Types: `PemEntry :: pem_entry()`.
  """.
  -spec pem_entry_decode(PemEntry) -> term().

  -doc """
  Decodes a PEM entry. pem_decode/1 returns a list of PEM entries. Notice that if the PEM entry is of type 'SubjectPublickeyInfo', it is further decoded to an rsa_public_key/0 or dsa_public_key/0.
  Types: `PemEntry :: pem_entry(), Password :: iodata() | fun(() -> iodata())`.
  """.
  -spec pem_entry_decode(PemEntry, Password) -> term().

  -doc """
  Equivalent to pem_entry_encode/3.
  Types: `Asn1Type :: pki_asn1_type(), Entity :: term()`.
  """.
  -spec pem_entry_encode(Asn1Type, Entity) -> pem_entry().

  -doc """
  Creates a PEM entry that can be feed to pem_encode/1.
  Types: `Asn1Type :: pki_asn1_type(), Entity :: term(), InfoPwd :: {CipherInfo, Password}, CipherInfo :: {Cipher :: iodata(), Salt :: binary() | {#'PBEParameter'{salt :: term(), iterationCount :: term()}, digest_type()} | #'PBES2-params'{keyDerivationFunc :: term(), encryptionScheme :: term()}}, Password :: iodata()`.
  """.
  -spec pem_entry_encode(Asn1Type, Entity, InfoPwd) -> pem_entry().

  -doc """
  Returns the issuer of the CRL.
  Types: `CRL :: der_encoded() | #'CertificateList'{toBeSigned :: term(), algorithmIdentifier :: term(), signature :: term()}, Issuer :: issuer_name()`.
  """.
  -spec pkix_crl_issuer(CRL) -> Issuer.

  -doc """
  Verify that Cert is the CRL signer.
  Types: `CRL :: der_encoded() | #'CertificateList'{toBeSigned :: term(), algorithmIdentifier :: term(), signature :: term()}, Cert :: cert()`.
  """.
  -spec pkix_crl_verify(CRL, Cert) -> boolean().

  -doc """
  Performs CRL validation. It is intended to be called from the verify fun of pkix_path_validation/3 .
  Types: `OTPcertificate :: #'OTPCertificate'{tbsCertificate :: term(), signatureAlgorithm :: term(), signature :: term()}, DPandCRLs :: [DPandCRL], DPandCRL :: {DP, {DerCRL, CRL}}, DP :: #'DistributionPoint'{distributionPoint :: term(), reasons :: term(), cRLIssuer :: term()}, DerCRL :: der_encoded(), CRL :: #'CertificateList'{toBeSigned :: term(), algorithmIdentifier :: term(), signature :: term()}, Options :: [{atom(), term()}], CRLstatus :: valid | {bad_cert, BadCertReason}, BadCertReason :: revocation_status_undetermined | {revocation_status_undetermined, Reason :: term()} | {revoked, crl_reason()}`.
  """.
  -spec pkix_crls_validate(OTPcertificate, DPandCRLs, Options) -> CRLstatus.

  -doc """
  Decodes an ASN.1 DER-encoded PKIX certificate.
  Types: `Cert :: der_encoded(), Type :: plain | otp | relaxed`.
  """.
  -spec pkix_decode_cert(Cert, Type) -> #'Certificate'{toBeSigned :: term(), algorithmIdentifier :: term(), signature :: term()} | #'OTPCertificate'{tbsCertificate :: term(), signatureAlgorithm :: term(), signature :: term()}.

  -doc """
  Creates a distribution point for CRLs issued by the same issuer as Cert. Can be used as input to pkix_crls_validate/3
  Types: `Cert :: cert(), DistPoint :: #'DistributionPoint'{distributionPoint :: term(), reasons :: term(), cRLIssuer :: term()}`.
  """.
  -spec pkix_dist_point(Cert) -> DistPoint.

  -doc """
  Extracts distribution points from the certificates extensions.
  Types: `Cert :: cert(), DistPoints :: [#'DistributionPoint'{distributionPoint :: term(), reasons :: term(), cRLIssuer :: term()}]`.
  """.
  -spec pkix_dist_points(Cert) -> DistPoints.

  -doc """
  DER encodes a PKIX x509 certificate or part of such a certificate.
  Types: `Asn1Type :: asn1_type(), Entity :: term(), Type :: otp | plain, Der :: der_encoded()`.
  """.
  -spec pkix_encode(Asn1Type, Entity, Type) -> Der.

  -doc """
  Translates OID to Erlang digest type
  """.
  -spec pkix_hash_type(HashOid :: oid()) -> DigestType :: digest_type().

  -doc """
  Checks if a certificate is a fixed Diffie-Hellman certificate.
  Types: `Cert :: cert()`.
  """.
  -spec pkix_is_fixed_dh_cert(Cert) -> boolean().

  -doc """
  Checks if IssuerCert issued Cert.
  Types: `CertorCRL :: cert() | #'CertificateList'{toBeSigned :: term(), algorithmIdentifier :: term(), signature :: term()}, IssuerCert :: cert()`.
  """.
  -spec pkix_is_issuer(CertorCRL, IssuerCert) -> boolean().

  -doc """
  Checks if a certificate is self-signed.
  Types: `Cert :: cert()`.
  """.
  -spec pkix_is_self_signed(Cert) -> boolean().

  -doc """
  Returns the x509 certificate issuer id, if it can be determined.
  Types: `Cert :: cert(), IssuedBy :: self | other, Reason :: term()`.
  """.
  -spec pkix_issuer_id(Cert, IssuedBy) -> {ok, ID :: cert_id()} | {error, Reason}.

  -doc """
  Checks whether the given distribution point matches the Issuing Distribution Point of the CRL, as described in RFC 5280.
  Types: `CRL :: der_encoded() | #'CertificateList'{toBeSigned :: term(), algorithmIdentifier :: term(), signature :: term()}, DistPoint :: #'DistributionPoint'{distributionPoint :: term(), reasons :: term(), cRLIssuer :: term()}`.
  """.
  -spec pkix_match_dist_point(CRL, DistPoint) -> boolean().

  -doc """
  Normalizes an issuer name so that it can be easily compared to another issuer name.
  Types: `Issuer :: issuer_name() | der_encoded(), Normalized :: issuer_name()`.
  """.
  -spec pkix_normalize_name(Issuer) -> Normalized.

  -doc """
  Perform OCSP response validation according to RFC 6960. Returns {'ok', Details} when OCSP response is successfully validated and {error, {bad_cert, Reason}} otherwise.
  Types: `Cert :: cert(), IssuerCert :: cert(), OcspRespDer :: der_encoded(), NonceExt :: undefined | binary(), Options :: [{is_trusted_responder_fun, fun((combined_cert()) -> boolean)}], Details :: list(), Reason :: bad_cert_reason()`.
  """.
  -spec pkix_ocsp_validate(Cert, IssuerCert, OcspRespDer, NonceExt, Options) -> {ok, Details} | {error, {bad_cert, Reason}}.

  -doc """
  Performs a basic path validation according to RFC 5280.
  Types: `Cert :: cert() | combined_cert() | atom(), CertChain :: [cert() | combined_cert()], Options :: [{max_path_length, integer()} | {verify_fun, {fun(), term()}}], PublicKeyInfo :: public_key_info(), ConstrainedPolicyNodes :: [policy_node()]`.
  """.
  -spec pkix_path_validation(Cert, CertChain, Options) -> {ok, {PublicKeyInfo, ConstrainedPolicyNodes}} | {error, {bad_cert, Reason :: bad_cert_reason()}}.

  -doc """
  Signs an 'OTPTBSCertificate'. Returns the corresponding DER-encoded certificate.
  Types: `Cert :: #'OTPTBSCertificate'{version :: term(), serialNumber :: term(), signature :: term(), issuer :: term(), validity :: term(), subject :: term(), subjectPublicKeyInfo :: term(), issuerUniqueID :: term(), subjectUniqueID :: term(), extensions :: term()}, Key :: private_key(), Der :: der_encoded()`.
  """.
  -spec pkix_sign(Cert, Key) -> Der.

  -doc """
  Translates signature algorithm OID to Erlang digest and signature types.
  Types: `AlgorithmId :: oid(), DigestType :: digest_type(), SignatureType :: rsa | dsa | ecdsa | eddsa | crypto:mldsa() | crypto:slh_dsa()`.
  """.
  -spec pkix_sign_types(AlgorithmId) -> {DigestType, SignatureType}.

  -doc """
  Returns the X509 certificate subject id.
  Types: `Cert :: cert(), ID :: cert_id()`.
  """.
  -spec pkix_subject_id(Cert) -> ID.

  -doc """
  Creates certificate configuration(s) consisting of certificate and its private key plus CA certificate bundle, for a client and a server, intended to facilitate automated testing of applications using X509-certificates, often through SSL/TLS. The test data can be used when you have control over both the client and the server in a test scenario.
  Types: `ChainConf :: #{server_chain := chain_opts(), client_chain := chain_opts()} | chain_opts(), TestConf :: #{server_config := [conf_opt()], client_config := [conf_opt()]} | [conf_opt()]`.
  """.
  -spec pkix_test_data(ChainConf) -> TestConf.

  -doc """
  Generates a root certificate that can be used in multiple calls to pkix_test_data/1 when you want the same root certificate for several generated certificates.
  Types: `Name :: string(), Options :: [cert_opt()], RootCertAndKey :: #{cert := der_encoded(), key := private_key()}`.
  """.
  -spec pkix_test_root_cert(Name, Options) -> RootCertAndKey.

  -doc """
  Verifies PKIX x.509 certificate signature.
  Types: `Cert :: der_encoded(), Key :: public_key()`.
  """.
  -spec pkix_verify(Cert, Key) -> boolean().

  -doc """
  Equivalent to pkix_verify_hostname(Cert, ReferenceIDs, []).
  Types: `Cert :: cert(), ReferenceIDs :: [{uri_id | dns_id | ip | srv_id | atom() | oid(), string()} | {ip, inet:ip_address() | string()}]`.
  """.
  -spec pkix_verify_hostname(Cert, ReferenceIDs) -> boolean().

  -doc """
  This function checks that the Presented Identifier (e.g hostname) in a peer certificate is in agreement with at least one of the Reference Identifier that the client expects to be connected to.
  Types: `Cert :: cert(), ReferenceIDs :: [{uri_id | dns_id | ip | srv_id | atom() | oid(), string()} | {ip, inet:ip_address() | string()}], Options :: [{match_fun | fail_callback | fqdn_fun, fun()}]`.
  """.
  -spec pkix_verify_hostname(Cert, ReferenceIDs, Options) -> boolean().

  -doc """
  The return value of calling this function is intended to be used in the match_fun option in pkix_verify_hostname/3.
  Types: `Protocol :: https, Result :: fun()`.
  """.
  -spec pkix_verify_hostname_match_fun(Protocol) -> Result.

  -doc """
  Generates a short hash of an issuer name. The hash is returned as a string containing eight hexadecimal digits.
  Types: `Name :: issuer_name()`.
  """.
  -spec short_name_hash(Name) -> string().

  -doc """
  Equivalent to sign(Msg, DigestType, Key, []).
  Types: `Msg :: binary() | {digest, binary()}, DigestType :: digest_type(), Key :: private_key(), Signature :: binary()`.
  """.
  -spec sign(Msg, DigestType, Key) -> Signature.

  -doc """
  Creates a digital signature.
  Types: `Msg :: binary() | {digest, binary()}, DigestType :: digest_type(), Key :: private_key(), Options :: crypto:pk_sign_verify_opts() | custom_key_opts(), Signature :: binary()`.
  """.
  -spec sign(Msg, DigestType, Key, Options) -> Signature.

  -doc """
  Equivalent to verify(Msg, DigestType, Signature, Key, []).
  Types: `Msg :: binary() | {digest, binary()}, DigestType :: digest_type(), Signature :: binary(), Key :: public_key()`.
  """.
  -spec verify(Msg, DigestType, Signature, Key) -> boolean().

  -doc """
  Verifies a digital signature.
  Types: `Msg :: binary() | {digest, binary()}, DigestType :: digest_type(), Signature :: binary(), Key :: public_key(), Options :: crypto:pk_sign_verify_opts()`.
  """.
  -spec verify(Msg, DigestType, Signature, Key, Options) -> boolean().
