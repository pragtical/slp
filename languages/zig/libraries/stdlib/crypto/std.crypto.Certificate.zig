const std = @import("std");

/// Access `std.crypto.Certificate` after `const std = @import("std");`.
pub const Certificate = struct {

  /// Use `std.crypto.Certificate.Chain` from `std.crypto.Certificate`. See `Certificate.zig` for the target-specific definition.
  pub const Chain = undefined;

  /// Use `std.crypto.Certificate.Version` from `std.crypto.Certificate`. Defined as `enum { v1, v2, v3 }`.
  pub const Version = enum { v1, v2, v3 };

  /// The `std.crypto.Certificate.Algorithm` enum in `std.crypto.Certificate`.
  pub const Algorithm = enum {

    /// Use `.sha1WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    sha1WithRSAEncryption,

    /// Use `.sha224WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    sha224WithRSAEncryption,

    /// Use `.sha256WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    sha256WithRSAEncryption,

    /// Use `.sha384WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    sha384WithRSAEncryption,

    /// Use `.sha512WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    sha512WithRSAEncryption,

    /// Use `.ecdsa_with_SHA224` when a `std.crypto.Certificate.Algorithm` value is expected.
    ecdsa_with_SHA224,

    /// Use `.ecdsa_with_SHA256` when a `std.crypto.Certificate.Algorithm` value is expected.
    ecdsa_with_SHA256,

    /// Use `.ecdsa_with_SHA384` when a `std.crypto.Certificate.Algorithm` value is expected.
    ecdsa_with_SHA384,

    /// Use `.ecdsa_with_SHA512` when a `std.crypto.Certificate.Algorithm` value is expected.
    ecdsa_with_SHA512,

    /// Use `.md2WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    md2WithRSAEncryption,

    /// Use `.md5WithRSAEncryption` when a `std.crypto.Certificate.Algorithm` value is expected.
    md5WithRSAEncryption,

    /// Use `.curveEd25519` when a `std.crypto.Certificate.Algorithm` value is expected.
    curveEd25519,

    /// Use `std.crypto.Certificate.Algorithm.map` from `std.crypto.Certificate.Algorithm`. See `Certificate.zig` for the target-specific definition.
    pub const map = undefined;

    /// Call `std.crypto.Certificate.Algorithm.Hash(comptime algorithm: Algorithm)`. The result type is `type`.
    pub fn Hash(comptime algorithm: Algorithm) type { unreachable; }
  };

  /// The `std.crypto.Certificate.AlgorithmCategory` enum in `std.crypto.Certificate`.
  pub const AlgorithmCategory = enum {

    /// Use `.rsaEncryption` when a `std.crypto.Certificate.AlgorithmCategory` value is expected.
    rsaEncryption,

    /// Use `.rsassa_pss` when a `std.crypto.Certificate.AlgorithmCategory` value is expected.
    rsassa_pss,

    /// Use `.X9_62_id_ecPublicKey` when a `std.crypto.Certificate.AlgorithmCategory` value is expected.
    X9_62_id_ecPublicKey,

    /// Use `.curveEd25519` when a `std.crypto.Certificate.AlgorithmCategory` value is expected.
    curveEd25519,

    /// Use `std.crypto.Certificate.AlgorithmCategory.map` from `std.crypto.Certificate.AlgorithmCategory`. See `Certificate.zig` for the target-specific definition.
    pub const map = undefined;
  };

  /// The `std.crypto.Certificate.Attribute` enum in `std.crypto.Certificate`.
  pub const Attribute = enum {

    /// Use `.commonName` when a `std.crypto.Certificate.Attribute` value is expected.
    commonName,

    /// Use `.serialNumber` when a `std.crypto.Certificate.Attribute` value is expected.
    serialNumber,

    /// Use `.countryName` when a `std.crypto.Certificate.Attribute` value is expected.
    countryName,

    /// Use `.localityName` when a `std.crypto.Certificate.Attribute` value is expected.
    localityName,

    /// Use `.stateOrProvinceName` when a `std.crypto.Certificate.Attribute` value is expected.
    stateOrProvinceName,

    /// Use `.streetAddress` when a `std.crypto.Certificate.Attribute` value is expected.
    streetAddress,

    /// Use `.organizationName` when a `std.crypto.Certificate.Attribute` value is expected.
    organizationName,

    /// Use `.organizationalUnitName` when a `std.crypto.Certificate.Attribute` value is expected.
    organizationalUnitName,

    /// Use `.postalCode` when a `std.crypto.Certificate.Attribute` value is expected.
    postalCode,

    /// Use `.organizationIdentifier` when a `std.crypto.Certificate.Attribute` value is expected.
    organizationIdentifier,

    /// Use `.pkcs9_emailAddress` when a `std.crypto.Certificate.Attribute` value is expected.
    pkcs9_emailAddress,

    /// Use `.domainComponent` when a `std.crypto.Certificate.Attribute` value is expected.
    domainComponent,

    /// Use `std.crypto.Certificate.Attribute.map` from `std.crypto.Certificate.Attribute`. See `Certificate.zig` for the target-specific definition.
    pub const map = undefined;
  };

  /// The `std.crypto.Certificate.NamedCurve` enum in `std.crypto.Certificate`.
  pub const NamedCurve = enum {

    /// Use `.secp384r1` when a `std.crypto.Certificate.NamedCurve` value is expected.
    secp384r1,

    /// Use `.secp521r1` when a `std.crypto.Certificate.NamedCurve` value is expected.
    secp521r1,

    /// Use `.X9_62_prime256v1` when a `std.crypto.Certificate.NamedCurve` value is expected.
    X9_62_prime256v1,

    /// Use `std.crypto.Certificate.NamedCurve.map` from `std.crypto.Certificate.NamedCurve`. See `Certificate.zig` for the target-specific definition.
    pub const map = undefined;

    /// Call `std.crypto.Certificate.NamedCurve.Curve(comptime curve: NamedCurve)`. The result type is `type`.
    pub fn Curve(comptime curve: NamedCurve) type { unreachable; }
  };

  /// The `std.crypto.Certificate.ExtensionId` enum in `std.crypto.Certificate`.
  pub const ExtensionId = enum {

    /// Use `.subject_key_identifier` when a `std.crypto.Certificate.ExtensionId` value is expected.
    subject_key_identifier,

    /// Use `.key_usage` when a `std.crypto.Certificate.ExtensionId` value is expected.
    key_usage,

    /// Use `.private_key_usage_period` when a `std.crypto.Certificate.ExtensionId` value is expected.
    private_key_usage_period,

    /// Use `.subject_alt_name` when a `std.crypto.Certificate.ExtensionId` value is expected.
    subject_alt_name,

    /// Use `.issuer_alt_name` when a `std.crypto.Certificate.ExtensionId` value is expected.
    issuer_alt_name,

    /// Use `.basic_constraints` when a `std.crypto.Certificate.ExtensionId` value is expected.
    basic_constraints,

    /// Use `.crl_number` when a `std.crypto.Certificate.ExtensionId` value is expected.
    crl_number,

    /// Use `.certificate_policies` when a `std.crypto.Certificate.ExtensionId` value is expected.
    certificate_policies,

    /// Use `.authority_key_identifier` when a `std.crypto.Certificate.ExtensionId` value is expected.
    authority_key_identifier,

    /// Use `.msCertsrvCAVersion` when a `std.crypto.Certificate.ExtensionId` value is expected.
    msCertsrvCAVersion,

    /// Use `.commonName` when a `std.crypto.Certificate.ExtensionId` value is expected.
    commonName,

    /// Use `.ext_key_usage` when a `std.crypto.Certificate.ExtensionId` value is expected.
    ext_key_usage,

    /// Use `.crl_distribution_points` when a `std.crypto.Certificate.ExtensionId` value is expected.
    crl_distribution_points,

    /// Use `.info_access` when a `std.crypto.Certificate.ExtensionId` value is expected.
    info_access,

    /// Use `.entrustVersInfo` when a `std.crypto.Certificate.ExtensionId` value is expected.
    entrustVersInfo,

    /// Use `.enroll_certtype` when a `std.crypto.Certificate.ExtensionId` value is expected.
    enroll_certtype,

    /// Use `.pe_logotype` when a `std.crypto.Certificate.ExtensionId` value is expected.
    pe_logotype,

    /// Use `.netscape_cert_type` when a `std.crypto.Certificate.ExtensionId` value is expected.
    netscape_cert_type,

    /// Use `.netscape_comment` when a `std.crypto.Certificate.ExtensionId` value is expected.
    netscape_comment,

    /// Use `std.crypto.Certificate.ExtensionId.map` from `std.crypto.Certificate.ExtensionId`. See `Certificate.zig` for the target-specific definition.
    pub const map = undefined;
  };

  /// The `std.crypto.Certificate.GeneralNameTag` enum in `std.crypto.Certificate`.
  pub const GeneralNameTag = enum {

    /// Use `.otherName` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    otherName,

    /// Use `.rfc822Name` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    rfc822Name,

    /// Use `.dNSName` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    dNSName,

    /// Use `.x400Address` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    x400Address,

    /// Use `.directoryName` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    directoryName,

    /// Use `.ediPartyName` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    ediPartyName,

    /// Use `.uniformResourceIdentifier` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    uniformResourceIdentifier,

    /// Use `.iPAddress` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    iPAddress,

    /// Use `.registeredID` when a `std.crypto.Certificate.GeneralNameTag` value is expected.
    registeredID,
  };

  /// The `std.crypto.Certificate.Parsed` struct in `std.crypto.Certificate`.
  pub const Parsed = struct {

    /// Field of `std.crypto.Certificate.Parsed` with type `Certificate`.
    certificate: Certificate,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    issuer_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    subject_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    common_name_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    signature_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Algorithm`.
    signature_algorithm: Algorithm,

    /// Field of `std.crypto.Certificate.Parsed` with type `PubKeyAlgo`.
    pub_key_algo: PubKeyAlgo,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    pub_key_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    message_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Slice`.
    subject_alt_name_slice: Slice,

    /// Field of `std.crypto.Certificate.Parsed` with type `Validity`.
    validity: Validity,

    /// Field of `std.crypto.Certificate.Parsed` with type `Version`.
    version: Version,

    /// The `std.crypto.Certificate.Parsed.PubKeyAlgo` union in `std.crypto.Certificate.Parsed`.
    pub const PubKeyAlgo = union {

      /// Use `.rsaEncryption` when a `std.crypto.Certificate.Parsed.PubKeyAlgo` value is expected.
      rsaEncryption,

      /// Use `.rsassa_pss` when a `std.crypto.Certificate.Parsed.PubKeyAlgo` value is expected.
      rsassa_pss,

      /// Use `.X9_62_id_ecPublicKey` when a `std.crypto.Certificate.Parsed.PubKeyAlgo` value is expected.
      X9_62_id_ecPublicKey,

      /// Use `.curveEd25519` when a `std.crypto.Certificate.Parsed.PubKeyAlgo` value is expected.
      curveEd25519,
    };

    /// The `std.crypto.Certificate.Parsed.Validity` struct in `std.crypto.Certificate.Parsed`.
    pub const Validity = struct {

      /// Field of `std.crypto.Certificate.Parsed.Validity` with type `u64`.
      not_before: u64,

      /// Field of `std.crypto.Certificate.Parsed.Validity` with type `u64`.
      not_after: u64,
    };

    /// Use `std.crypto.Certificate.Parsed.Slice` from `std.crypto.Certificate.Parsed`. Defined as `der.Element.Slice`.
    pub const Slice = der.Element.Slice;

    /// Call `std.crypto.Certificate.Parsed.slice(p: Parsed, s: Slice)`. The result type is `[]const u8`.
    pub fn slice(p: Parsed, s: Slice) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.issuer(p: Parsed)`. The result type is `[]const u8`.
    pub fn issuer(p: Parsed) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.subject(p: Parsed)`. The result type is `[]const u8`.
    pub fn subject(p: Parsed) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.commonName(p: Parsed)`. The result type is `[]const u8`.
    pub fn commonName(p: Parsed) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.signature(p: Parsed)`. The result type is `[]const u8`.
    pub fn signature(p: Parsed) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.pubKey(p: Parsed)`. The result type is `[]const u8`.
    pub fn pubKey(p: Parsed) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.message(p: Parsed)`. The result type is `[]const u8`.
    pub fn message(p: Parsed) []const u8 { unreachable; }

    /// Call `std.crypto.Certificate.Parsed.subjectAltName(p: Parsed)`. The result type is `[]const u8`.
    pub fn subjectAltName(p: Parsed) []const u8 { unreachable; }

    /// Use `std.crypto.Certificate.Parsed.VerifyError` from `std.crypto.Certificate.Parsed`. See `Certificate.zig` for the target-specific definition.
    pub const VerifyError = undefined;

    /// This function verifies:
    ///  * That the subject's issuer is indeed the provided issuer.
    ///  * The time validity of the subject.
    ///  * The signature.
    pub fn verify(parsed_subject: Parsed, parsed_issuer: Parsed, now_sec: i64) VerifyError!void { unreachable; }

    /// Use `std.crypto.Certificate.Parsed.VerifyHostNameError` from `std.crypto.Certificate.Parsed`. See `Certificate.zig` for the target-specific definition.
    pub const VerifyHostNameError = undefined;

    /// Call `std.crypto.Certificate.Parsed.verifyHostName(parsed_subject: Parsed, host_name: []const u8)`. The result type is `VerifyHostNameError!void`.
    pub fn verifyHostName(parsed_subject: Parsed, host_name: []const u8) VerifyHostNameError!void { unreachable; }
  };

  /// Use `std.crypto.Certificate.ParseError` from `std.crypto.Certificate`. Defined as `der.Element.ParseError || ParseVersionError || ParseTimeError || ParseEnumError || ParseBitStringError`.
  pub const ParseError = der.Element.ParseError || ParseVersionError || ParseTimeError || ParseEnumError || ParseBitStringError;

  /// Call `std.crypto.Certificate.parse(cert: Certificate)`. The result type is `ParseError!Parsed`.
  pub fn parse(cert: Certificate) ParseError!Parsed { unreachable; }

  /// Call `std.crypto.Certificate.verify(subject: Certificate, issuer: Certificate, now_sec: i64)`. The result type is `!void`.
  pub fn verify(subject: Certificate, issuer: Certificate, now_sec: i64) !void { unreachable; }

  /// Call `std.crypto.Certificate.contents(cert: Certificate, elem: der.Element)`. The result type is `[]const u8`.
  pub fn contents(cert: Certificate, elem: der.Element) []const u8 { unreachable; }

  /// Use `std.crypto.Certificate.ParseBitStringError` from `std.crypto.Certificate`. Defined as `error{ CertificateFieldHasWrongDataType, CertificateHasInvalidBitString }`.
  pub const ParseBitStringError = error{ CertificateFieldHasWrongDataType, CertificateHasInvalidBitString };

  /// Call `std.crypto.Certificate.parseBitString(cert: Certificate, elem: der.Element)`. The result type is `!der.Element.Slice`.
  pub fn parseBitString(cert: Certificate, elem: der.Element) !der.Element.Slice { unreachable; }

  /// Use `std.crypto.Certificate.ParseTimeError` from `std.crypto.Certificate`. Defined as `error{ CertificateTimeInvalid, CertificateFieldHasWrongDataType }`.
  pub const ParseTimeError = error{ CertificateTimeInvalid, CertificateFieldHasWrongDataType };

  /// Returns number of seconds since epoch.
  pub fn parseTime(cert: Certificate, elem: der.Element) ParseTimeError!u64 { unreachable; }

  /// Call `std.crypto.Certificate.parseTimeDigits(text: *const [2]u8, min: u8, max: u8)`. The result type is `!u8`.
  pub fn parseTimeDigits(text: *const [2]u8, min: u8, max: u8) !u8 { unreachable; }

  /// Call `std.crypto.Certificate.parseYear4(text: *const [4]u8)`. The result type is `!u16`.
  pub fn parseYear4(text: *const [4]u8) !u16 { unreachable; }

  /// Call `std.crypto.Certificate.parseAlgorithm(bytes: []const u8, element: der.Element)`. The result type is `ParseEnumError!Algorithm`.
  pub fn parseAlgorithm(bytes: []const u8, element: der.Element) ParseEnumError!Algorithm { unreachable; }

  /// Call `std.crypto.Certificate.parseAlgorithmCategory(bytes: []const u8, element: der.Element)`. The result type is `ParseEnumError!AlgorithmCategory`.
  pub fn parseAlgorithmCategory(bytes: []const u8, element: der.Element) ParseEnumError!AlgorithmCategory { unreachable; }

  /// Call `std.crypto.Certificate.parseAttribute(bytes: []const u8, element: der.Element)`. The result type is `ParseEnumError!Attribute`.
  pub fn parseAttribute(bytes: []const u8, element: der.Element) ParseEnumError!Attribute { unreachable; }

  /// Call `std.crypto.Certificate.parseNamedCurve(bytes: []const u8, element: der.Element)`. The result type is `ParseEnumError!NamedCurve`.
  pub fn parseNamedCurve(bytes: []const u8, element: der.Element) ParseEnumError!NamedCurve { unreachable; }

  /// Call `std.crypto.Certificate.parseExtensionId(bytes: []const u8, element: der.Element)`. The result type is `ParseEnumError!ExtensionId`.
  pub fn parseExtensionId(bytes: []const u8, element: der.Element) ParseEnumError!ExtensionId { unreachable; }

  /// Use `std.crypto.Certificate.ParseEnumError` from `std.crypto.Certificate`. Defined as `error{ CertificateFieldHasWrongDataType, CertificateHasUnrecognizedObjectId }`.
  pub const ParseEnumError = error{ CertificateFieldHasWrongDataType, CertificateHasUnrecognizedObjectId };

  /// Use `std.crypto.Certificate.ParseVersionError` from `std.crypto.Certificate`. Defined as `error{ UnsupportedCertificateVersion, CertificateFieldHasInvalidLength }`.
  pub const ParseVersionError = error{ UnsupportedCertificateVersion, CertificateFieldHasInvalidLength };

  /// Call `std.crypto.Certificate.parseVersion(bytes: []const u8, version_elem: der.Element)`. The result type is `ParseVersionError!Version`.
  pub fn parseVersion(bytes: []const u8, version_elem: der.Element) ParseVersionError!Version { unreachable; }

  /// The `std.crypto.Certificate.der` struct in `std.crypto.Certificate`.
  pub const der = struct {

    /// The `std.crypto.Certificate.der.Class` enum in `std.crypto.Certificate.der`.
    pub const Class = enum {

      /// Use `.universal` when a `std.crypto.Certificate.der.Class` value is expected.
      universal,

      /// Use `.application` when a `std.crypto.Certificate.der.Class` value is expected.
      application,

      /// Use `.context_specific` when a `std.crypto.Certificate.der.Class` value is expected.
      context_specific,

      /// Use `.private` when a `std.crypto.Certificate.der.Class` value is expected.
      private,
    };

    /// The `std.crypto.Certificate.der.PC` enum in `std.crypto.Certificate.der`.
    pub const PC = enum {

      /// Use `.primitive` when a `std.crypto.Certificate.der.PC` value is expected.
      primitive,

      /// Use `.constructed` when a `std.crypto.Certificate.der.PC` value is expected.
      constructed,
    };

    /// The `std.crypto.Certificate.der.Identifier` struct in `std.crypto.Certificate.der`.
    pub const Identifier = struct {

      /// Field of `std.crypto.Certificate.der.Identifier` with type `Tag`.
      tag: Tag,

      /// Field of `std.crypto.Certificate.der.Identifier` with type `PC`.
      pc: PC,

      /// Field of `std.crypto.Certificate.der.Identifier` with type `Class`.
      class: Class,
    };

    /// The `std.crypto.Certificate.der.Tag` enum in `std.crypto.Certificate.der`.
    pub const Tag = enum {

      /// Use `.boolean` when a `std.crypto.Certificate.der.Tag` value is expected.
      boolean,

      /// Use `.integer` when a `std.crypto.Certificate.der.Tag` value is expected.
      integer,

      /// Use `.bitstring` when a `std.crypto.Certificate.der.Tag` value is expected.
      bitstring,

      /// Use `.octetstring` when a `std.crypto.Certificate.der.Tag` value is expected.
      octetstring,

      /// Use `.null` when a `std.crypto.Certificate.der.Tag` value is expected.
      null,

      /// Use `.object_identifier` when a `std.crypto.Certificate.der.Tag` value is expected.
      object_identifier,

      /// Use `.sequence` when a `std.crypto.Certificate.der.Tag` value is expected.
      sequence,

      /// Use `.set` when a `std.crypto.Certificate.der.Tag` value is expected.
      set,

      /// Use `.utc_time` when a `std.crypto.Certificate.der.Tag` value is expected.
      utc_time,

      /// Use `.generalized_time` when a `std.crypto.Certificate.der.Tag` value is expected.
      generalized_time,
    };

    /// The `std.crypto.Certificate.der.Element` struct in `std.crypto.Certificate.der`.
    pub const Element = struct {

      /// Field of `std.crypto.Certificate.der.Element` with type `Identifier`.
      identifier: Identifier,

      /// Field of `std.crypto.Certificate.der.Element` with type `Slice`.
      slice: Slice,

      /// The `std.crypto.Certificate.der.Element.Slice` struct in `std.crypto.Certificate.der.Element`.
      pub const Slice = struct {

        /// Field of `std.crypto.Certificate.der.Element.Slice` with type `u32`.
        start: u32,

        /// Field of `std.crypto.Certificate.der.Element.Slice` with type `u32`.
        end: u32,

        /// Use `std.crypto.Certificate.der.Element.Slice.empty` from `std.crypto.Certificate.der.Element.Slice`. Defined as `.{ .start = 0, .end = 0 }`.
        pub const empty: Slice = .{ .start = 0, .end = 0 };
      };

      /// Use `std.crypto.Certificate.der.Element.ParseError` from `std.crypto.Certificate.der.Element`. Defined as `error{CertificateFieldHasInvalidLength}`.
      pub const ParseError = error{CertificateFieldHasInvalidLength};

      /// Call `std.crypto.Certificate.der.Element.parse(bytes: []const u8, index: u32)`. The result type is `Element.ParseError!Element`.
      pub fn parse(bytes: []const u8, index: u32) Element.ParseError!Element { unreachable; }
    };
  };

  /// The `std.crypto.Certificate.rsa` struct in `std.crypto.Certificate`.
  pub const rsa = struct {

    /// RFC 3447 8.1 RSASSA-PSS
    pub const PSSSignature = struct {

      /// Call `std.crypto.Certificate.rsa.PSSSignature.fromBytes(comptime modulus_len: usize, msg: []const u8)`. The result type is `[modulus_len]u8`.
      pub fn fromBytes(comptime modulus_len: usize, msg: []const u8) [modulus_len]u8 { unreachable; }

      /// Use `std.crypto.Certificate.rsa.PSSSignature.VerifyError` from `std.crypto.Certificate.rsa.PSSSignature`. Defined as `EncryptError || error{InvalidSignature}`.
      pub const VerifyError = EncryptError || error{InvalidSignature};

      /// Call `std.crypto.Certificate.rsa.PSSSignature.verify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const u8, public_key: PublicKey, comptime Hash: type)`. The result type is `VerifyError!void`.
      pub fn verify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const u8, public_key: PublicKey, comptime Hash: type) VerifyError!void { unreachable; }

      /// Call `std.crypto.Certificate.rsa.PSSSignature.concatVerify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const []const u8, public_key: PublicKey, comptime Hash: type)`. The result type is `VerifyError!void`.
      pub fn concatVerify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const []const u8, public_key: PublicKey, comptime Hash: type) VerifyError!void { unreachable; }
    };

    /// RFC 3447 8.2 RSASSA-PKCS1-v1_5
    pub const PKCS1v1_5Signature = struct {

      /// Call `std.crypto.Certificate.rsa.PKCS1v1_5Signature.fromBytes(comptime modulus_len: usize, msg: []const u8)`. The result type is `[modulus_len]u8`.
      pub fn fromBytes(comptime modulus_len: usize, msg: []const u8) [modulus_len]u8 { unreachable; }

      /// Use `std.crypto.Certificate.rsa.PKCS1v1_5Signature.VerifyError` from `std.crypto.Certificate.rsa.PKCS1v1_5Signature`. Defined as `EncryptError || error{InvalidSignature}`.
      pub const VerifyError = EncryptError || error{InvalidSignature};

      /// Call `std.crypto.Certificate.rsa.PKCS1v1_5Signature.verify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const u8, public_key: PublicKey, comptime Hash: type)`. The result type is `VerifyError!void`.
      pub fn verify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const u8, public_key: PublicKey, comptime Hash: type) VerifyError!void { unreachable; }

      /// Call `std.crypto.Certificate.rsa.PKCS1v1_5Signature.concatVerify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const []const u8, public_key: PublicKey, comptime Hash: type)`. The result type is `VerifyError!void`.
      pub fn concatVerify(comptime modulus_len: usize, sig: *const [modulus_len]u8, msg: []const []const u8, public_key: PublicKey, comptime Hash: type) VerifyError!void { unreachable; }
    };

    /// The `std.crypto.Certificate.rsa.PublicKey` struct in `std.crypto.Certificate.rsa`.
    pub const PublicKey = struct {

      /// Field of `std.crypto.Certificate.rsa.PublicKey` with type `Modulus`.
      n: Modulus,

      /// Field of `std.crypto.Certificate.rsa.PublicKey` with type `Fe`.
      e: Fe,

      /// Use `std.crypto.Certificate.rsa.PublicKey.FromBytesError` from `std.crypto.Certificate.rsa.PublicKey`. Defined as `error{CertificatePublicKeyInvalid}`.
      pub const FromBytesError = error{CertificatePublicKeyInvalid};

      /// Call `std.crypto.Certificate.rsa.PublicKey.fromBytes(pub_bytes: []const u8, modulus_bytes: []const u8)`. The result type is `FromBytesError!PublicKey`.
      pub fn fromBytes(pub_bytes: []const u8, modulus_bytes: []const u8) FromBytesError!PublicKey { unreachable; }

      /// Use `std.crypto.Certificate.rsa.PublicKey.ParseDerError` from `std.crypto.Certificate.rsa.PublicKey`. Defined as `der.Element.ParseError || error{CertificateFieldHasWrongDataType}`.
      pub const ParseDerError = der.Element.ParseError || error{CertificateFieldHasWrongDataType};

      /// Call `std.crypto.Certificate.rsa.PublicKey.parseDer(pub_key: []const u8)`. The result type is `ParseDerError!struct { modulus: []const u8, exponent: []const u8 }`.
      pub fn parseDer(pub_key: []const u8) ParseDerError!struct { modulus: []const u8, exponent: []const u8 } { unreachable; }
    };
  };
};
