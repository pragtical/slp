<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Select the MD4 digest for signature operations. Availability depends on the linked
 * OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_MD4 = UNKNOWN;

/**
 * Select the MD5 digest for signature operations. Availability depends on the linked
 * OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_MD5 = UNKNOWN;

/**
 * Select the RMD160 digest for signature operations. Availability depends on the
 * linked OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_RMD160 = UNKNOWN;

/**
 * Used as default algorithm by `openssl_sign` and `openssl_verify`.
 * @var int
 */
const OPENSSL_ALGO_SHA1 = UNKNOWN;

/**
 * Select the SHA224 digest for signature operations. Availability depends on the
 * linked OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_SHA224 = UNKNOWN;

/**
 * Select the SHA256 digest for signature operations. Availability depends on the
 * linked OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_SHA256 = UNKNOWN;

/**
 * Select the SHA384 digest for signature operations. Availability depends on the
 * linked OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_SHA384 = UNKNOWN;

/**
 * Select the SHA512 digest for signature operations. Availability depends on the
 * linked OpenSSL version and providers.
 * @var int
 */
const OPENSSL_ALGO_SHA512 = UNKNOWN;

/**
 * Identifier for the 3DES cipher in the OpenSSL envelope API. Provider support
 * varies.
 * @var int
 */
const OPENSSL_CIPHER_3DES = UNKNOWN;

/**
 * Identifier for the AES-128-CBC cipher in the OpenSSL envelope API. Provider
 * support varies.
 * @var int
 */
const OPENSSL_CIPHER_AES_128_CBC = UNKNOWN;

/**
 * Identifier for the AES-192-CBC cipher in the OpenSSL envelope API. Provider
 * support varies.
 * @var int
 */
const OPENSSL_CIPHER_AES_192_CBC = UNKNOWN;

/**
 * Identifier for the AES-256-CBC cipher in the OpenSSL envelope API. Provider
 * support varies.
 * @var int
 */
const OPENSSL_CIPHER_AES_256_CBC = UNKNOWN;

/**
 * Identifier for the DES cipher in the OpenSSL envelope API. Provider support
 * varies.
 * @var int
 */
const OPENSSL_CIPHER_DES = UNKNOWN;

/**
 * Identifier for the RC2-128 cipher in the OpenSSL envelope API. Provider support
 * varies.
 * @var int
 */
const OPENSSL_CIPHER_RC2_128 = UNKNOWN;

/**
 * Identifier for the RC2-40 cipher in the OpenSSL envelope API. Provider support
 * varies.
 * @var int
 */
const OPENSSL_CIPHER_RC2_40 = UNKNOWN;

/**
 * Identifier for the RC2-64 cipher in the OpenSSL envelope API. Provider support
 * varies.
 * @var int
 */
const OPENSSL_CIPHER_RC2_64 = UNKNOWN;

/**
 * CMS flag. Keep input bytes unchanged instead of converting line endings.
 * @var int
 */
const OPENSSL_CMS_BINARY = UNKNOWN;

/**
 * CMS flag. Store the signature separately from the signed content.
 * @var int
 */
const OPENSSL_CMS_DETACHED = UNKNOWN;

/**
 * CMS flag. Omit signed attributes from the signature.
 * @var int
 */
const OPENSSL_CMS_NOATTR = UNKNOWN;

/**
 * CMS flag. Omit the signer certificates from the output.
 * @var int
 */
const OPENSSL_CMS_NOCERTS = UNKNOWN;

/**
 * CMS flag. Look for signers outside the message.
 * @var int
 */
const OPENSSL_CMS_NOINTERN = UNKNOWN;

/**
 * CMS flag. Skip signature checking. The result cannot establish authenticity.
 * @var int
 */
const OPENSSL_CMS_NOSIGS = UNKNOWN;

/**
 * CMS flag. Skip signer certificate verification. This does not establish trust.
 * @var int
 */
const OPENSSL_CMS_NOVERIFY = UNKNOWN;

/**
 * CMS flag. Use the older S/MIME media type.
 * @var int
 */
const OPENSSL_CMS_OLDMIMETYPE = UNKNOWN;

/**
 * CMS flag. Handle the content as plain MIME text.
 * @var int
 */
const OPENSSL_CMS_TEXT = UNKNOWN;

/**
 * List of default ciphers.
 * @var string
 */
const OPENSSL_DEFAULT_STREAM_CIPHERS = UNKNOWN;

/**
 * Prevents `openssl_encrypt` from padding keys that are shorter than the default key
 * length.
 * @var int
 */
const OPENSSL_DONT_ZERO_PAD_KEY = UNKNOWN;

/**
 * Indicates that encoding is DER.
 * @var int
 */
const OPENSSL_ENCODING_DER = UNKNOWN;

/**
 * Indicates that encoding is PEM.
 * @var int
 */
const OPENSSL_ENCODING_PEM = UNKNOWN;

/**
 * Indicates that encoding is S/MIME.
 * @var int
 */
const OPENSSL_ENCODING_SMIME = UNKNOWN;

/**
 * DH (Diffie-Hellman) key type.
 * @var int
 */
const OPENSSL_KEYTYPE_DH = UNKNOWN;

/**
 * DSA key type.
 * @var int
 */
const OPENSSL_KEYTYPE_DSA = UNKNOWN;

/**
 * Elliptic curve key type.
 * @var int
 */
const OPENSSL_KEYTYPE_EC = UNKNOWN;

/**
 * Ed25519 curve key type. 8.4.0. This constant is only available when PHP is compiled
 * with OpenSSL 3.0+.
 * @var int
 */
const OPENSSL_KEYTYPE_ED25519 = UNKNOWN;

/**
 * Ed448 curve key type. 8.4.0. This constant is only available when PHP is compiled
 * with OpenSSL 3.0+.
 * @var int
 */
const OPENSSL_KEYTYPE_ED448 = UNKNOWN;

/**
 * RSA key type.
 * @var int
 */
const OPENSSL_KEYTYPE_RSA = UNKNOWN;

/**
 * X25519 curve key type. 8.4.0. This constant is only available when PHP is compiled
 * with OpenSSL 3.0+.
 * @var int
 */
const OPENSSL_KEYTYPE_X25519 = UNKNOWN;

/**
 * X448 curve key type. 8.4.0. This constant is only available when PHP is compiled
 * with OpenSSL 3.0+.
 * @var int
 */
const OPENSSL_KEYTYPE_X448 = UNKNOWN;

/**
 * Select no padding for an RSA operation. Both endpoints must agree on the format.
 * @var int
 */
const OPENSSL_NO_PADDING = UNKNOWN;

