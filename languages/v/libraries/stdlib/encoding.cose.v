// CBOR Object Signing and Encryption — pure-V implementation of the signing and MAC subset of [RFC 9052][rfc9052] and [RFC 9053][rfc9053].
module cose

  // COSE_Mac   — RFC 9052 §6
  pub const tag_mac

  // COSE_Mac0  — RFC 9052 §6.2
  pub const tag_mac0

  // CBOR tag numbers identifying COSE message types. A COSE message MAY be
  // emitted untagged (the recipient already knows the structure) or tagged
  // with one of these values to make the message self-describing.
  // COSE_Sign  — RFC 9052 §4
  pub const tag_sign

  // COSE_Sign1 — RFC 9052 §4.2
  pub const tag_sign1

  // Algorithm is a COSE algorithm identifier as registered in the IANA
  // "COSE Algorithms" registry. Values match the integer codes defined by
  // RFC 9053.
  pub enum Algorithm

  // Curve identifies an elliptic curve used by EC2 or OKP keys (label
  // -1 of the type-specific parameters). Only the curves actually used
  // by this module's algorithms are listed; others can still be parsed
  // but are reported as unsupported when a key is converted to a
  // signer/verifier.
  pub enum Curve

  // KeyOp restricts the operations a key may be used for (label 4).
  // Values match the IANA "COSE Key Operation Values" registry.
  pub enum KeyOp

  // KeyType identifies the cryptographic family of a COSE_Key (label 1).
  // Values match the IANA "COSE Key Types" registry.
  pub enum KeyType

  // is_mac reports whether the algorithm is a MAC algorithm (used with
  // COSE_Mac and COSE_Mac0).
  pub fn (s Algorithm) is_mac() bool

  // is_signature reports whether the algorithm is a signature algorithm
  // (used with COSE_Sign and COSE_Sign1).
  pub fn (s Algorithm) is_signature() bool

  // name returns the IANA registered name of the algorithm (e.g. "ES256").
  // Useful for error messages and logging; the wire format always uses the
  // integer code.
  pub fn (s Algorithm) name() string

  // msg formats an AlgorithmMismatch for `IError.msg()`.
  pub fn (s AlgorithmMismatch) msg() string

  // encode_map returns the canonical CBOR encoding of the Headers as a
  // CBOR map (definite length, sorted keys per RFC 8949 §4.2.1). This is
  // the form used inside both the protected bstr wrapper and the
  // unprotected slot.
  pub fn (s Headers) encode_map() ![]u8

  // encode_protected returns the bstr-wrapped canonical CBOR encoding of
  // the protected headers, as used in the wire message (a CBOR byte string
  // containing either an empty buffer or the CBOR map). RFC 9052 §3:
  // "the empty map is encoded as a zero-length string rather than as a
  // h'A0'".
  pub fn (s Headers) encode_protected() ![]u8

  // is_empty reports whether the Headers contains no parameters at all.
  // An empty *protected* Headers serialises to a zero-length bstr (`0x40`)
  // per RFC 9052 §3.
  pub fn (s Headers) is_empty() bool

  // to_value returns the Headers as a `cbor.Value` (always a `Map`),
  // suitable for embedding in another CBOR structure via
  // `Packer.pack_value`. Pair order is the same as on the wire after
  // canonical sorting (the Packer sorts when `canonical = true`).
  pub fn (s Headers) to_value() cbor.Value

  // encode returns the canonical CBOR encoding of the COSE_Key.
  pub fn (s Key) encode() ![]u8

  // compute computes the MAC tag and stores it in `tag`.
  pub fn (s Mac0Message) compute(key Key, payload []u8, external_aad []u8) !

  // encode serialises the message. When `tagged` is true the output is
  // wrapped in CBOR tag 17 (RFC 9052 §2).
  //
  // For a message that came from `decode`, the protected bucket is
  // written back exactly as it was received rather than re-serialised, so
  // the bytes under the MAC tag survive a decode/encode cycle. Every
  // other part of the message is re-encoded canonically. Mutating `protected`
  // on a decoded message is rejected until `compute()` replaces the stale bytes.
  pub fn (s Mac0Message) encode(tagged bool) ![]u8

  // verify recomputes the MAC tag and checks it against the stored one.
  pub fn (s Mac0Message) verify(key Key, payload []u8, external_aad []u8) !

  // encode serialises the MacMessage. When `tagged` is true the output
  // is wrapped in CBOR tag 97.
  //
  // For a message that came from `decode`, the protected bucket is
  // written back exactly as it was received rather than re-serialised, so
  // the bytes under the MAC tag survive a decode/encode cycle. Every
  // other part of the message is re-encoded canonically. Mutating a decoded
  // protected view is rejected until the message is produced again by `mac()`.
  pub fn (s MacMessage) encode(tagged bool) ![]u8

  // msg formats a MalformedMessage for `IError.msg()`.
  pub fn (s MalformedMessage) msg() string

  // encode serialises the message. When `tagged` is true the output is
  // wrapped in CBOR tag 18 (RFC 9052 §2).
  //
  // For a message that came from `decode`, the protected bucket is
  // written back exactly as it was received rather than re-serialised, so
  // the bytes under the signature survive a decode/encode cycle. Every
  // other part of the message is re-encoded canonically. Mutating `protected`
  // on a decoded message is rejected until `sign()` replaces the stale bytes.
  pub fn (s Sign1Message) encode(tagged bool) ![]u8

  // sign computes the signature over the Sig_structure built from the
  // message's protected headers and the supplied payload. The result is
  // stored in `signature`. The message itself isn't mutated outside of
  // the signature; the caller is expected to have set the algorithm in
  // `protected` before calling.
  pub fn (s Sign1Message) sign(key Key, payload []u8, external_aad []u8) !

  // verify recomputes the Sig_structure from the message's protected
  // headers and the supplied payload, then checks the signature. An
  // algorithm in the unprotected bucket is accepted only when the key's
  // `alg` constraint binds it to the same value.
  pub fn (s Sign1Message) verify(key Key, payload []u8, external_aad []u8) !

  // encode serialises the SignMessage. When `tagged` is true the output
  // is wrapped in CBOR tag 98.
  //
  // For a message that came from `decode`, the protected bucket is
  // written back exactly as it was received rather than re-serialised, so
  // the bytes under the signature survive a decode/encode cycle. Every
  // other part of the message is re-encoded canonically. Mutating a decoded
  // protected view is rejected until the message is produced again by `sign()`.
  pub fn (s SignMessage) encode(tagged bool) ![]u8

  // verify checks the signature at `signer_index` of the message against
  // `key`. By default the payload is taken from `m.payload`; pass
  // `opts.detached_payload` for the detached case. An algorithm in the
  // unprotected signer bucket is accepted only when bound by `key.alg`.
  pub fn (s SignMessage) verify(signer_index int, key Key, opts VerifySignOptions) !

  // msg formats an UnsupportedAlgorithm for `IError.msg()`.
  pub fn (s UnsupportedAlgorithm) msg() string

  // msg formats a VerificationFailed for `IError.msg()`.
  pub fn (s VerificationFailed) msg() string

  // Key.decode parses a CBOR-encoded COSE_Key.
  pub fn Key.decode(data []u8) !Key

  // Key.ec2_private builds an EC2 private key from raw coordinates and
  // scalar. `x` and `y` are the public point components (big-endian, no
  // leading 0x00 padding required), `d` is the private scalar.
  pub fn Key.ec2_private(crv Curve, x []u8, y []u8, d []u8) Key

  // Key.ec2_public builds an EC2 public key (no private scalar).
  pub fn Key.ec2_public(crv Curve, x []u8, y []u8) Key

  // Key.okp_private builds an OKP private key. For Ed25519, `x` is the
  // 32-byte public key and `d` is the 32-byte private seed.
  pub fn Key.okp_private(crv Curve, x []u8, d []u8) Key

  // Key.okp_public builds an OKP public key.
  pub fn Key.okp_public(crv Curve, x []u8) Key

  // Key.symmetric builds a Symmetric key from raw key material.
  pub fn Key.symmetric(k []u8) Key

  // Mac0Message.decode parses a CBOR-encoded COSE_Mac0.
  pub fn Mac0Message.decode(data []u8) !Mac0Message

  // MacMessage.decode parses a CBOR-encoded COSE_Mac.
  pub fn MacMessage.decode(data []u8) !MacMessage

  // Sign1Message.decode parses a CBOR-encoded COSE_Sign1. Both the tagged
  // (tag 18) and untagged forms are accepted.
  pub fn Sign1Message.decode(data []u8) !Sign1Message

  // SignMessage.decode parses a CBOR-encoded COSE_Sign.
  pub fn SignMessage.decode(data []u8) !SignMessage

  // algorithm_from_int converts an IANA algorithm code to a typed
  // Algorithm. It returns an error if the code is not supported by this
  // module.
  pub fn algorithm_from_int(code i64) !Algorithm

  // mac produces a tagged COSE_Mac message. The MAC tag is computed
  // once, over the body — recipients are descriptive routing only in
  // "direct" mode. The body algorithm in `opts.protected.algorithm`
  // drives the MAC computation and the symmetric `key` is the shared
  // secret named by the recipients' `kid`.
  pub fn mac(payload []u8, key Key, opts MacOptions) ![]u8

  // mac0 produces a tagged COSE_Mac0 message in one call.
  pub fn mac0(payload []u8, key Key, opts Mac0Options) ![]u8

  // parse_headers_map decodes a CBOR map (already extracted from the
  // surrounding message) into a Headers value. Unknown labels go into
  // `extra_int_labels` / `extra_text_labels` instead of being dropped, so
  // round-trips preserve the original parameters.
  pub fn parse_headers_map(data []u8) !Headers

  // parse_protected decodes a protected header bstr (the unwrapped bytes,
  // not the bstr itself). An empty buffer maps to an empty Headers.
  pub fn parse_protected(data []u8) !Headers

  // sign produces a tagged COSE_Sign message in one call. Each `Signer`
  // in `signers` adds one entry to the `signatures` array; their
  // per-signer protected headers must include the algorithm to use.
  pub fn sign(payload []u8, signers []Signer, opts SignOptions) ![]u8

  // sign1 produces a tagged COSE_Sign1 message in one call. The
  // algorithm in `opts.protected.algorithm` selects the signing routine
  // and is integrity-protected by the signature.
  pub fn sign1(payload []u8, key Key, opts Sign1Options) ![]u8

  // verify1 parses a (tagged or untagged) COSE_Sign1, verifies the
  // signature against `key`, and returns the payload. For detached
  // payloads, the caller passes the bytes via `opts.detached_payload`.
  pub fn verify1(message []u8, key Key, opts Verify1Options) ![]u8

  // verify_mac parses a COSE_Mac, recomputes the MAC tag with `key` and
  // checks it. Returns the payload bytes. An algorithm in the unprotected
  // body bucket is accepted only when bound by `key.alg`.
  pub fn verify_mac(message []u8, key Key, opts VerifyMacOptions) ![]u8

  // verify_mac0 parses a (tagged or untagged) COSE_Mac0, verifies the tag
  // against `key`, and returns the payload.
  pub fn verify_mac0(message []u8, key Key, opts VerifyMac0Options) ![]u8

  // AlgorithmMismatch is returned when a key constrains itself to one
  // algorithm via its `alg` parameter and the caller asks the module
  // to use a different one. This catches the common mistake of passing
  // e.g. an ES256-only key to an EdDSA signing call.
  pub struct AlgorithmMismatch {
  pub:

    // algorithm declared by the key
    expected Algorithm

    // algorithm requested for the operation
    got Algorithm
  }

  // HeaderEntry is one (int label, value) pair. The value is held as a
  // cbor.Value so any CBOR datum can be carried.
  pub struct HeaderEntry {
  pub:
    // Label of `HeaderEntry`. Example initializer: `label: 99`.
    label i64
    // Value stored in this `HeaderEntry` entry, represented by `cbor.Value`. HeaderEntry is one (int label, value) pair. The value is held as a cbor.Value so any CBOR datum can be carried.
    value cbor.Value
  }

  // Headers carries the header parameters of a COSE message. Each COSE
  // message has two header buckets: the *protected* bucket (integrity-
  // covered) and the *unprotected* bucket (informational only). Both use
  // this type — the bucket they live in is decided by the message struct,
  // not by Headers itself.
  //
  // All well-known parameters are optional. To omit a parameter from the
  // encoded output, leave its field as `none` (or empty for the slice
  // fields). Use `extra_int_labels` / `extra_text_labels` for parameters
  // not modelled here.
  pub struct Headers {
  pub:

    // algorithm — label 1.
    algorithm ?Algorithm

    // content_type — label 3. RFC 9052 allows either a uint (CoAP
    // content-format) or a tstr (IANA media type). Set at most one of
    // these two fields; if both are set, the int form wins on encode.
    content_type_int ?u64
    // Content type text of `Headers`. Example initializer: `content_type_text: 'not a media type'`. Used by `is_empty()`.
    content_type_text ?string

    // critical — label 2. Lists labels that MUST appear in the protected
    // header and that the recipient MUST understand. Integer and text
    // labels are retained separately for convenient typed access.
    critical []i64
    // Critical text of `Headers`. Used by `is_empty()`.
    critical_text []string

    // extra_int_labels carries integer-labelled parameters not covered
    // above. Order is preserved on encode so callers can produce stable
    // output, though COSE itself does not require any particular order
    // in *un*protected headers. Protected headers are always re-sorted
    // canonically on encode regardless.
    extra_int_labels []HeaderEntry

    // extra_text_labels carries text-labelled parameters (private use).
    extra_text_labels []TextHeaderEntry

    // iv — label 5. Full initialization vector for AEAD/MAC-with-IV
    // algorithms. Modelled here so messages produced by other COSE
    // implementations round-trip cleanly even though the current set of
    // supported algorithms (HMAC variants) does not consume it.
    iv ?[]u8

    // kid — label 4. Application-level key identifier. Octet string.
    kid ?[]u8

    // partial_iv — label 6. Partial IV; XOR'd with the context IV to
    // derive the effective IV.
    partial_iv ?[]u8
  }

  // Key is the V representation of a COSE_Key. Fields applicable to the
  // `kty` are populated; others stay `none`. Use the typed constructors
  // (`Key.ec2_*`, `Key.okp_*`, `Key.symmetric`) rather than building
  // instances by hand — they enforce the invariants of each key type.
  pub struct Key {
  pub:
    // Alg of `Key`. Used by `encode()`.
    alg ?Algorithm
    // Base iv of `Key`. Used by `encode()`.
    base_iv ?[]u8

    // EC2 / OKP:
    crv ?Curve

    // private scalar (optional)
    d ?[]u8

    // Symmetric:
    k ?[]u8
    // Key ops of `Key`. Used by `encode()`.
    key_ops []KeyOp
    // Kid of `Key`. Used by `encode()`.
    kid ?[]u8
    // Kty of `Key`. Example initializer: `kty: .ec2`. Used by `encode()`.
    kty KeyType

    // EC2 x-coordinate, or OKP public key
    x ?[]u8

    // EC2 y-coordinate
    y ?[]u8
  }

  // Mac0Message is the V representation of a COSE_Mac0 message. The
  // fields map 1:1 to the CBOR array slots defined by RFC 9052 §6.2.
  pub struct Mac0Message {
  pub:

    // payload — `none` means a detached payload (the actual payload is
    // transmitted out of band).
    payload ?[]u8
    // Protected of `Mac0Message`. Used by `compute()` and `verify()`.
    protected Headers
    // Tag of `Mac0Message`. Used by `compute()` and `verify()`.
    tag []u8
    // Unprotected of `Mac0Message`. Used by `compute()` and `verify()`.
    unprotected Headers
  }

  // Mac0Options bundles the parameters that drive `cose.mac0`.
  pub struct Mac0Options {
  pub:
    // Set detached payload when constructing `Mac0Options`. Used by `mac0()`.
    detached_payload ?[]u8
    // Set external aad when constructing `Mac0Options`. Used by `mac0()`.
    external_aad []u8
    // Set protected when constructing `Mac0Options`. Used by `mac0()`.
    protected Headers
    // Set unprotected when constructing `Mac0Options`. Used by `mac0()`.
    unprotected Headers
    // Controls untagged for `Mac0Options`. Used by `mac0()`.
    untagged bool
  }

  // MacMessage is the V representation of a COSE_Mac message.
  pub struct MacMessage {
  pub:
    // Payload of `MacMessage`. Used by `encode()`.
    payload ?[]u8
    // Protected of `MacMessage`. Used by `encode()`.
    protected Headers
    // Recipients of `MacMessage`. Used by `encode()`.
    recipients []Recipient
    // Tag of `MacMessage`. Used by `encode()`.
    tag []u8
    // Unprotected of `MacMessage`. Used by `encode()`.
    unprotected Headers
  }

  // MacOptions bundles inputs to `cose.mac`.
  pub struct MacOptions {
  pub:
    // Set detached payload when constructing `MacOptions`. Used by `mac()`.
    detached_payload ?[]u8
    // Set external aad when constructing `MacOptions`. Used by `mac()`.
    external_aad []u8
    // Set protected when constructing `MacOptions`. Used by `mac()`.
    protected Headers

    // recipients: exactly one entry, since only the direct mode is
    // supported. It SHOULD set its unprotected `kid` so that the
    // receiver can pick the right shared key. The `alg = direct (-6)`
    // parameter is auto-added if absent.
    recipients []Recipient
    // Set unprotected when constructing `MacOptions`. Used by `mac()`.
    unprotected Headers
    // Controls untagged for `MacOptions`. Used by `mac()`.
    untagged bool
  }

  // MalformedMessage indicates the input bytes do not form a valid COSE
  // message of the expected type. The `reason` describes which check
  // failed; callers should treat this as a permanent error.
  pub struct MalformedMessage {
  pub:
    // Reason of `MalformedMessage`. Example initializer: `reason: 'kid is not bstr'`. Used by `msg()`.
    reason string
  }

  // Recipient is one entry of the `recipients` array of a COSE_Mac
  // message. In "direct" mode the recipient carries only routing info
  // (typically `kid` plus `alg = direct` in the unprotected header) and
  // an empty `encrypted_key`.
  pub struct Recipient {
  pub:
    // Encrypted key of `Recipient`. Iterate over `obj.encrypted_key` or inspect `obj.encrypted_key.len` before indexing.
    encrypted_key []u8
    // Protected of `Recipient`. Recipient is one entry of the `recipients` array of a COSE_Mac message.
    protected Headers
    // Unprotected of `Recipient`. Recipient is one entry of the `recipients` array of a COSE_Mac message.
    unprotected Headers
  }

  // Sign1Message is the V representation of a COSE_Sign1 message. The
  // fields map 1:1 to the CBOR array slots defined by RFC 9052 §4.2.
  //
  // Use the `cose.sign1(...)` shorthand for the common case (sign +
  // encode in one step) and the type's methods (`encode`, `sign`,
  // `verify`) when finer control over the message is needed (e.g. setting
  // custom headers, doing a detached payload, or signing with an external
  // AAD).
  pub struct Sign1Message {
  pub:

    // payload — `none` means a detached payload (the actual payload is
    // transmitted out of band). The signature is still computed over the
    // real payload bytes; supply them via `Sign1Options.detached_payload`
    // when signing or via `Verify1Options.detached_payload` when
    // verifying.
    payload ?[]u8
    // Protected of `Sign1Message`. Used by `sign()` and `verify()`.
    protected Headers
    // Signature of `Sign1Message`. Used by `sign()` and `verify()`.
    signature []u8
    // Unprotected of `Sign1Message`. Used by `sign()` and `verify()`.
    unprotected Headers
  }

  // Sign1Options bundles the parameters that drive `cose.sign1`. Only the
  // algorithm in `protected.algorithm` is mandatory; everything else has
  // safe defaults.
  pub struct Sign1Options {
  pub:

    // detached_payload, if set, overrides `payload` for the purpose of
    // the signature input. When detached, the encoded message will
    // contain a CBOR `nil` in the payload slot rather than the bytes.
    detached_payload ?[]u8

    // external_aad is data that is included in the signature
    // computation but not transmitted in the message. Both signer and
    // verifier must supply the same value.
    external_aad []u8
    // Set protected when constructing `Sign1Options`. Used by `sign1()`.
    protected Headers
    // Set unprotected when constructing `Sign1Options`. Used by `sign1()`.
    unprotected Headers

    // untagged emits the message without the surrounding tag 18 wrapper.
    untagged bool
  }

  // SignMessage is the V representation of a COSE_Sign message.
  pub struct SignMessage {
  pub:
    // Payload of `SignMessage`. Used by `verify()` and `encode()`.
    payload ?[]u8
    // Protected of `SignMessage`. Used by `verify()` and `encode()`.
    protected Headers
    // Signatures of `SignMessage`. Used by `verify()` and `encode()`.
    signatures []Signature
    // Unprotected of `SignMessage`. Used by `verify()` and `encode()`.
    unprotected Headers
  }

  // SignOptions bundles inputs to `cose.sign`.
  pub struct SignOptions {
  pub:
    // Set detached payload when constructing `SignOptions`. Used by `sign()`.
    detached_payload ?[]u8
    // Set external aad when constructing `SignOptions`. Used by `sign()`.
    external_aad []u8
    // Set protected when constructing `SignOptions`. Used by `sign()`.
    protected Headers
    // Set unprotected when constructing `SignOptions`. Used by `sign()`.
    unprotected Headers
    // Controls untagged for `SignOptions`. Used by `sign()`.
    untagged bool
  }

  // Signature is one entry of the `signatures` array of a COSE_Sign
  // message. The algorithm belongs in the per-signer protected header;
  // verification also accepts it from the unprotected header, but only
  // when the verifying key carries a matching `alg` constraint.
  pub struct Signature {
  pub:
    // Protected of `Signature`. Signature is one entry of the `signatures` array of a COSE_Sign message.
    protected Headers
    // Signature of `Signature`. Iterate over `obj.signature` or inspect `obj.signature.len` before indexing.
    signature []u8
    // Unprotected of `Signature`. Signature is one entry of the `signatures` array of a COSE_Sign message.
    unprotected Headers
  }

  // Signer bundles a signing key with the per-signer headers that go
  // into the COSE_Sign message. Use a separate `Signer` per identity
  // when producing a multi-signer message.
  pub struct Signer {
  pub:
    // Lookup key identifying the entry in `Signer`. Pass to `cose.sign()`.
    key Key
    // Protected of `Signer`. Pass to `cose.sign()`.
    protected Headers
    // Unprotected of `Signer`. Pass to `cose.sign()`.
    unprotected Headers
  }

  // TextHeaderEntry is one (text label, value) pair.
  pub struct TextHeaderEntry {
  pub:
    // Label of `TextHeaderEntry`. Example initializer: `label: 'app-id'`.
    label string
    // Value stored in this `TextHeaderEntry` entry, represented by `cbor.Value`. TextHeaderEntry is one (text label, value) pair.
    value cbor.Value
  }

  // UnsupportedAlgorithm is returned when an operation is attempted with
  // an algorithm that the called function does not handle (e.g. a MAC
  // algorithm passed to a signing routine).
  pub struct UnsupportedAlgorithm {
  pub:
    // Algorithm of `UnsupportedAlgorithm`. Used by `msg()`.
    algorithm Algorithm

    // e.g. "signing", "MAC"
    context string
  }

  // VerificationFailed is returned by verify routines when the signature
  // or MAC tag does not match. Distinct from MalformedMessage so callers
  // can tell a tampered/wrong-key message apart from a structurally
  // invalid one.
  pub struct VerificationFailed {
  pub:

    // algorithm is the algorithm that was attempted, if known.
    algorithm ?Algorithm
  }

  // Verify1Options bundles inputs to `cose.verify1`. Defaults are the
  // usual case (tagged message, attached payload, no external AAD).
  pub struct Verify1Options {
  pub:
    // Set detached payload when constructing `Verify1Options`. Used by `verify1()`.
    detached_payload ?[]u8
    // Set external aad when constructing `Verify1Options`. Used by `verify1()`.
    external_aad []u8
  }

  // VerifyMac0Options bundles inputs to `cose.verify_mac0`.
  pub struct VerifyMac0Options {
  pub:
    // Set detached payload when constructing `VerifyMac0Options`. Used by `verify_mac0()`.
    detached_payload ?[]u8
    // Set external aad when constructing `VerifyMac0Options`. Used by `verify_mac0()`.
    external_aad []u8
  }

  // VerifyMacOptions bundles inputs to `cose.verify_mac`.
  pub struct VerifyMacOptions {
  pub:
    // Set detached payload when constructing `VerifyMacOptions`. Used by `verify_mac()`.
    detached_payload ?[]u8
    // Set external aad when constructing `VerifyMacOptions`. Used by `verify_mac()`.
    external_aad []u8
  }

  // VerifySignOptions bundles inputs to per-signer verification.
  pub struct VerifySignOptions {
  pub:
    // Set detached payload when constructing `VerifySignOptions`. Used by `verify()`.
    detached_payload ?[]u8
    // Set external aad when constructing `VerifySignOptions`. Used by `verify()`.
    external_aad []u8
  }
