const std = @import("std");

/// Plaintext:
/// * type: ContentType
/// * legacy_record_version: u16 = 0x0303,
/// * length: u16,
///   - The length (in bytes) of the following TLSPlaintext.fragment.  The
///     length MUST NOT exceed 2^14 bytes.
/// * fragment: opaque
///   - the data being transmitted
///
/// Ciphertext
/// * ContentType opaque_type = application_data; /* 23 */
/// * ProtocolVersion legacy_record_version = 0x0303; /* TLS v1.2 */
/// * uint16 length;
/// * opaque encrypted_record[TLSCiphertext.length];
///
/// Handshake:
/// * type: HandshakeType
/// * length: u24
/// * data: opaque
///
/// ServerHello:
/// * ProtocolVersion legacy_version = 0x0303;
/// * Random random;
/// * opaque legacy_session_id_echo<0..32>;
/// * CipherSuite cipher_suite;
/// * uint8 legacy_compression_method = 0;
/// * Extension extensions<6..2^16-1>;
///
/// Extension:
/// * ExtensionType extension_type;
/// * opaque extension_data<0..2^16-1>;
pub const tls = struct {

  /// Use `std.crypto.tls.record_header_len` from `std.crypto.tls`. Defined as `5`.
  pub const record_header_len = 5;

  /// Use `std.crypto.tls.max_ciphertext_inner_record_len` from `std.crypto.tls`. Defined as `1 << 14`.
  pub const max_ciphertext_inner_record_len = 1 << 14;

  /// Use `std.crypto.tls.max_ciphertext_len` from `std.crypto.tls`. Defined as `max_ciphertext_inner_record_len + 256`.
  pub const max_ciphertext_len = max_ciphertext_inner_record_len + 256;

  /// Use `std.crypto.tls.max_ciphertext_record_len` from `std.crypto.tls`. Defined as `max_ciphertext_len + record_header_len`.
  pub const max_ciphertext_record_len = max_ciphertext_len + record_header_len;

  /// Use `std.crypto.tls.hello_retry_request_sequence` from `std.crypto.tls`. See `tls.zig` for the target-specific definition.
  pub const hello_retry_request_sequence = undefined;

  /// Use `std.crypto.tls.close_notify_alert` from `std.crypto.tls`. See `tls.zig` for the target-specific definition.
  pub const close_notify_alert = undefined;

  /// The `std.crypto.tls.ProtocolVersion` enum in `std.crypto.tls`.
  pub const ProtocolVersion = enum {

    /// Use `.tls_1_0` when a `std.crypto.tls.ProtocolVersion` value is expected.
    tls_1_0,

    /// Use `.tls_1_1` when a `std.crypto.tls.ProtocolVersion` value is expected.
    tls_1_1,

    /// Use `.tls_1_2` when a `std.crypto.tls.ProtocolVersion` value is expected.
    tls_1_2,

    /// Use `.tls_1_3` when a `std.crypto.tls.ProtocolVersion` value is expected.
    tls_1_3,
  };

  /// The `std.crypto.tls.ContentType` enum in `std.crypto.tls`.
  pub const ContentType = enum {

    /// Use `.invalid` when a `std.crypto.tls.ContentType` value is expected.
    invalid,

    /// Use `.change_cipher_spec` when a `std.crypto.tls.ContentType` value is expected.
    change_cipher_spec,

    /// Use `.alert` when a `std.crypto.tls.ContentType` value is expected.
    alert,

    /// Use `.handshake` when a `std.crypto.tls.ContentType` value is expected.
    handshake,

    /// Use `.application_data` when a `std.crypto.tls.ContentType` value is expected.
    application_data,
  };

  /// The `std.crypto.tls.HandshakeType` enum in `std.crypto.tls`.
  pub const HandshakeType = enum {

    /// Use `.hello_request` when a `std.crypto.tls.HandshakeType` value is expected.
    hello_request,

    /// Use `.client_hello` when a `std.crypto.tls.HandshakeType` value is expected.
    client_hello,

    /// Use `.server_hello` when a `std.crypto.tls.HandshakeType` value is expected.
    server_hello,

    /// Use `.new_session_ticket` when a `std.crypto.tls.HandshakeType` value is expected.
    new_session_ticket,

    /// Use `.end_of_early_data` when a `std.crypto.tls.HandshakeType` value is expected.
    end_of_early_data,

    /// Use `.encrypted_extensions` when a `std.crypto.tls.HandshakeType` value is expected.
    encrypted_extensions,

    /// Use `.certificate` when a `std.crypto.tls.HandshakeType` value is expected.
    certificate,

    /// Use `.server_key_exchange` when a `std.crypto.tls.HandshakeType` value is expected.
    server_key_exchange,

    /// Use `.certificate_request` when a `std.crypto.tls.HandshakeType` value is expected.
    certificate_request,

    /// Use `.server_hello_done` when a `std.crypto.tls.HandshakeType` value is expected.
    server_hello_done,

    /// Use `.certificate_verify` when a `std.crypto.tls.HandshakeType` value is expected.
    certificate_verify,

    /// Use `.client_key_exchange` when a `std.crypto.tls.HandshakeType` value is expected.
    client_key_exchange,

    /// Use `.finished` when a `std.crypto.tls.HandshakeType` value is expected.
    finished,

    /// Use `.key_update` when a `std.crypto.tls.HandshakeType` value is expected.
    key_update,

    /// Use `.message_hash` when a `std.crypto.tls.HandshakeType` value is expected.
    message_hash,
  };

  /// The `std.crypto.tls.ExtensionType` enum in `std.crypto.tls`.
  pub const ExtensionType = enum {

    /// RFC 6066
    server_name,

    /// RFC 6066
    max_fragment_length,

    /// RFC 6066
    status_request,

    /// RFC 8422, 7919
    supported_groups,

    /// RFC 8446
    signature_algorithms,

    /// RFC 5764
    use_srtp,

    /// RFC 6520
    heartbeat,

    /// RFC 7301
    application_layer_protocol_negotiation,

    /// RFC 6962
    signed_certificate_timestamp,

    /// RFC 7250
    client_certificate_type,

    /// RFC 7250
    server_certificate_type,

    /// RFC 7685
    padding,

    /// RFC 8446
    pre_shared_key,

    /// RFC 8446
    early_data,

    /// RFC 8446
    supported_versions,

    /// RFC 8446
    cookie,

    /// RFC 8446
    psk_key_exchange_modes,

    /// RFC 8446
    certificate_authorities,

    /// RFC 8446
    oid_filters,

    /// RFC 8446
    post_handshake_auth,

    /// RFC 8446
    signature_algorithms_cert,

    /// RFC 8446
    key_share,

    /// RFC 9000
    quic_transport_parameters,
  };

  /// The `std.crypto.tls.Alert` struct in `std.crypto.tls`.
  pub const Alert = struct {

    /// Field of `std.crypto.tls.Alert` with type `Level`.
    level: Level,

    /// Field of `std.crypto.tls.Alert` with type `Description`.
    description: Description,

    /// The `std.crypto.tls.Alert.Level` enum in `std.crypto.tls.Alert`.
    pub const Level = enum {

      /// Use `.warning` when a `std.crypto.tls.Alert.Level` value is expected.
      warning,

      /// Use `.fatal` when a `std.crypto.tls.Alert.Level` value is expected.
      fatal,
    };

    /// The `std.crypto.tls.Alert.Description` enum in `std.crypto.tls.Alert`.
    pub const Description = enum {

      /// Use `std.crypto.tls.Alert.Description.Error` from `std.crypto.tls.Alert.Description`. See `tls.zig` for the target-specific definition.
      pub const Error = undefined;

      /// Use `.close_notify` when a `std.crypto.tls.Alert.Description` value is expected.
      close_notify,

      /// Use `.unexpected_message` when a `std.crypto.tls.Alert.Description` value is expected.
      unexpected_message,

      /// Use `.bad_record_mac` when a `std.crypto.tls.Alert.Description` value is expected.
      bad_record_mac,

      /// Use `.record_overflow` when a `std.crypto.tls.Alert.Description` value is expected.
      record_overflow,

      /// Use `.handshake_failure` when a `std.crypto.tls.Alert.Description` value is expected.
      handshake_failure,

      /// Use `.bad_certificate` when a `std.crypto.tls.Alert.Description` value is expected.
      bad_certificate,

      /// Use `.unsupported_certificate` when a `std.crypto.tls.Alert.Description` value is expected.
      unsupported_certificate,

      /// Use `.certificate_revoked` when a `std.crypto.tls.Alert.Description` value is expected.
      certificate_revoked,

      /// Use `.certificate_expired` when a `std.crypto.tls.Alert.Description` value is expected.
      certificate_expired,

      /// Use `.certificate_unknown` when a `std.crypto.tls.Alert.Description` value is expected.
      certificate_unknown,

      /// Use `.illegal_parameter` when a `std.crypto.tls.Alert.Description` value is expected.
      illegal_parameter,

      /// Use `.unknown_ca` when a `std.crypto.tls.Alert.Description` value is expected.
      unknown_ca,

      /// Use `.access_denied` when a `std.crypto.tls.Alert.Description` value is expected.
      access_denied,

      /// Use `.decode_error` when a `std.crypto.tls.Alert.Description` value is expected.
      decode_error,

      /// Use `.decrypt_error` when a `std.crypto.tls.Alert.Description` value is expected.
      decrypt_error,

      /// Use `.protocol_version` when a `std.crypto.tls.Alert.Description` value is expected.
      protocol_version,

      /// Use `.insufficient_security` when a `std.crypto.tls.Alert.Description` value is expected.
      insufficient_security,

      /// Use `.internal_error` when a `std.crypto.tls.Alert.Description` value is expected.
      internal_error,

      /// Use `.inappropriate_fallback` when a `std.crypto.tls.Alert.Description` value is expected.
      inappropriate_fallback,

      /// Use `.user_canceled` when a `std.crypto.tls.Alert.Description` value is expected.
      user_canceled,

      /// Use `.missing_extension` when a `std.crypto.tls.Alert.Description` value is expected.
      missing_extension,

      /// Use `.unsupported_extension` when a `std.crypto.tls.Alert.Description` value is expected.
      unsupported_extension,

      /// Use `.unrecognized_name` when a `std.crypto.tls.Alert.Description` value is expected.
      unrecognized_name,

      /// Use `.bad_certificate_status_response` when a `std.crypto.tls.Alert.Description` value is expected.
      bad_certificate_status_response,

      /// Use `.unknown_psk_identity` when a `std.crypto.tls.Alert.Description` value is expected.
      unknown_psk_identity,

      /// Use `.certificate_required` when a `std.crypto.tls.Alert.Description` value is expected.
      certificate_required,

      /// Use `.no_application_protocol` when a `std.crypto.tls.Alert.Description` value is expected.
      no_application_protocol,

      /// Call `std.crypto.tls.Alert.Description.toError(description: Description)`. The result type is `Error!void`.
      pub fn toError(description: Description) Error!void { unreachable; }
    };
  };

  /// The `std.crypto.tls.SignatureScheme` enum in `std.crypto.tls`.
  pub const SignatureScheme = enum {

    /// Use `.rsa_pkcs1_sha256` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pkcs1_sha256,

    /// Use `.rsa_pkcs1_sha384` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pkcs1_sha384,

    /// Use `.rsa_pkcs1_sha512` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pkcs1_sha512,

    /// Use `.ecdsa_secp256r1_sha256` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_secp256r1_sha256,

    /// Use `.ecdsa_secp384r1_sha384` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_secp384r1_sha384,

    /// Use `.ecdsa_secp521r1_sha512` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_secp521r1_sha512,

    /// Use `.rsa_pss_rsae_sha256` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pss_rsae_sha256,

    /// Use `.rsa_pss_rsae_sha384` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pss_rsae_sha384,

    /// Use `.rsa_pss_rsae_sha512` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pss_rsae_sha512,

    /// Use `.ed25519` when a `std.crypto.tls.SignatureScheme` value is expected.
    ed25519,

    /// Use `.ed448` when a `std.crypto.tls.SignatureScheme` value is expected.
    ed448,

    /// Use `.rsa_pss_pss_sha256` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pss_pss_sha256,

    /// Use `.rsa_pss_pss_sha384` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pss_pss_sha384,

    /// Use `.rsa_pss_pss_sha512` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pss_pss_sha512,

    /// Use `.rsa_pkcs1_sha1` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_pkcs1_sha1,

    /// Use `.ecdsa_sha1` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_sha1,

    /// Use `.ecdsa_brainpoolP256r1tls13_sha256` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_brainpoolP256r1tls13_sha256,

    /// Use `.ecdsa_brainpoolP384r1tls13_sha384` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_brainpoolP384r1tls13_sha384,

    /// Use `.ecdsa_brainpoolP512r1tls13_sha512` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_brainpoolP512r1tls13_sha512,

    /// Use `.rsa_sha224` when a `std.crypto.tls.SignatureScheme` value is expected.
    rsa_sha224,

    /// Use `.dsa_sha224` when a `std.crypto.tls.SignatureScheme` value is expected.
    dsa_sha224,

    /// Use `.ecdsa_sha224` when a `std.crypto.tls.SignatureScheme` value is expected.
    ecdsa_sha224,

    /// Use `.dsa_sha256` when a `std.crypto.tls.SignatureScheme` value is expected.
    dsa_sha256,

    /// Use `.dsa_sha384` when a `std.crypto.tls.SignatureScheme` value is expected.
    dsa_sha384,

    /// Use `.dsa_sha512` when a `std.crypto.tls.SignatureScheme` value is expected.
    dsa_sha512,
  };

  /// The `std.crypto.tls.NamedGroup` enum in `std.crypto.tls`.
  pub const NamedGroup = enum {

    /// Use `.secp256r1` when a `std.crypto.tls.NamedGroup` value is expected.
    secp256r1,

    /// Use `.secp384r1` when a `std.crypto.tls.NamedGroup` value is expected.
    secp384r1,

    /// Use `.secp521r1` when a `std.crypto.tls.NamedGroup` value is expected.
    secp521r1,

    /// Use `.x25519` when a `std.crypto.tls.NamedGroup` value is expected.
    x25519,

    /// Use `.x448` when a `std.crypto.tls.NamedGroup` value is expected.
    x448,

    /// Use `.ffdhe2048` when a `std.crypto.tls.NamedGroup` value is expected.
    ffdhe2048,

    /// Use `.ffdhe3072` when a `std.crypto.tls.NamedGroup` value is expected.
    ffdhe3072,

    /// Use `.ffdhe4096` when a `std.crypto.tls.NamedGroup` value is expected.
    ffdhe4096,

    /// Use `.ffdhe6144` when a `std.crypto.tls.NamedGroup` value is expected.
    ffdhe6144,

    /// Use `.ffdhe8192` when a `std.crypto.tls.NamedGroup` value is expected.
    ffdhe8192,

    /// Use `.secp256r1_ml_kem256` when a `std.crypto.tls.NamedGroup` value is expected.
    secp256r1_ml_kem256,

    /// Use `.x25519_ml_kem768` when a `std.crypto.tls.NamedGroup` value is expected.
    x25519_ml_kem768,
  };

  /// The `std.crypto.tls.PskKeyExchangeMode` enum in `std.crypto.tls`.
  pub const PskKeyExchangeMode = enum {

    /// Use `.psk_ke` when a `std.crypto.tls.PskKeyExchangeMode` value is expected.
    psk_ke,

    /// Use `.psk_dhe_ke` when a `std.crypto.tls.PskKeyExchangeMode` value is expected.
    psk_dhe_ke,
  };

  /// The `std.crypto.tls.CipherSuite` enum in `std.crypto.tls`.
  pub const CipherSuite = enum {

    /// Use `.RSA_WITH_AES_128_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    RSA_WITH_AES_128_CBC_SHA,

    /// Use `.DHE_RSA_WITH_AES_128_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_AES_128_CBC_SHA,

    /// Use `.RSA_WITH_AES_256_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    RSA_WITH_AES_256_CBC_SHA,

    /// Use `.DHE_RSA_WITH_AES_256_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_AES_256_CBC_SHA,

    /// Use `.RSA_WITH_AES_128_CBC_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    RSA_WITH_AES_128_CBC_SHA256,

    /// Use `.RSA_WITH_AES_256_CBC_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    RSA_WITH_AES_256_CBC_SHA256,

    /// Use `.DHE_RSA_WITH_AES_128_CBC_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_AES_128_CBC_SHA256,

    /// Use `.DHE_RSA_WITH_AES_256_CBC_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_AES_256_CBC_SHA256,

    /// Use `.RSA_WITH_AES_128_GCM_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    RSA_WITH_AES_128_GCM_SHA256,

    /// Use `.RSA_WITH_AES_256_GCM_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    RSA_WITH_AES_256_GCM_SHA384,

    /// Use `.DHE_RSA_WITH_AES_128_GCM_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_AES_128_GCM_SHA256,

    /// Use `.DHE_RSA_WITH_AES_256_GCM_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_AES_256_GCM_SHA384,

    /// Use `.EMPTY_RENEGOTIATION_INFO_SCSV` when a `std.crypto.tls.CipherSuite` value is expected.
    EMPTY_RENEGOTIATION_INFO_SCSV,

    /// Use `.AES_128_GCM_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    AES_128_GCM_SHA256,

    /// Use `.AES_256_GCM_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    AES_256_GCM_SHA384,

    /// Use `.CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    CHACHA20_POLY1305_SHA256,

    /// Use `.AES_128_CCM_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    AES_128_CCM_SHA256,

    /// Use `.AES_128_CCM_8_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    AES_128_CCM_8_SHA256,

    /// Use `.AEGIS_256_SHA512` when a `std.crypto.tls.CipherSuite` value is expected.
    AEGIS_256_SHA512,

    /// Use `.AEGIS_128L_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    AEGIS_128L_SHA256,

    /// Use `.ECDHE_ECDSA_WITH_AES_128_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_AES_128_CBC_SHA,

    /// Use `.ECDHE_ECDSA_WITH_AES_256_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_AES_256_CBC_SHA,

    /// Use `.ECDHE_RSA_WITH_AES_128_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_AES_128_CBC_SHA,

    /// Use `.ECDHE_RSA_WITH_AES_256_CBC_SHA` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_AES_256_CBC_SHA,

    /// Use `.ECDHE_ECDSA_WITH_AES_128_CBC_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_AES_128_CBC_SHA256,

    /// Use `.ECDHE_ECDSA_WITH_AES_256_CBC_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_AES_256_CBC_SHA384,

    /// Use `.ECDHE_RSA_WITH_AES_128_CBC_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_AES_128_CBC_SHA256,

    /// Use `.ECDHE_RSA_WITH_AES_256_CBC_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_AES_256_CBC_SHA384,

    /// Use `.ECDHE_ECDSA_WITH_AES_128_GCM_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_AES_128_GCM_SHA256,

    /// Use `.ECDHE_ECDSA_WITH_AES_256_GCM_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,

    /// Use `.ECDHE_RSA_WITH_AES_128_GCM_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_AES_128_GCM_SHA256,

    /// Use `.ECDHE_RSA_WITH_AES_256_GCM_SHA384` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_AES_256_GCM_SHA384,

    /// Use `.ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256,

    /// Use `.ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256,

    /// Use `.DHE_RSA_WITH_CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.CipherSuite` value is expected.
    DHE_RSA_WITH_CHACHA20_POLY1305_SHA256,

    /// The `std.crypto.tls.CipherSuite.With` enum in `std.crypto.tls.CipherSuite`.
    pub const With = enum {

      /// Use `.AES_128_CBC_SHA` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_128_CBC_SHA,

      /// Use `.AES_256_CBC_SHA` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_256_CBC_SHA,

      /// Use `.AES_128_CBC_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_128_CBC_SHA256,

      /// Use `.AES_256_CBC_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_256_CBC_SHA256,

      /// Use `.AES_256_CBC_SHA384` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_256_CBC_SHA384,

      /// Use `.AES_128_GCM_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_128_GCM_SHA256,

      /// Use `.AES_256_GCM_SHA384` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_256_GCM_SHA384,

      /// Use `.CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      CHACHA20_POLY1305_SHA256,

      /// Use `.AES_128_CCM_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_128_CCM_SHA256,

      /// Use `.AES_128_CCM_8_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AES_128_CCM_8_SHA256,

      /// Use `.AEGIS_256_SHA512` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AEGIS_256_SHA512,

      /// Use `.AEGIS_128L_SHA256` when a `std.crypto.tls.CipherSuite.With` value is expected.
      AEGIS_128L_SHA256,
    };

    /// Call `std.crypto.tls.CipherSuite.with(cipher_suite: CipherSuite)`. The result type is `With`.
    pub fn with(cipher_suite: CipherSuite) With { unreachable; }
  };

  /// The `std.crypto.tls.CompressionMethod` enum in `std.crypto.tls`.
  pub const CompressionMethod = enum {

    /// Use `.null` when a `std.crypto.tls.CompressionMethod` value is expected.
    null,
  };

  /// The `std.crypto.tls.CertificateType` enum in `std.crypto.tls`.
  pub const CertificateType = enum {

    /// Use `.X509` when a `std.crypto.tls.CertificateType` value is expected.
    X509,

    /// Use `.RawPublicKey` when a `std.crypto.tls.CertificateType` value is expected.
    RawPublicKey,
  };

  /// The `std.crypto.tls.KeyUpdateRequest` enum in `std.crypto.tls`.
  pub const KeyUpdateRequest = enum {

    /// Use `.update_not_requested` when a `std.crypto.tls.KeyUpdateRequest` value is expected.
    update_not_requested,

    /// Use `.update_requested` when a `std.crypto.tls.KeyUpdateRequest` value is expected.
    update_requested,
  };

  /// The `std.crypto.tls.ChangeCipherSpecType` enum in `std.crypto.tls`.
  pub const ChangeCipherSpecType = enum {

    /// Use `.change_cipher_spec` when a `std.crypto.tls.ChangeCipherSpecType` value is expected.
    change_cipher_spec,
  };

  /// Call `std.crypto.tls.HandshakeCipherT(comptime AeadType: type, comptime HashType: type, comptime explicit_iv_length: comptime_int)`. The result type is `type`.
  pub fn HandshakeCipherT(comptime AeadType: type, comptime HashType: type, comptime explicit_iv_length: comptime_int) type { unreachable; }

  /// The `std.crypto.tls.HandshakeCipher` union in `std.crypto.tls`.
  pub const HandshakeCipher = union {

    /// Use `.AES_128_GCM_SHA256` when a `std.crypto.tls.HandshakeCipher` value is expected.
    AES_128_GCM_SHA256,

    /// Use `.AES_256_GCM_SHA384` when a `std.crypto.tls.HandshakeCipher` value is expected.
    AES_256_GCM_SHA384,

    /// Use `.CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.HandshakeCipher` value is expected.
    CHACHA20_POLY1305_SHA256,

    /// Use `.AEGIS_256_SHA512` when a `std.crypto.tls.HandshakeCipher` value is expected.
    AEGIS_256_SHA512,

    /// Use `.AEGIS_128L_SHA256` when a `std.crypto.tls.HandshakeCipher` value is expected.
    AEGIS_128L_SHA256,
  };

  /// Call `std.crypto.tls.ApplicationCipherT(comptime AeadType: type, comptime HashType: type, comptime explicit_iv_length: comptime_int)`. The result type is `type`.
  pub fn ApplicationCipherT(comptime AeadType: type, comptime HashType: type, comptime explicit_iv_length: comptime_int) type { unreachable; }

  /// Encryption parameters for application traffic.
  pub const ApplicationCipher = union {

    /// Use `.AES_128_GCM_SHA256` when a `std.crypto.tls.ApplicationCipher` value is expected.
    AES_128_GCM_SHA256,

    /// Use `.AES_256_GCM_SHA384` when a `std.crypto.tls.ApplicationCipher` value is expected.
    AES_256_GCM_SHA384,

    /// Use `.CHACHA20_POLY1305_SHA256` when a `std.crypto.tls.ApplicationCipher` value is expected.
    CHACHA20_POLY1305_SHA256,

    /// Use `.AEGIS_256_SHA512` when a `std.crypto.tls.ApplicationCipher` value is expected.
    AEGIS_256_SHA512,

    /// Use `.AEGIS_128L_SHA256` when a `std.crypto.tls.ApplicationCipher` value is expected.
    AEGIS_128L_SHA256,
  };

  /// Call `std.crypto.tls.hmacExpandLabel(comptime Hmac: type, secret: []const u8, label_then_seed: []const []const u8, comptime len: usize)`. The result type is `[len]u8`.
  pub fn hmacExpandLabel(comptime Hmac: type, secret: []const u8, label_then_seed: []const []const u8, comptime len: usize) [len]u8 { unreachable; }

  /// Call `std.crypto.tls.hkdfExpandLabel(comptime Hkdf: type, key: [Hkdf.prk_length]u8, label: []const u8, context: []const u8, comptime len: usize)`. The result type is `[len]u8`.
  pub fn hkdfExpandLabel(comptime Hkdf: type, key: [Hkdf.prk_length]u8, label: []const u8, context: []const u8, comptime len: usize) [len]u8 { unreachable; }

  /// Call `std.crypto.tls.emptyHash(comptime Hash: type)`. The result type is `[Hash.digest_length]u8`.
  pub fn emptyHash(comptime Hash: type) [Hash.digest_length]u8 { unreachable; }

  /// Call `std.crypto.tls.hmac(comptime Hmac: type, message: []const u8, key: [Hmac.key_length]u8)`. The result type is `[Hmac.mac_length]u8`.
  pub fn hmac(comptime Hmac: type, message: []const u8, key: [Hmac.key_length]u8) [Hmac.mac_length]u8 { unreachable; }

  /// Call `std.crypto.tls.extension(et: ExtensionType, bytes: anytype)`. The result type is `[2 + 2 + bytes.len]u8`.
  pub fn extension(et: ExtensionType, bytes: anytype) [2 + 2 + bytes.len]u8 { unreachable; }

  /// Call `std.crypto.tls.array(comptime Len: type, comptime Elem: type, elems: anytype)`. The result type is `[@divExact(@bitSizeOf(Len), 8) + @divExact(@bitSizeOf(Elem), 8) * elems.len]u8`.
  pub fn array(comptime Len: type, comptime Elem: type, elems: anytype) [@divExact(@bitSizeOf(Len), 8) + @divExact(@bitSizeOf(Elem), 8) * elems.len]u8 { unreachable; }

  /// Call `std.crypto.tls.int(comptime Int: type, val: Int)`. The result type is `[@divExact(@bitSizeOf(Int), 8)]u8`.
  pub fn int(comptime Int: type, val: Int) [@divExact(@bitSizeOf(Int), 8)]u8 { unreachable; }

  /// An abstraction to ensure that protocol-parsing code does not perform an
  /// out-of-bounds read.
  pub const Decoder = struct {

    /// Field of `std.crypto.tls.Decoder` with type `[]u8`.
    buf: []u8,

    /// Points to the next byte in buffer that will be decoded.
    idx: usize,

    /// Up to this point in `buf` we have already checked that `cap` is greater than it.
    our_end: usize,

    /// Beyond this point in `buf` is extra tag-along bytes beyond the amount we
    /// requested with `readAtLeast`.
    their_end: usize,

    /// Points to the end within buffer that has been filled. Beyond this point
    /// in buf is undefined bytes.
    cap: usize,

    /// Debug helper to prevent illegal calls to read functions.
    disable_reads: bool,

    /// Call `std.crypto.tls.Decoder.fromTheirSlice(buf: []u8)`. The result type is `Decoder`.
    pub fn fromTheirSlice(buf: []u8) Decoder { unreachable; }

    /// Use this function to increase `their_end`.
    pub fn readAtLeast(d: *Decoder, stream: *std.Io.Reader, their_amt: usize) !void { unreachable; }

    /// Same as `readAtLeast` but also increases `our_end` by exactly `our_amt`.
    /// Use when `our_amt` is calculated by us, not by them.
    pub fn readAtLeastOurAmt(d: *Decoder, stream: *std.Io.Reader, our_amt: usize) !void { unreachable; }

    /// Use this function to increase `our_end`.
    /// This should always be called with an amount provided by us, not them.
    pub fn ensure(d: *Decoder, amt: usize) !void { unreachable; }

    /// Use this function to increase `idx`.
    pub fn decode(d: *Decoder, comptime T: type) T { unreachable; }

    /// Use this function to increase `idx`.
    pub fn array(d: *Decoder, comptime len: usize) *[len]u8 { unreachable; }

    /// Use this function to increase `idx`.
    pub fn slice(d: *Decoder, len: usize) []u8 { unreachable; }

    /// Use this function to increase `idx`.
    pub fn skip(d: *Decoder, amt: usize) void { unreachable; }

    /// Call `std.crypto.tls.Decoder.eof(d: Decoder)`. The result type is `bool`.
    pub fn eof(d: Decoder) bool { unreachable; }

    /// Provide the length they claim, and receive a sub-decoder specific to that slice.
    /// The parent decoder is advanced to the end.
    pub fn sub(d: *Decoder, their_len: usize) !Decoder { unreachable; }

    /// Call `std.crypto.tls.Decoder.rest(d: Decoder)`. The result type is `[]u8`.
    pub fn rest(d: Decoder) []u8 { unreachable; }
  };
};