/**
 * Select pkcs1 oaep padding for an RSA operation. Both endpoints must agree on the
 * format.
 * @var int
 */
const OPENSSL_PKCS1_OAEP_PADDING = UNKNOWN;

/**
 * Select pkcs1 padding for an RSA operation. Both endpoints must agree on the
 * format.
 * @var int
 */
const OPENSSL_PKCS1_PADDING = UNKNOWN;

/**
 * RSA-PSS padding. Available as of PHP 8.5.0.
 * @var int
 */
const OPENSSL_PKCS1_PSS_PADDING = UNKNOWN;

/**
 * Used with `openssl_encrypt` and `openssl_decrypt` to indicate that data should be in
 * raw binary format rather than base64-encoded. See the respective function
 * descriptions for details.
 * @var int
 */
const OPENSSL_RAW_DATA = UNKNOWN;

/**
 * Whether SNI support is available or not.
 * @var int
 */
const OPENSSL_TLSEXT_SERVER_NAME = UNKNOWN;

/**
 * OpenSSL version at build time in numeric form for comparisons.
 * @var int
 */
const OPENSSL_VERSION_NUMBER = UNKNOWN;

/**
 * OpenSSL version at build time in human-readable form for diagnostics.
 * @var string
 */
const OPENSSL_VERSION_TEXT = UNKNOWN;

/**
 * By default encryption operations are padded using standard block padding and the
 * padding is checked and removed when decrypting.
 * @var int
 */
const OPENSSL_ZERO_PADDING = UNKNOWN;

/**
 * A fully opaque class which replaces `OpenSSL key` resources as of PHP 8.0.0.
 * @link https://www.php.net/manual/en/class.opensslasymmetrickey.php
 */
class OpenSSLAsymmetricKey {}

/**
 * A fully opaque class which replaces `OpenSSL X.509` resources as of PHP 8.0.0.
 * @link https://www.php.net/manual/en/class.opensslcertificate.php
 */
class OpenSSLCertificate {}

/**
 * A fully opaque class which replaces `OpenSSL X.509 CSR` resources as of PHP 8.0.0.
 * @link https://www.php.net/manual/en/class.opensslcertificatesigningrequest.php
 */
class OpenSSLCertificateSigningRequest {}

/**
 * PKCS #7 flag. Keep input bytes unchanged instead of converting line endings.
 * @var int
 */
const PKCS7_BINARY = UNKNOWN;

/**
 * PKCS #7 flag. Use CRLF line endings in the output.
 * @var int
 */
const PKCS7_CRLFEOL = UNKNOWN;

/**
 * PKCS #7 flag. Store the signature separately from the signed content.
 * @var int
 */
const PKCS7_DETACHED = UNKNOWN;

/**
 * PKCS #7 flag. Omit signed attributes from the signature.
 * @var int
 */
const PKCS7_NOATTR = UNKNOWN;

/**
 * PKCS #7 flag. Omit the signer certificates from the output.
 * @var int
 */
const PKCS7_NOCERTS = UNKNOWN;

/**
 * PKCS #7 flag. Exclude embedded certificates from chain construction.
 * @var int
 */
const PKCS7_NOCHAIN = UNKNOWN;

/**
 * PKCS #7 flag. Ignore embedded revocation lists.
 * @var int
 */
const PKCS7_NOCRL = UNKNOWN;

/**
 * PKCS #7 flag. Look for signers outside the message.
 * @var int
 */
const PKCS7_NOINTERN = UNKNOWN;

/**
 * PKCS #7 flag. Use the current S/MIME media type.
 * @var int
 */
const PKCS7_NOOLDMIMETYPE = UNKNOWN;

/**
 * PKCS #7 flag. Skip signature checking. The result cannot establish authenticity.
 * @var int
 */
const PKCS7_NOSIGS = UNKNOWN;

/**
 * PKCS #7 flag. Omit the S/MIME capabilities attribute.
 * @var int
 */
const PKCS7_NOSMIMECAP = UNKNOWN;

/**
 * PKCS #7 flag. Skip signer certificate verification. This does not establish trust.
 * @var int
 */
const PKCS7_NOVERIFY = UNKNOWN;

/**
 * PKCS #7 flag. Reject a message with both external and encapsulated content.
 * @var int
 */
const PKCS7_NO_DUAL_CONTENT = UNKNOWN;

/**
 * PKCS #7 flag. Handle the content as plain MIME text.
 * @var int
 */
const PKCS7_TEXT = UNKNOWN;

/**
 * Select any as the intended certificate use in `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_ANY = UNKNOWN;

/**
 * Select crl sign as the intended certificate use in `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_CRL_SIGN = UNKNOWN;

/**
 * Select ns SSL server as the intended certificate use in
 * `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_NS_SSL_SERVER = UNKNOWN;

/**
 * Verify the certificate for use as an OCSP responder helper. Available as of PHP
 * 8.4.0.
 * @var int
 */
const X509_PURPOSE_OCSP_HELPER = UNKNOWN;

/**
 * Select smime encrypt as the intended certificate use in
 * `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_SMIME_ENCRYPT = UNKNOWN;

/**
 * Select smime sign as the intended certificate use in
 * `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_SMIME_SIGN = UNKNOWN;

/**
 * Select SSL client as the intended certificate use in
 * `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_SSL_CLIENT = UNKNOWN;

/**
 * Select SSL server as the intended certificate use in
 * `openssl_x509_checkpurpose()`.
 * @var int
 */
const X509_PURPOSE_SSL_SERVER = UNKNOWN;

/**
 * Verify the certificate for use as a trusted time stamp signer. Available as of PHP
 * 8.4.0.
 * @var int
 */
const X509_PURPOSE_TIMESTAMP_SIGN = UNKNOWN;

/**
 * Gets the cipher iv length
 * @param string $cipher_algo The cipher method, see `openssl_get_cipher_methods` for a list of
 *     potential values.
 * @return int|false Returns the cipher length on success, or `false` on failure.
 * @link https://www.php.net/manual/en/function.openssl-cipher-iv-length.php
 */
function openssl_cipher_iv_length(string $cipher_algo): int|false {}

/**
 * Gets the cipher key length
 * @param string $cipher_algo The cipher method, see `openssl_get_cipher_methods` for a list of
 *     potential values.
 * @return int|false Returns the cipher length on success, Returns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-cipher-key-length.php
 */
function openssl_cipher_key_length(string $cipher_algo): int|false {}

