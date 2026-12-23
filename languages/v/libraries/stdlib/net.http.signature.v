// Sign and verify HTTP requests and responses per [RFC 9421][rfc9421] — the standard that replaces the long-running `Signature` / `Signature-Input` drafts and underpins production deployments at major CDNs, mTLS proxies, mutual API authentication, and the upcoming
module signature

  // Algorithm names the signing or verification routine selected for a
  // signature. The string form returned by `name()` is the exact token
  // emitted on the wire as the value of the `alg` signature parameter.
  pub enum Algorithm

  // is_mac reports whether the algorithm is symmetric (MAC) rather than
  // asymmetric (signature). MACs are signed and verified with the same key.
  pub fn (s Algorithm) is_mac() bool

  // name returns the IANA token for the algorithm.
  pub fn (s Algorithm) name() string

  // add_field is sugar for accumulating header values without juggling
  // the underlying map manually. Consecutive calls preserve insertion
  // order, which matters for fields that appear more than once.
  pub fn (s Components) add_field(name string, value string)

  // with_keyid returns a copy of the Key with `keyid` set. Convenience
  // for fluent construction at call sites.
  pub fn (s Key) with_keyid(keyid string) Key

  // msg formats a MalformedMessage for `IError.msg()`.
  pub fn (s MalformedMessage) msg() string

  // msg formats a SignatureExpired for `IError.msg()`.
  pub fn (s SignatureExpired) msg() string

  // msg formats a SignatureNotYetValid for `IError.msg()`.
  pub fn (s SignatureNotYetValid) msg() string

  // msg formats an UnsupportedAlgorithm for `IError.msg()`.
  pub fn (s UnsupportedAlgorithm) msg() string

  // msg formats a VerificationFailed for `IError.msg()`.
  pub fn (s VerificationFailed) msg() string

  // Key.ecdsa_p256_private wraps an ECDSA P-256 private key as raw
  // (x, y, d) coordinates. Each coordinate is zero-padded to 32 bytes
  // (the curve byte size). Oversized coordinates return `MalformedMessage`.
  pub fn Key.ecdsa_p256_private(x []u8, y []u8, d []u8) !Key

  // Key.ecdsa_p256_public wraps an ECDSA P-256 public key as raw (x, y),
  // zero-padding each coordinate to 32 bytes. Oversized coordinates return
  // `MalformedMessage`.
  pub fn Key.ecdsa_p256_public(x []u8, y []u8) !Key

  // Key.ecdsa_p384_private wraps an ECDSA P-384 private key as raw
  // (x, y, d) coordinates. Each coordinate is zero-padded to 48 bytes.
  // Oversized coordinates return `MalformedMessage`.
  pub fn Key.ecdsa_p384_private(x []u8, y []u8, d []u8) !Key

  // Key.ecdsa_p384_public wraps an ECDSA P-384 public key as raw (x, y),
  // zero-padding each coordinate to 48 bytes. Oversized coordinates return
  // `MalformedMessage`.
  pub fn Key.ecdsa_p384_public(x []u8, y []u8) !Key

  // Key.ed25519_private wraps a 32-byte Ed25519 seed (RFC 8032 §5.1.5).
  // The corresponding public key can be derived on demand by the signer.
  pub fn Key.ed25519_private(seed []u8) Key

  // Key.ed25519_public wraps the 32-byte Ed25519 public x-coordinate.
  pub fn Key.ed25519_public(x []u8) Key

  // Key.from_pem decodes a PEM-encoded key and returns a Key tagged with
  // the algorithm inferred from the embedded OID. Supports the four
  // PEM shapes commonly emitted by `openssl genpkey` / `openssl ec`:
  //
  //   * `-----BEGIN PRIVATE KEY-----`     (PKCS#8 — Ed25519 or ECDSA)
  //   * `-----BEGIN EC PRIVATE KEY-----`  (SEC1 — ECDSA)
  //   * `-----BEGIN PUBLIC KEY-----`      (SPKI — Ed25519 or ECDSA)
  //
  // HMAC keys never come as PEM (they're raw shared secrets) — call
  // `Key.hmac_sha256` directly with the bytes for those.
  pub fn Key.from_pem(pem_text string) !Key

  // Key.hmac_sha256 builds a symmetric key for the hmac-sha256 algorithm.
  // `secret` must not be empty. RFC 9421 §3.3.3 recommends at least
  // 256 bits of entropy.
  pub fn Key.hmac_sha256(secret []u8) !Key

  // algorithm_from_name parses the IANA token. Returns `none` for
  // algorithms outside this module's supported set so the caller can
  // surface an `UnsupportedAlgorithm` error with the original token kept.
  pub fn algorithm_from_name(s string) ?Algorithm

  // encode_byte_sequence produces the wire form `:base64:` used inside
  // the Signature header.
  pub fn encode_byte_sequence(bytes []u8) string

  // parse_signature parses a Signature header value into a label →
  // signature-bytes map. Each value in the source is a `:base64:` byte
  // sequence per RFC 8941 §3.3.5.
  pub fn parse_signature(input string) !map[string][]u8

  // parse_signature_input parses one Signature-Input header value into a
  // list of entries (one per labelled signature). The grammar follows
  // RFC 9421 §4.1 / §4.2 and RFC 8941 §3.2.
  pub fn parse_signature_input(input string) ![]SignatureEntry

  // serialize_inner_list returns the canonical Inner List form (parens
  // around space-separated quoted-string items) for the covered
  // components list. Each component name is emitted as a quoted string;
  // invalid HTTP field names or Structured Field string bytes return
  // `MalformedMessage`.
  pub fn serialize_inner_list(items []string) !string

  // serialize_params formats the named parameters in RFC 8941 §3.1.2 form,
  // in the order they were inserted into the map. RFC 9421 does not
  // constrain the order of parameters, but our output mirrors `pairs` so
  // callers control the wire layout. It returns `MalformedMessage` when a
  // parameter name or string value violates the RFC 8941 grammar.
  pub fn serialize_params(pairs []ParamPair) !string

  // serialize_signature_params formats the inner-list-with-parameters
  // segment that goes both into the @signature-params line and into
  // the Signature-Input header value. Parameter order is fixed
  // (created, expires, nonce, alg, keyid, tag) for diff-stability;
  // RFC 9421 doesn't constrain order and verifiers reparse anyway.
  // Invalid Structured Field string bytes return `MalformedMessage`.
  pub fn serialize_signature_params(p SignatureParams) !string

  // sign computes the signature base, signs it with `key`, and returns
  // the two header values to attach to the message under `label`.
  //
  // Required parameters in `p`:
  //   * `components` - the ordered covered-components list
  //   * either `keyid` (commonly required for routing) or none (rare)
  //
  // `key.algorithm` selects the signing routine; if `p.alg` is also set
  // it MUST match the algorithm of `key` (RFC 9421 §3.1 step 3).
  pub fn sign(c Components, p SignatureParams, key Key, label string) !SignedHeaders

  // sign_request signs an HTTP request in place by appending the
  // `Signature-Input` and `Signature` header fields. Existing values of
  // these headers are preserved (RFC 9421 §4.3 - multiple signatures
  // can coexist), so calling this twice with different labels yields
  // two co-existing signatures. Automatic redirects are disabled because
  // the signature only covers this request target and method.
  //
  // `created` defaults to `time.now().unix()` when omitted, since
  // RFC 9421 §7.2.1 RECOMMENDS the parameter for replay protection.
  // Pass an explicit `created: 0` only if you know you don't want it.
  //
  // The default component profile always requires and covers Content-Digest,
  // including on bodyless messages, because the matching `verify_request`
  // policy cannot depend on the received body (see its doc comment). Supply
  // the field - RFC 9530 defines the digest of empty content - or pass an
  // explicit `components` profile to sign without it.
  pub fn sign_request(mut req http.Request, key Key, opts SignRequestOptions) !

  // sign_response signs an HTTP response in place. Like `sign_request`
  // it preserves any pre-existing Signature-Input / Signature values
  // and defaults `created` to the current time. The default component profile
  // always requires and covers Content-Digest, for the same reason as
  // `sign_request`. Nonzero status codes outside the HTTP 100...599 range are
  // rejected.
  pub fn sign_response(mut resp http.Response, key Key, opts SignResponseOptions) !

  // signature_base_string returns the bytes that go into the signing
  // primitive. RFC 9421 §2.5 step 7 forbids duplicate covered components
  // (the verifier rejects them), so we enforce that here too.
  pub fn signature_base_string(c Components, p SignatureParams) !string

  // signature_header_value returns the full Signature value for `label`,
  // ready to be put into the header `Signature: <…>`. Invalid labels return
  // `MalformedMessage`.
  pub fn signature_header_value(label string, sig []u8) !string

  // signature_input_value returns the full Signature-Input value for
  // `label`, ready to be put into the header `Signature-Input: <…>`.
  // Invalid labels or Structured Field string bytes return `MalformedMessage`.
  pub fn signature_input_value(label string, p SignatureParams) !string

  // verify checks the signature for `label` against `c` using `key`.
  // Both header values are taken as-they-appear-on-the-wire (i.e. the
  // raw `Signature-Input` and `Signature` field values).
  //
  // `label` selects which signature to check when several are present.
  // Pass an empty string to verify the only signature - the call fails
  // with `MalformedMessage` if zero or more than one is found. When
  // `opts.now_unix > 0`, `created` and the optional `expires` parameter are
  // also enforced. The low-level API requires callers to set
  // `required_components` when the result is used for authorization; the HTTP
  // wrappers provide safe defaults.
  pub fn verify(c Components, sig_input_header string, signature_header string, label string, key Key, opts VerifyOptions) !

  // verify_request verifies a labelled signature on an HTTP request. If
  // `opts.label` is empty and exactly one signature is present, that
  // one is checked. If `opts.now_unix > 0`, the signature time bounds are
  // enforced. By default, coverage of @method, @target-uri, @authority and
  // content-digest is required; pass an explicit application profile through
  // `required_components` to override that policy.
  //
  // The digest requirement is deliberately unconditional: selecting it from
  // the received body would let an attacker drop the requirement together
  // with the body. This module does not compare Content-Digest against the
  // received bytes - the application still has to do that.
  pub fn verify_request(req http.Request, key Key, opts VerifyRequestOptions) !

  // verify_response verifies a labelled signature on an HTTP response and
  // requires @status and content-digest coverage, whatever the received body,
  // unless `required_components` is set explicitly. See `verify_request` for
  // why that policy is a constant.
  pub fn verify_response(resp http.Response, key Key, opts VerifyResponseOptions) !

  // Components is the side-channel input for `signature_base_string`.
  // Empty / `none` fields mean "not available" - the signer / verifier
  // returns `MalformedMessage` if the covered-components list mentions
  // a derived component whose source is `none` here.
  pub struct Components {
  pub:

    // host[:port] of the request
    authority ?string

    // fields holds HTTP header field values keyed by *lowercased*
    // field name, with the slice preserving the order multiple values
    // arrive in. Values are joined with ", " on emission per
    // RFC 9421 §2.1.
    fields map[string][]string

    // Derived components covered by RFC 9421 §2.2.
    method ?string

    // path component of the URI
    path ?string

    // query component INCLUDING the leading "?"
    query ?string

    // method-line target as-on-the-wire
    request_target ?string

    // "http" | "https"
    scheme ?string

    // status applies to response signing/verification (@status, §2.2.9).
    status ?int

    // full request URI, used by @target-uri
    target_uri ?string
  }

  // ExtensionParamValue preserves a valid RFC 8941 bare item whose type is not
  // used by a registered RFC 9421 signature parameter.
  pub struct ExtensionParamValue {
  pub:
    // Raw of `ExtensionParamValue`. ExtensionParamValue preserves a valid RFC 8941 bare item whose type is not used by a registered RFC 9421 signature parameter.
    raw string
  }

  // Key is a tagged blob of key material. Public/private distinction is
  // in `is_private`; the on-the-wire layout of `bytes` depends on
  // `algorithm` and is documented per constructor below.
  pub struct Key {
  pub:
    // Algorithm of `Key`. Example initializer: `algorithm: .hmac_sha256`. Used by `sign_request()` and `sign_response()`.
    algorithm Algorithm

    // bytes layout per algorithm:
    //   .hmac_sha256       → the symmetric secret
    //   .ed25519, private  → 32-byte seed (RFC 8032 §5.1.5)
    //   .ed25519, public   → 32-byte x coordinate
    //   .ecdsa_*, private  → x || y || d (each at curve byte size)
    //   .ecdsa_*, public   → x || y       (each at curve byte size)
    bytes []u8
    // Whether `Key` is private. Example initializer: `is_private: true`. Used by `with_keyid()`.
    is_private bool

    // keyid, if set, is what the high-level helpers will emit as the
    // `keyid` signature parameter when no explicit keyid is passed.
    // Not part of the cryptographic identity - just routing metadata.
    keyid ?string
  }

  // MalformedMessage covers all syntactic and structural problems with
  // the inputs (missing covered components, malformed Signature-Input,
  // unknown derived component, etc.). The `reason` field carries the
  // short human-readable detail.
  pub struct MalformedMessage {
  pub:
    // Reason of `MalformedMessage`. Example initializer: `reason: 'truncated DER length'`. Used by `msg()`.
    reason string
  }

  // ParamPair is one parameter for `serialize_params`. We use a slice of
  // these instead of a map because parameter order matters on the wire
  // (it doesn't change verification - the verifier reparses - but it
  // makes generated headers deterministic and diff-friendly).
  pub struct ParamPair {
  pub:
    // Name identifying the `ParamPair` entry in `net.http.signature`. Example initializer: `name: 'created'`.
    name string
    // Value stored in this `ParamPair` entry, represented by `ParamValue`. Example initializer: `value: true`.
    value ParamValue
  }

  // SignRequestOptions parametrises `sign_request`. `components` is
  // optional - when omitted we sign the conservative default
  // (`@method`, `@target-uri`, `@authority`, `content-digest`, plus the
  // `Date` header if present). RFC 9421 doesn't mandate a default; this
  // one mirrors what most production deployments use.
  pub struct SignRequestOptions {
  pub:
    // Set components when constructing `SignRequestOptions`. Used by `sign_request()`.
    components []string
    // Set created when constructing `SignRequestOptions`. Used by `sign_request()`.
    created ?i64
    // Set expires when constructing `SignRequestOptions`. Used by `sign_request()`.
    expires ?i64

    // include_alg, when true, emits the `alg` signature parameter on
    // the wire. Most signers leave it off (the verifier looks the alg
    // up by `keyid`); set to true for explicit signalling.
    include_alg bool
    // Set keyid when constructing `SignRequestOptions`. Used by `sign_request()`.
    keyid ?string
    // Set label when constructing `SignRequestOptions`. Defaults to `'sig1'`. Used by `sign_request()`.
    label string
    // Set nonce when constructing `SignRequestOptions`. Used by `sign_request()`.
    nonce ?string

    // scheme is used to reconstruct `@target-uri` and `@scheme` when
    // `req.url` is origin-form (e.g. `/foo`, as produced by
    // `http.parse_request*`). The default matches the common signing
    // scenario (TLS-protected APIs). Ignored when `req.url` already
    // carries a scheme.
    scheme string
    // Set tag when constructing `SignRequestOptions`. Used by `sign_request()`.
    tag ?string
  }

  // SignResponseOptions / VerifyResponseOptions mirror their request
  // counterparts. Defaults assume a status-code-and-content scenario.
  pub struct SignResponseOptions {
  pub:
    // Set components when constructing `SignResponseOptions`. Used by `sign_response()`.
    components []string
    // Set created when constructing `SignResponseOptions`. Used by `sign_response()`.
    created ?i64
    // Set expires when constructing `SignResponseOptions`. Used by `sign_response()`.
    expires ?i64
    // Controls include alg for `SignResponseOptions`. Used by `sign_response()`.
    include_alg bool
    // Set keyid when constructing `SignResponseOptions`. Used by `sign_response()`.
    keyid ?string
    // Set label when constructing `SignResponseOptions`. Defaults to `'sig1'`. Used by `sign_response()`.
    label string
    // Set nonce when constructing `SignResponseOptions`. Used by `sign_response()`.
    nonce ?string
    // Set tag when constructing `SignResponseOptions`. Used by `sign_response()`.
    tag ?string
  }

  // SignatureEntry is one (label, covered-components, parameters) tuple
  // parsed out of a Signature-Input header. The raw
  // `signature_params_value` is preserved verbatim - the verifier
  // re-emits these exact bytes into the signature base, which is what
  // the signer signed. Re-serialising from the parsed params would
  // introduce ordering ambiguity (RFC 8941 doesn't pin a canonical map
  // order) and break verification of signatures produced by other
  // stacks.
  pub struct SignatureEntry {
  pub:
    // Components of `SignatureEntry`. Iterate over `obj.components` or inspect `obj.components.len` before indexing.
    components []string
    // Label of `SignatureEntry`. Returned by `signature.parse_signature_input()`.
    label string
    // Params of `SignatureEntry`. Look up individual entries by key or iterate over key-value pairs.
    params map[string]ParamValue
    // Signature params value of `SignatureEntry`. Returned by `signature.parse_signature_input()`.
    signature_params_value string
  }

  // SignatureExpired is returned by verification helpers when the
  // signature's `expires` parameter is at or before the verification
  // time. Callers that don't want this check can leave `now_unix` at zero.
  pub struct SignatureExpired {
  pub:
    // Expires of `SignatureExpired`. Used by `msg()`.
    expires i64
    // Now of `SignatureExpired`. Used by `msg()`.
    now i64
  }

  // SignatureNotYetValid is returned by verification helpers when the
  // signature's `created` parameter is later than the verification time.
  pub struct SignatureNotYetValid {
  pub:
    // Created of `SignatureNotYetValid`. Used by `msg()`.
    created i64
    // Now of `SignatureNotYetValid`. Used by `msg()`.
    now i64
  }

  // SignatureParams holds the parameters that go after the inner-list
  // in the @signature-params line and on the Signature-Input header.
  // `components` is the *ordered* list the verifier walks; mutating
  // the order changes the wire bytes and breaks verification.
  pub struct SignatureParams {
  pub:
    // Set alg when constructing `SignatureParams`. Used by `sign()` and `serialize_signature_params()`.
    alg ?string
    // Set components when constructing `SignatureParams`. Used by `sign()` and `signature_base_string()`.
    components []string
    // Set created when constructing `SignatureParams`. Example initializer: `created: 1618884473`. Used by `sign()` and `serialize_signature_params()`.
    created ?i64
    // Set expires when constructing `SignatureParams`. Example initializer: `expires: 2`. Used by `sign()` and `serialize_signature_params()`.
    expires ?i64
    // Set keyid when constructing `SignatureParams`. Example initializer: `keyid: 'test-shared-secret'`. Used by `sign()` and `serialize_signature_params()`.
    keyid ?string
    // Set nonce when constructing `SignatureParams`. Used by `sign()` and `serialize_signature_params()`.
    nonce ?string
    // Set tag when constructing `SignatureParams`. Used by `sign()` and `serialize_signature_params()`.
    tag ?string
  }

  // SignedHeaders bundles the two HTTP header values produced by
  // `sign`. The signer attaches these as `Signature-Input` and
  // `Signature` respectively.
  pub struct SignedHeaders {
  pub:
    // Signature carried in the HTTP `SignedHeaders` wire format. Returned by `signature.sign()`.
    signature string
    // Signature input carried in the HTTP `SignedHeaders` wire format. Returned by `signature.sign()`.
    signature_input string
  }

  // UnsupportedAlgorithm is returned when the `alg` parameter (or the
  // implied algorithm of the supplied key) is not one this module
  // implements. Carrying the offending token lets callers report it
  // clearly rather than echoing a generic "not supported".
  pub struct UnsupportedAlgorithm {
  pub:
    // Name identifying the `UnsupportedAlgorithm` entry in `net.http.signature`. Example initializer: `name: 'ECDSA curve in PEM'`. Used by `msg()`.
    name string
  }

  // VerificationFailed is returned when a signature does not match the
  // recomputed signature base. Distinct from `MalformedMessage` so that
  // callers can tell "wire bytes are fine but signature is bad" apart
  // from "wire bytes are unparseable".
  pub struct VerificationFailed {
  pub:
    // Label of `VerificationFailed`. Used by `msg()`.
    label string
  }

  // VerifyOptions tweaks `verify`. `now_unix` enables `created` and optional
  // `expires` time checks (any value > 0 turns them on), and
  // `required_components` enforces an application coverage policy.
  pub struct VerifyOptions {
  pub:
    // Set now unix when constructing `VerifyOptions`. Used by `verify()`.
    now_unix i64
    // Set required components when constructing `VerifyOptions`. Used by `verify()`.
    required_components []string
  }

  // VerifyRequestOptions parametrises `verify_request`. `label` selects
  // which labelled signature to verify when several are present.
  pub struct VerifyRequestOptions {
  pub:
    // Set label when constructing `VerifyRequestOptions`. Used by `verify_request()`.
    label string
    // Set now unix when constructing `VerifyRequestOptions`. Used by `verify_request()`.
    now_unix i64

    // required_components defaults to @method, @target-uri, @authority and
    // content-digest, whatever the received body.
    required_components []string

    // scheme — see SignRequestOptions.scheme. Both ends of the
    // signature must agree on the scheme used to reconstruct the
    // target URI, otherwise the signature bases differ.
    scheme string
  }
  // Options for verify response in `net.http.signature`. Pass to `signature.verify_response()`.
  pub struct VerifyResponseOptions {
  pub:
    // Set label when constructing `VerifyResponseOptions`. Used by `verify_response()`.
    label string
    // Set now unix when constructing `VerifyResponseOptions`. Used by `verify_response()`.
    now_unix i64

    // required_components defaults to @status and content-digest, whatever
    // the received body.
    required_components []string
  }

  // ParamValue is the typed value of a signature parameter. RFC 9421 §2.3
  // defines the registered parameters as either Integer (`created`,
  // `expires`) or String (`keyid`, `nonce`, `tag`, `alg`). Boolean and valid
  // extension bare items are retained for application-defined parameters.
  pub type ParamValue