/**
 * Decrypt a CMS message
 * @param string $input_filename The name of a file containing encrypted content.
 * @param string $output_filename The name of the file to deposit the decrypted content.
 * @param mixed $certificate The name of the file containing a certificate of the recipient.
 * @param mixed $private_key The name of the file containing a PKCS#8 key.
 * @param int $encoding The encoding of the input file. One of `OPENSSL_ENCODING_SMIME`,
 *     `OPENSSL_ENCODING_DER` or `OPENSSL_ENCODING_PEM`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-cms-decrypt.php
 */
function openssl_cms_decrypt(string $input_filename, string $output_filename, $certificate, $private_key = NULL, int $encoding = OPENSSL_ENCODING_SMIME): bool {}

/**
 * Encrypt a CMS message
 * @param string $input_filename The file to be encrypted.
 * @param string $output_filename The output file.
 * @param mixed $certificate Recipients to encrypt to.
 * @param ?array $headers Headers to include when S/MIME is used.
 * @param int $flags Flags to be passed to CMS_sign.
 * @param int $encoding An encoding to output. One of `OPENSSL_ENCODING_SMIME`,
 *     `OPENSSL_ENCODING_DER` or `OPENSSL_ENCODING_PEM`.
 * @param string|int $cipher_algo One of the cipher constants or, as of PHP 8.5.0, the name of a
 *     cipher method as returned by `openssl_get_cipher_methods`. Using a name allows ciphers that
 *     have no cipher constant, such as the AES GCM ciphers (for example `"AES-128-GCM"`), which
 *     produce auth enveloped data.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-cms-encrypt.php
 */
function openssl_cms_encrypt(string $input_filename, string $output_filename, $certificate, ?array $headers, int $flags = 0, int $encoding = OPENSSL_ENCODING_SMIME, string|int $cipher_algo = OPENSSL_CIPHER_AES_128_CBC): bool {}

/**
 * Export the CMS file to an array of PEM certificates
 * @param string $input_filename The PEM-encoded CMS data to parse. Despite its name, this is the
 *     data itself, not a path to a file.
 * @param mixed $certificates Filled with an array of PEM strings. Certificates and CRLs are only
 *     extracted from signed data; for other content types the array is left empty.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-cms-read.php
 */
function openssl_cms_read(string $input_filename, &$certificates): bool {}

/**
 * Sign a file
 * @param string $input_filename The name of the file to be signed.
 * @param string $output_filename The name of the file to deposit the results.
 * @param OpenSSLCertificate|string $certificate The signing certificate. See Key/Certificate
 *     parameters for a list of valid values.
 * @param mixed $private_key The key associated with `certificate`. See Key/Certificate parameters
 *     for a list of valid values.
 * @param ?array $headers An array of headers to be included in S/MIME output.
 * @param int $flags Flags to be passed to `cms_sign`.
 * @param int $encoding The encoding of the output file. One of `OPENSSL_ENCODING_SMIME`,
 *     `OPENSSL_ENCODING_DER` or `OPENSSL_ENCODING_PEM`.
 * @param ?string $untrusted_certificates_filename Intermediate certificates to be included in the
 *     signature.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-cms-sign.php
 */
function openssl_cms_sign(string $input_filename, string $output_filename, OpenSSLCertificate|string $certificate, $private_key, ?array $headers, int $flags = 0, int $encoding = OPENSSL_ENCODING_SMIME, ?string $untrusted_certificates_filename = NULL): bool {}

/**
 * Verify a CMS signature
 * @param string $input_filename The input file.
 * @param int $flags Flags to pass to `cms_verify`.
 * @param ?string $certificates A file with the signer certificate and optionally intermediate
 *     certificates.
 * @param array $ca_info An array containing self-signed certificate authority certificates.
 * @param ?string $untrusted_certificates_filename A file containing additional intermediate
 *     certificates.
 * @param ?string $content A file pointing to the content when signatures are detached.
 * @param ?string $sigfile A file to save the signature to.
 * @param int $encoding The encoding of the input file. One of `OPENSSL_ENCODING_SMIME`,
 *     `OPENSSL_ENCODING_DER` or `OPENSSL_ENCODING_PEM`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-cms-verify.php
 */
function openssl_cms_verify(string $input_filename, int $flags = 0, ?string $certificates = NULL, array $ca_info = [], ?string $untrusted_certificates_filename = NULL, ?string $content = NULL, ?string $pk7 = NULL, ?string $sigfile = NULL, int $encoding = OPENSSL_ENCODING_SMIME): bool {}

/**
 * Exports a CSR as a string
 * @param mixed $output on success, this string will contain the PEM encoded CSR
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-csr-export.php
 */
function openssl_csr_export(OpenSSLCertificateSigningRequest|string $csr, &$output, bool $no_text = true): bool {}

/**
 * Exports a CSR to a file
 * @param string $output_filename Path to the output file.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-csr-export-to-file.php
 */
function openssl_csr_export_to_file(OpenSSLCertificateSigningRequest|string $csr, string $output_filename, bool $no_text = true): bool {}

/**
 * Returns the public key of a CSR
 * @return OpenSSLAsymmetricKey|false Returns an `OpenSSLAsymmetricKey` on success, or `false` on
 *     error.
 * @link https://www.php.net/manual/en/function.openssl-csr-get-public-key.php
 */
function openssl_csr_get_public_key(OpenSSLCertificateSigningRequest|string $csr, bool $short_names = true): OpenSSLAsymmetricKey|false {}

/**
 * Returns the subject of a CSR
 * @param bool $short_names `short_names` controls how the data is indexed in the array - if
 *     `short_names` is `true` (the default) then fields will be indexed with the short name form,
 *     otherwise, the long name form will be used - e.g.: CN is the shortname form of commonName.
 * @return array|false Returns an associative array with subject description, Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.openssl-csr-get-subject.php
 */
function openssl_csr_get_subject(OpenSSLCertificateSigningRequest|string $csr, bool $short_names = true): array|false {}

/**
 * Generates a CSR
 * @param array $distinguished_names The Distinguished Name or subject fields to be included in
 *     the certificate. The `distinguished_names` is an associative array where the keys represent the
 *     attribute names of Distinguished Names and the values can either be strings (for single value)
 *     or arrays (if multiple values need to be set).
 * @param mixed $private_key `private_key` should be set to a private key that was previously
 *     generated by `openssl_pkey_new` (or otherwise obtained from the other openssl_pkey family of
 *     functions), or `null` variable.
 * @param ?array $options By default, the information in your system `openssl.conf` is used to
 *     initialize the request; you can specify a configuration file section by setting the
 *     `config_section_section` key in `options`.
 * @param ?array $extra_attributes `extra_attributes` is used to specify additional attributes for
 *     the CSR. It is an associative arrays where the keys are converted to OIDs and applied as CSR
 *     attributes.
 * @return OpenSSLCertificateSigningRequest|bool Returns the CSR on success, `true` if CSR
 *     creation is successful but signing failsReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-csr-new.php
 */
function openssl_csr_new(array $distinguished_names, &$private_key, ?array $options = NULL, ?array $extra_attributes = NULL): OpenSSLCertificateSigningRequest|bool {}

/**
 * Sign a CSR with another certificate (or itself) and generate a certificate
 * @param OpenSSLCertificateSigningRequest|string $csr A CSR previously generated by
 *     `openssl_csr_new`. It can also be the path to a PEM encoded CSR when specified as
 *     file://path/to/csr or an exported string generated by `openssl_csr_export`.
 * @param OpenSSLCertificate|string|null $ca_certificate The generated certificate will be signed
 *     by `ca_certificate`. If `ca_certificate` is `null`, the generated certificate will be a
 *     self-signed certificate.
 * @param mixed $private_key `private_key` is the private key that corresponds to
 *     `ca_certificate`.
 * @param int $days `days` specifies the length of time for which the generated certificate will
 *     be valid, in days.
 * @param ?array $options You can finetune the CSR signing by `options`. See `openssl_csr_new` for
 *     more information about `options`.
 * @param int $serial An optional the serial number of issued certificate. If not specified it
 *     will default to 0.
 * @param ?string $serial_hex An optional hexadecimal string representing the serial number of the
 *     issued certificate. If set, it takes precedence over the `serial` parameter value. If not
 *     specified or set to `null`, the `serial` parameter value is used instead.
 * @return OpenSSLCertificate|false Returns an `OpenSSLCertificate` on success, `false` on
 *     failure.
 * @link https://www.php.net/manual/en/function.openssl-csr-sign.php
 */
function openssl_csr_sign(OpenSSLCertificateSigningRequest|string $csr, OpenSSLCertificate|string|null $ca_certificate, $private_key, int $days, ?array $options = NULL, int $serial = 0, ?string $serial_hex = NULL): OpenSSLCertificate|false {}

/**
 * Decrypts data
 * @param string $data The encrypted message to be decrypted.
 * @param string $cipher_algo The cipher method. For a list of available cipher methods, use
 *     `openssl_get_cipher_methods`.
 * @param string $passphrase The passphrase. If the passphrase is shorter than expected, it is
 *     silently padded with `NUL` characters; if the passphrase is longer than expected, it is
 *     silently truncated.
 * @param int $options `options` is a bitwise disjunction of the flags `OPENSSL_RAW_DATA`,
 *     `OPENSSL_ZERO_PADDING`, and `OPENSSL_DONT_ZERO_PAD_KEY`.
 * @param string $iv A non-`null` Initialization Vector. If the IV is shorter than expected, it is
 *     padded with `NUL` characters and warning is emitted; if the passphrase is longer than expected,
 *     it is truncated and warning is emitted.
 * @param ?string $tag The authentication tag in AEAD cipher mode. If it is incorrect, the
 *     authentication fails and the function returns `false`.
 * @param string $aad Additional authenticated data.
 * @return string|false The decrypted string on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-decrypt.php
 */
function openssl_decrypt(string $data, string $cipher_algo, string $passphrase, int $options = 0, string $iv = '', ?string $tag = NULL, string $aad = ''): string|false {}

/**
 * Computes shared secret for public value of remote DH public key and local DH key
 * @param string $public_key DH Public key of the remote party.
 * @param OpenSSLAsymmetricKey $private_key A local DH private key, corresponding to the public
 *     key to be shared with the remote party.
 * @return string|false Returns shared secret on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-dh-compute-key.php
 */
function openssl_dh_compute_key(string $public_key, OpenSSLAsymmetricKey $private_key): string|false {}

/**
 * Computes a digest
 * @param string $data The data.
 * @param string $digest_algo The digest method to use, e.g. "sha256", see
 *     `openssl_get_md_methods` for a list of available digest methods.
 * @param bool $binary Setting to `true` will return as raw output data, otherwise the return
 *     value is binhex encoded.
 * @return string|false Returns the digested hash value on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-digest.php
 */
function openssl_digest(string $data, string $digest_algo, bool $binary = false): string|false {}

/**
 * Encrypts data
 * @param string $data The plaintext message data to be encrypted.
 * @param string $cipher_algo The cipher method. For a list of available cipher methods, use
 *     `openssl_get_cipher_methods`.
 * @param string $passphrase The passphrase. If the passphrase is shorter than expected, it is
 *     silently padded with `NUL` characters; if the passphrase is longer than expected, it is
 *     silently truncated.
 * @param int $options `options` is a bitwise disjunction of the flags `OPENSSL_RAW_DATA`,
 *     `OPENSSL_ZERO_PADDING`, and `OPENSSL_DONT_ZERO_PAD_KEY`.
 * @param string $iv A non-`null` Initialization Vector. If the IV is shorter than expected, it is
 *     padded with `NUL` characters and warning is emitted; if the passphrase is longer than expected,
 *     it is truncated and warning is emitted.
 * @param mixed $tag The authentication tag passed by reference when using AEAD cipher mode (GCM
 *     or CCM).
 * @param string $aad Additional authenticated data.
 * @param int $tag_length The length of the authentication `tag`. Its value can be between 4 and
 *     16 for GCM mode.
 * @return string|false Returns the encrypted string on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-encrypt.php
 */
function openssl_encrypt(string $data, string $cipher_algo, string $passphrase, int $options = 0, string $iv = '', &$tag = NULL, string $aad = '', int $tag_length = 16): string|false {}

/**
 * Return openSSL error message
 * @return string|false Returns an error message string, or `false` if there are no more error
 *     messages to return.
 * @link https://www.php.net/manual/en/function.openssl-error-string.php
 */
function openssl_error_string(): string|false {}

/**
 * **Deprecated since 8.0.** as OpenSSLAsymmetricKey objects are freed automatically
 * Free key resource
 * @link https://www.php.net/manual/en/function.openssl-free-key.php
 */
function openssl_free_key(OpenSSLAsymmetricKey $key): void {}

/**
 * Retrieve the available certificate locations
 * @return array Returns an array with the available certificate locations.
 * @link https://www.php.net/manual/en/function.openssl-get-cert-locations.php
 */
function openssl_get_cert_locations(): array {}

/**
 * Gets available cipher methods
 * @param bool $aliases Set to `true` if cipher aliases should be included within the returned
 *     `array`.
 * @return array An `array` of available cipher methods. Note that prior to OpenSSL 1.1.1, the
 *     cipher methods have been returned in upper case and lower case spelling; as of OpenSSL 1.1.1
 *     only the lower case variants are returned.
 * @link https://www.php.net/manual/en/function.openssl-get-cipher-methods.php
 */
function openssl_get_cipher_methods(bool $aliases = false): array {}

/**
 * Gets list of available curve names for ECC
 * @return array|false An `array` of available curve names, Returns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-get-curve-names.php
 */
function openssl_get_curve_names(): array|false {}

/**
 * Gets available digest methods
 * @param bool $aliases Set to `true` if digest aliases should be included within the returned
 *     `array`.
 * @return array An `array` of available digest methods.
 * @link https://www.php.net/manual/en/function.openssl-get-md-methods.php
 */
function openssl_get_md_methods(bool $aliases = false): array {}

/**
 * `openssl_pkey_get_private`
 * @link https://www.php.net/manual/en/function.openssl-get-privatekey.php
 */
function openssl_get_privatekey($private_key, ?string $passphrase = NULL): OpenSSLAsymmetricKey|false {}

/**
 * `openssl_pkey_get_public`
 * @link https://www.php.net/manual/en/function.openssl-get-publickey.php
 */
function openssl_get_publickey($public_key): OpenSSLAsymmetricKey|false {}

/**
 * Open sealed data
 * @param string $data The sealed data.
 * @param mixed $output If the call is successful the opened data is returned in this parameter.
 * @param string $encrypted_key The encrypted symmetric key that can be decrypted using
 *     `private_key`.
 * @param mixed $private_key The private key used for decrypting `encrypted_key`.
 * @param string $cipher_algo The cipher method used for decryption of `data`. The default value
 *     for PHP versions prior to 8.0 is (`'RC4'`) which is considered insecure. It is strongly
 *     recommended to explicitly specify a secure cipher method.
 * @param ?string $iv The initialization vector used for decryption of `data`. It is required if
 *     the cipher method requires IV. This can be found out by calling `openssl_cipher_iv_length` with
 *     `cipher_algo`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-open.php
 */
function openssl_open(string $data, &$output, string $encrypted_key, $private_key, string $cipher_algo, ?string $iv = NULL): bool {}

/**
 * Create a password hash using OpenSSL's Argon2 implementation
 * @param string $algo The password hashing algorithm. Supported values: `"argon2id"` and
 *     `"argon2i"`.
 * @param string $password The user's password.
 * @param array $options An associative `array` of options. Supported keys: `memory_cost` -
 *     Maximum memory (in KiB) that may be used to compute the hash `time_cost` - Maximum amount of
 *     time it may take to compute the hash `threads` - Number of threads to use for computing the
 *     hash
 * @return string Returns the password hash as a `string`.
 * @link https://www.php.net/manual/en/function.openssl-password-hash.php
 */
function openssl_password_hash(string $algo, string $password, array $options = []): string {}

/**
 * Verify a password against a hash using OpenSSL's Argon2 implementation
 * @param string $algo The password hashing algorithm. Supported values: `"argon2id"` and
 *     `"argon2i"`.
 * @param string $password The user's password.
 * @param string $hash A hash created by `openssl_password_hash`.
 * @return bool Returns `true` if the password and hash match, or `false` otherwise.
 * @link https://www.php.net/manual/en/function.openssl-password-verify.php
 */
function openssl_password_verify(string $algo, string $password, string $hash): bool {}

/**
 * Generates a PKCS5 v2 PBKDF2 string
 * @param string $password Password from which the derived key is generated.
 * @param string $salt PBKDF2 recommends a cryptographic salt of at least 128 bits (16 bytes).
 * @param int $key_length Length of desired output key.
 * @param int $iterations The number of iterations desired. As of 2026, OWASP recommends 600,000
 *     iterations for HMAC-SHA256 and 220,000 for HMAC-SHA512.
 * @param string $digest_algo Optional hash or digest algorithm from `openssl_get_md_methods`.
 *     Defaults to SHA-1. It is recommended to set it to SHA-256 or SHA-512.
 * @return string|false Returns raw binary stringReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-pbkdf2.php
 */
function openssl_pbkdf2(string $password, string $salt, int $key_length, int $iterations, string $digest_algo = 'sha1'): string|false {}

/**
 * Exports a PKCS#12 Compatible Certificate Store File to variable
 * @param mixed $output On success, this will hold the PKCS#12.
 * @param mixed $private_key Private key component of PKCS#12 file. See Public/Private Key
 *     parameters for a list of valid values.
 * @param string $passphrase Encryption password for unlocking the PKCS#12 file.
 * @param array $options Optional array, other keys will be ignored. Key `"extracerts"` array of
 *     extra certificates or a single certificate to be included in the PKCS#12 file.
 *     `"friendly_name"` string to be used for the supplied certificate and key
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs12-export.php
 */
function openssl_pkcs12_export(OpenSSLCertificate|string $certificate, &$output, $private_key, string $passphrase, array $options = []): bool {}

/**
 * Exports a PKCS#12 Compatible Certificate Store File
 * @param string $output_filename Path to the output file.
 * @param mixed $private_key Private key component of PKCS#12 file. See Public/Private Key
 *     parameters for a list of valid values.
 * @param string $passphrase Encryption password for unlocking the PKCS#12 file.
 * @param array $options Optional array, other keys will be ignored. Key `"extracerts"` array of
 *     extra certificates or a single certificate to be included in the PKCS#12 file.
 *     `"friendly_name"` string to be used for the supplied certificate and key
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs12-export-to-file.php
 */
function openssl_pkcs12_export_to_file(OpenSSLCertificate|string $certificate, string $output_filename, $private_key, string $passphrase, array $options = []): bool {}

/**
 * Parse a PKCS#12 Certificate Store into an array
 * @param string $pkcs12 The certificate store contents, not its file name.
 * @param mixed $certificates On success, this will hold the Certificate Store Data.
 * @param string $passphrase Encryption password for unlocking the PKCS#12 file.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs12-read.php
 */
function openssl_pkcs12_read(string $pkcs12, &$certificates, string $passphrase): bool {}

/**
 * Decrypts an S/MIME encrypted message
 * @param string $output_filename The decrypted message is written to the file specified by
 *     `output_filename`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs7-decrypt.php
 */
function openssl_pkcs7_decrypt(string $input_filename, string $output_filename, $certificate, $private_key = NULL): bool {}

/**
 * Encrypt an S/MIME message
 * @param mixed $certificate Either a lone X.509 certificate, or an array of X.509 certificates.
 * @param ?array $headers `headers` is an array of headers that will be prepended to the data
 *     after it has been encrypted.
 * @param int $flags `flags` can be used to specify options that affect the encoding process - see
 *     PKCS7 constants.
 * @param int $cipher_algo One of cipher constants.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs7-encrypt.php
 */
function openssl_pkcs7_encrypt(string $input_filename, string $output_filename, $certificate, ?array $headers, int $flags = 0, int $cipher_algo = OPENSSL_CIPHER_AES_128_CBC): bool {}

/**
 * Export the PKCS7 file to an array of PEM certificates
 * @param string $data The string of data you wish to parse (p7b format).
 * @param mixed $certificates The array of PEM certificates from the p7b input data.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs7-read.php
 */
function openssl_pkcs7_read(string $data, &$certificates): bool {}

/**
 * Sign an S/MIME message
 * @param string $input_filename The input file you are intending to digitally sign.
 * @param string $output_filename The file which the digital signature will be written to.
 * @param OpenSSLCertificate|string $certificate The X.509 certificate used to digitally sign
 *     `input_filename`. See Key/Certificate parameters for a list of valid values.
 * @param mixed $private_key `private_key` is the private key corresponding to `certificate`. See
 *     Public/Private Key parameters for a list of valid values.
 * @param ?array $headers `headers` is an array of headers that will be prepended to the data
 *     after it has been signed (see `openssl_pkcs7_encrypt` for more information about the format of
 *     this parameter).
 * @param int $flags `flags` can be used to alter the output - see PKCS7 constants.
 * @param ?string $untrusted_certificates_filename `untrusted_certificates_filename` specifies the
 *     name of a file containing a bunch of extra certificates to include in the signature which can
 *     for example be used to help the recipient to verify the certificate that you used.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkcs7-sign.php
 */
function openssl_pkcs7_sign(string $input_filename, string $output_filename, OpenSSLCertificate|string $certificate, $private_key, ?array $headers, int $flags = PKCS7_DETACHED, ?string $untrusted_certificates_filename = NULL): bool {}

/**
 * Verifies the signature of an S/MIME signed message
 * @param string $input_filename Path to the message.
 * @param int $flags `flags` can be used to affect how the signature is verified - see PKCS7
 *     constants for more information.
 * @param ?string $signers_certificates_filename If the `signers_certificates_filename` is
 *     specified, it should be a string holding the name of a file into which the certificates of the
 *     persons that signed the messages will be stored in PEM format.
 * @param array $ca_info If the `ca_info` is specified, it should hold information about the
 *     trusted CA certificates to use in the verification process - see certificate verification for
 *     more information about this parameter.
 * @param ?string $untrusted_certificates_filename If the `untrusted_certificates_filename` is
 *     specified, it is the filename of a file containing a bunch of certificates to use as untrusted
 *     CAs.
 * @param ?string $content You can specify a filename with `content` that will be filled with the
 *     verified data, but with the signature information stripped.
 * @return int|bool Returns `true` if the signature is verified, `false` if it is not correct (the
 *     message has been tampered with, or the signing certificate is invalid), or -1 on error.
 * @link https://www.php.net/manual/en/function.openssl-pkcs7-verify.php
 */
function openssl_pkcs7_verify(string $input_filename, int $flags, ?string $signers_certificates_filename = NULL, array $ca_info = [], ?string $untrusted_certificates_filename = NULL, ?string $content = NULL, ?string $output_filename = NULL): int|bool {}

/**
 * Computes shared secret for public value of remote and local DH or ECDH key
 * @param mixed $public_key `public_key` is the public key for the derivation. See Public/Private
 *     Key parameters for a list of valid values.
 * @param mixed $private_key `private_key` is the private key for the derivation. See
 *     Public/Private Key parameters for a list of valid values.
 * @param int $key_length If not zero, will attempt to set the desired length of the derived
 *     secret.
 * @return string|false The derived secret on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.openssl-pkey-derive.php
 */
function openssl_pkey_derive($public_key, $private_key, int $key_length = 0): string|false {}

/**
 * Gets an exportable representation of a key into a string
 * @param ?string $passphrase The key is optionally protected by `passphrase`.
 * @param ?array $options `options` can be used to fine-tune the export process by specifying
 *     and/or overriding options for the openssl configuration file. See `openssl_csr_new` for more
 *     information about `options`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkey-export.php
 */
function openssl_pkey_export($key, &$output, ?string $passphrase = NULL, ?array $options = NULL): bool {}

/**
 * Gets an exportable representation of a key into a file
 * @param string $output_filename Path to the output file.
 * @param ?string $passphrase The key can be optionally protected by a `passphrase`.
 * @param ?array $options `options` can be used to fine-tune the export process by specifying
 *     and/or overriding options for the openssl configuration file. See `openssl_csr_new` for more
 *     information about `options`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkey-export-to-file.php
 */
function openssl_pkey_export_to_file($key, string $output_filename, ?string $passphrase = NULL, ?array $options = NULL): bool {}

/**
 * **Deprecated since 8.0.** as OpenSSLAsymmetricKey objects are freed automatically
 * Frees a private key
 * @param OpenSSLAsymmetricKey $key Resource holding the key.
 * @link https://www.php.net/manual/en/function.openssl-pkey-free.php
 */
function openssl_pkey_free(OpenSSLAsymmetricKey $key): void {}

/**
 * Returns an array with the key details
 * @param OpenSSLAsymmetricKey $key Resource holding the key.
 * @return array|false Returns an array with the key details on success or `false` on failure.
 * @link https://www.php.net/manual/en/function.openssl-pkey-get-details.php
 */
function openssl_pkey_get_details(OpenSSLAsymmetricKey $key): array|false {}

/**
 * Get a private key
 * @param mixed $private_key `private_key` can be one of the following: a string having the format
 *     file://path/to/file.pem. The named file must contain a PEM encoded certificate/private key (it
 *     may contain both). A PEM formatted private key.
 * @param ?string $passphrase The optional parameter `passphrase` must be used if the specified
 *     key is encrypted (protected by a passphrase).
 * @return OpenSSLAsymmetricKey|false Returns an `OpenSSLAsymmetricKey` instance on success, or
 *     `false` on error.
 * @link https://www.php.net/manual/en/function.openssl-pkey-get-private.php
 */
function openssl_pkey_get_private($private_key, ?string $passphrase = NULL): OpenSSLAsymmetricKey|false {}

/**
 * Extract public key from certificate and prepare it for use
 * @param mixed $public_key `public_key` can be one of the following: an `OpenSSLAsymmetricKey`
 *     instance a string having the format file://path/to/file.pem. The named file must contain a PEM
 *     encoded certificate/public key (it may contain both). A PEM formatted public key.
 * @return OpenSSLAsymmetricKey|false Returns an `OpenSSLAsymmetricKey` instance on success, or
 *     `false` on error.
 * @link https://www.php.net/manual/en/function.openssl-pkey-get-public.php
 */
function openssl_pkey_get_public($public_key): OpenSSLAsymmetricKey|false {}

/**
 * Generates a new private key
 * @param ?array $options It is possible to fine-tune the key generation (e.g. specifying the
 *     number of bits or parameters) using the `options` parameter. These options can either be
 *     algorithm-specific parameters used for key generation, or generic options used also in
 *     CSRgeneration if not specified.
 * @return OpenSSLAsymmetricKey|false Returns an `OpenSSLAsymmetricKey` instance for the pkey on
 *     success, or `false` on error.
 * @link https://www.php.net/manual/en/function.openssl-pkey-new.php
 */
function openssl_pkey_new(?array $options = NULL): OpenSSLAsymmetricKey|false {}

/**
 * Decrypts data with private key
 * @param mixed $private_key `private_key` must be the private key that corresponds to the public
 *     key that was used to encrypt the data.
 * @param int $padding `padding` can be one of `OPENSSL_PKCS1_PADDING`, `OPENSSL_SSLV23_PADDING`,
 *     `OPENSSL_PKCS1_OAEP_PADDING`, `OPENSSL_NO_PADDING`.
 * @param ?string $digest_algo The digest algorithm for OAEP padding, or `null` to use the default
 *     algorithm.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-private-decrypt.php
 */
function openssl_private_decrypt(string $data, &$decrypted_data, $private_key, int $padding = OPENSSL_PKCS1_PADDING, ?string $digest_algo = NULL): bool {}

/**
 * Encrypts data with private key
 * @param mixed $private_key `private_key` must be the private key that corresponds to the public
 *     key that will be used to decrypt the data.
 * @param int $padding `padding` can be one of `OPENSSL_PKCS1_PADDING`, `OPENSSL_NO_PADDING`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-private-encrypt.php
 */
function openssl_private_encrypt(string $data, &$encrypted_data, $private_key, int $padding = OPENSSL_PKCS1_PADDING): bool {}

/**
 * Decrypts data with public key
 * @param mixed $public_key `public_key` must be the public key that corresponds to the private
 *     key that was used to encrypt the data.
 * @param int $padding `padding` can be one of `OPENSSL_PKCS1_PADDING`, `OPENSSL_NO_PADDING`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-public-decrypt.php
 */
function openssl_public_decrypt(string $data, &$decrypted_data, $public_key, int $padding = OPENSSL_PKCS1_PADDING): bool {}

/**
 * Encrypts data with public key
 * @param mixed $encrypted_data This will hold the result of the encryption.
 * @param mixed $public_key `public_key` must be the public key that corresponds to the private
 *     key that will be used to decrypt the data.
 * @param int $padding `padding` can be one of `OPENSSL_PKCS1_PADDING`, `OPENSSL_SSLV23_PADDING`,
 *     `OPENSSL_PKCS1_OAEP_PADDING`, `OPENSSL_NO_PADDING`.
 * @param ?string $digest_algo The digest algorithm for OAEP padding, or `null` to use the default
 *     algorithm.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-public-encrypt.php
 */
function openssl_public_encrypt(string $data, &$encrypted_data, $public_key, int $padding = OPENSSL_PKCS1_PADDING, ?string $digest_algo = NULL): bool {}

/**
 * Generate a pseudo-random string of bytes
 * @param int $length The length of the desired string of bytes. Must be a positive integer less
 *     than or equal to `2147483647`. PHP will try to cast this parameter to a non-null integer to use
 *     it.
 * @param mixed $strong_result If passed into the function, this will hold a `bool` value that
 *     determines if the algorithm used was "cryptographically strong", e.g., safe for usage with GPG,
 *     passwords, etc. `true` if it did, otherwise `false`
 * @return string Returns the generated `string` of bytes.
 * @link https://www.php.net/manual/en/function.openssl-random-pseudo-bytes.php
 */
function openssl_random_pseudo_bytes(int $length, &$strong_result = NULL): string {}

/**
 * Seal (encrypt) data
 * @param string $data The data to seal.
 * @param mixed $sealed_data The sealed data.
 * @param mixed $encrypted_keys Array of encrypted keys.
 * @param array $public_key Array of `OpenSSLAsymmetricKey` instances containing public keys.
 * @param string $cipher_algo The cipher method. The default value for PHP versions prior to 8.0
 *     is (`'RC4'`) which is considered insecure. It is strongly recommended to explicitly specify a
 *     secure cipher method.
 * @param mixed $iv The initialization vector for decryption of `data`. It is required if the
 *     cipher method requires IV. This can be found out by calling `openssl_cipher_iv_length` with
 *     `cipher_algo`.
 * @return int|false Returns the length of the sealed data on success, or `false` on error. If
 *     successful the sealed data is returned in `sealed_data`, and the envelope keys in
 *     `encrypted_keys`.
 * @link https://www.php.net/manual/en/function.openssl-seal.php
 */
function openssl_seal(string $data, &$sealed_data, &$encrypted_keys, array $public_key, string $cipher_algo, &$iv = NULL): int|false {}

/**
 * Generate signature
 * @param string $data The string of data you wish to sign
 * @param mixed $signature If the call was successful the signature is returned in `signature`.
 * @param mixed $private_key `OpenSSLAsymmetricKey` - a key, returned by `openssl_get_privatekey`
 * @param string|int $algorithm `int` - one of these Digest Algorithms, or `0` for signature
 *     algorithms that do not accept a digest algorithm as a parameter. This value of `0` is only
 *     available when PHP is compiled with OpenSSL 3.0+.
 * @param int $padding RSA-PSS padding to use. It can be either `OPENSSL_PKCS1_PADDING`,
 *     `OPENSSL_PKCS1_PSS_PADDING`, or `0`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-sign.php
 */
function openssl_sign(string $data, &$signature, $private_key, string|int $algorithm = OPENSSL_ALGO_SHA1, int $padding = 0): bool {}

/**
 * Exports a valid PEM formatted public key signed public key and challenge
 * @param string $spki Expects a valid signed public key and challenge
 * @return string|false Returns the associated PEM formatted public key or `false` on failure.
 * @link https://www.php.net/manual/en/function.openssl-spki-export.php
 */
function openssl_spki_export(string $spki): string|false {}

/**
 * Exports the challenge associated with a signed public key and challenge
 * @param string $spki Expects a valid signed public key and challenge
 * @return string|false Returns the associated challenge string or `false` on failure.
 * @link https://www.php.net/manual/en/function.openssl-spki-export-challenge.php
 */
function openssl_spki_export_challenge(string $spki): string|false {}

/**
 * Generate a new signed public key and challenge
 * @param OpenSSLAsymmetricKey $private_key `private_key` should be set to a private key that was
 *     previously generated by `openssl_pkey_new` (or otherwise obtained from the other openssl_pkey
 *     family of functions). The corresponding public portion of the key will be used to sign the CSR.
 * @param string $challenge The challenge associated to associate with the SPKAC
 * @param int $digest_algo The digest algorithm. See openssl_get_md_method().
 * @return string|false Returns a signed public key and challenge string or `false` on failure.
 * @link https://www.php.net/manual/en/function.openssl-spki-new.php
 */
function openssl_spki_new(OpenSSLAsymmetricKey $private_key, string $challenge, int $digest_algo = OPENSSL_ALGO_MD5): string|false {}

/**
 * Verifies a signed public key and challenge
 * @param string $spki Expects a valid signed public key and challenge
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-spki-verify.php
 */
function openssl_spki_verify(string $spki): bool {}

/**
 * Verify signature
 * @param string $data The string of data used to generate the signature previously
 * @param string $signature A raw binary string, generated by `openssl_sign` or similar means
 * @param mixed $public_key `OpenSSLAsymmetricKey` - a key, returned by `openssl_get_publickey`
 * @param string|int $algorithm `int` - one of these Digest Algorithms, or `0` for signature
 *     algorithms that do not accept a digest algorithm as a parameter. This value of `0` is only
 *     available when PHP is compiled with OpenSSL 3.0+.
 * @param int $padding RSA-PSS padding to use. It can be either `OPENSSL_PKCS1_PADDING`,
 *     `OPENSSL_PKCS1_PSS_PADDING`, or `0`.
 * @return int|false Returns 1 if the signature is correct, 0 if it is incorrect, and -1 or
 *     `false` on error.
 * @link https://www.php.net/manual/en/function.openssl-verify.php
 */
function openssl_verify(string $data, string $signature, $public_key, string|int $algorithm = OPENSSL_ALGO_SHA1, int $padding = 0): int|false {}

/**
 * Checks if a private key corresponds to a certificate
 * @param OpenSSLCertificate|string $certificate The certificate.
 * @param mixed $private_key The private key.
 * @return bool Returns `true` if `private_key` is the private key that corresponds to
 *     `certificate`, or `false` otherwise.
 * @link https://www.php.net/manual/en/function.openssl-x509-check-private-key.php
 */
function openssl_x509_check_private_key(OpenSSLCertificate|string $certificate, $private_key): bool {}

/**
 * Verifies if a certificate can be used for a particular purpose
 * @param OpenSSLCertificate|string $certificate The examined certificate.
 * @param array $ca_info `ca_info` should be an array of trusted CA files/dirs as described in
 *     Certificate Verification.
 * @param ?string $untrusted_certificates_file If specified, this should be the name of a PEM
 *     encoded file holding certificates that can be used to help verify the certificate, although no
 *     trust is placed in the certificates that come from that file.
 * @return int|bool Returns `true` if the certificate can be used for the intended purpose,
 *     `false` if it cannot, or -1 on error.
 * @link https://www.php.net/manual/en/function.openssl-x509-checkpurpose.php
 */
function openssl_x509_checkpurpose(OpenSSLCertificate|string $certificate, int $purpose, array $ca_info = [], ?string $untrusted_certificates_file = NULL): int|bool {}

/**
 * Exports a certificate as a string
 * @param mixed $output On success, this will hold the PEM.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-x509-export.php
 */
function openssl_x509_export(OpenSSLCertificate|string $certificate, &$output, bool $no_text = true): bool {}

/**
 * Exports a certificate to file
 * @param string $output_filename Path to the output file.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.openssl-x509-export-to-file.php
 */
function openssl_x509_export_to_file(OpenSSLCertificate|string $certificate, string $output_filename, bool $no_text = true): bool {}

/**
 * Calculates the fingerprint, or digest, of a given X.509 certificate
 * @param string $digest_algo The digest method or hash algorithm to use, e.g. "sha256", one of
 *     `openssl_get_md_methods`.
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @return string|false Returns a string containing the calculated certificate fingerprint as
 *     lowercase hexits unless `binary` is set to `true` in which case the raw binary representation
 *     of the message digest is returned.
 * @link https://www.php.net/manual/en/function.openssl-x509-fingerprint.php
 */
function openssl_x509_fingerprint(OpenSSLCertificate|string $certificate, string $digest_algo = 'sha1', bool $binary = false): string|false {}

/**
 * **Deprecated since 8.0.** as OpenSSLCertificate objects are freed automatically
 * Free certificate resource
 * @link https://www.php.net/manual/en/function.openssl-x509-free.php
 */
function openssl_x509_free(OpenSSLCertificate $certificate): void {}

/**
 * Parse an X509 certificate and return the information as an array
 * @param OpenSSLCertificate|string $certificate X509 certificate. See Key/Certificate parameters
 *     for a list of valid values.
 * @param bool $short_names `short_names` controls how the data is indexed in the array - if
 *     `short_names` is `true` (the default) then fields will be indexed with the short name form,
 *     otherwise, the long name form will be used - e.g.: CN is the shortname form of commonName.
 * @return array|false Returns an `array` of certificate fields on success, or `false` on failure.
 * @link https://www.php.net/manual/en/function.openssl-x509-parse.php
 */
function openssl_x509_parse(OpenSSLCertificate|string $certificate, bool $short_names = true): array|false {}

/**
 * Parse an X.509 certificate and return an object for it
 * @param OpenSSLCertificate|string $certificate X509 certificate. See Key/Certificate parameters
 *     for a list of valid values.
 * @return OpenSSLCertificate|false Returns an `OpenSSLCertificate` on successReturns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.openssl-x509-read.php
 */
function openssl_x509_read(OpenSSLCertificate|string $certificate): OpenSSLCertificate|false {}

/**
 * Verifies digital signature of x509 certificate against a public key
 * @param mixed $public_key `OpenSSLAsymmetricKey` - a key, returned by `openssl_pkey_get_public`
 * @return int Returns 1 if the signature is correct, 0 if it is incorrect, and -1 on error.
 * @link https://www.php.net/manual/en/function.openssl-x509-verify.php
 */
function openssl_x509_verify(OpenSSLCertificate|string $certificate, $public_key): int {}
