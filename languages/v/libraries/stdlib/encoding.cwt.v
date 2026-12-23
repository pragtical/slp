// CBOR Web Tokens — pure-V implementation of [RFC 8392][rfc8392], the CBOR analogue of JSON Web Tokens. A CWT is a Claims Set encoded as CBOR and wrapped in a COSE message (COSE_Sign1 or COSE_Mac0 in the current set of supported wrappers).
module cwt

  // CBOR tag 61 (RFC 8392 §6) marks a CWT, distinguishing it from a
  // generic COSE message.
  pub const tag_cwt

  // msg formats a ClaimExpired for `IError.msg()`.
  pub fn (s ClaimExpired) msg() string

  // msg formats a ClaimNotYetValid for `IError.msg()`.
  pub fn (s ClaimNotYetValid) msg() string

  // encode returns the canonical CBOR encoding of the claims set as a
  // CBOR map. The output is the bytes that go into the
  // `payload` slot of the surrounding COSE message.
  pub fn (s ClaimsSet) encode() ![]u8

  // expired reports whether the claims set's `exp` (expiration time)
  // is at or before `now_unix`. Returns `false` when `exp` is absent —
  // per RFC 8392 §3.1.4 a CWT without `exp` does not expire on its own.
  //
  // Pass `time.now().unix` for the wall-clock check; pass a fixed
  // timestamp for unit tests or replay-safe contexts.
  pub fn (s ClaimsSet) expired(now_unix i64) bool

  // not_yet_valid reports whether the claims set's `nbf` (not-before)
  // is in the future relative to `now_unix`. Returns `false` when
  // `nbf` is absent.
  pub fn (s ClaimsSet) not_yet_valid(now_unix i64) bool

  // validate_time runs the `nbf`/`exp` checks against `now_unix` and
  // returns a typed error when the token is outside its validity window,
  // or `none` when both checks pass (or the relevant claims are absent).
  // This is the convenience helper most application code wants right
  // after `cwt.verify(...)`.
  pub fn (s ClaimsSet) validate_time(now_unix i64) !

  // ClaimsSet.decode parses a CBOR-encoded Claims Set. Unknown claims
  // are kept in `extra_int_claims` / `extra_text_claims`.
  pub fn ClaimsSet.decode(data []u8) !ClaimsSet

  // mac produces a MACed CWT (Mac0 mode) from `claims`.
  pub fn mac(claims ClaimsSet, key cose.Key, opts MacOptions) ![]u8

  // sign produces a signed CWT from `claims`. The resulting bytes are
  // (optionally) tagged with CBOR tag 61 then carry a tagged COSE_Sign1
  // whose payload is the encoded Claims Set.
  pub fn sign(claims ClaimsSet, key cose.Key, opts SignOptions) ![]u8

  // verify parses, unwraps and verifies a signed CWT, returning the
  // claims set. The outer tag 61 is accepted-but-not-required.
  pub fn verify(token []u8, key cose.Key, opts VerifyOptions) !ClaimsSet

  // verify_mac parses, unwraps and verifies a MACed CWT.
  pub fn verify_mac(token []u8, key cose.Key, opts VerifyMacOptions) !ClaimsSet

  // ClaimEntry is one (int label, value) pair.
  pub struct ClaimEntry {
  pub:
    // Label of `ClaimEntry`. Example initializer: `label: 100`.
    label i64
    // Value stored in this `ClaimEntry` entry, represented by `cbor.Value`. ClaimEntry is one (int label, value) pair.
    value cbor.Value
  }

  // ClaimExpired is returned by `validate_time` when `now >= exp`.
  pub struct ClaimExpired {
  pub:
    // Exp of `ClaimExpired`. Used by `msg()`.
    exp i64
    // Now of `ClaimExpired`. Used by `msg()`.
    now i64
  }

  // ClaimNotYetValid is returned by `validate_time` when `now < nbf`.
  pub struct ClaimNotYetValid {
  pub:
    // Nbf of `ClaimNotYetValid`. Used by `msg()`.
    nbf i64
    // Now of `ClaimNotYetValid`. Used by `msg()`.
    now i64
  }

  // ClaimsSet is the V representation of a CWT Claims Set (RFC 8392 §3).
  // Time-valued claims (`exp`, `nbf`, `iat`) are stored as whole Unix
  // seconds (i64). RFC 8392 also allows fractional NumericDate via CBOR
  // floats; the decoder accepts only floats that represent whole seconds.
  pub struct ClaimsSet {
  pub:

    // aud — RFC 8392 requires a single text string. The slice is empty
    // when absent and has exactly one element when present.
    aud []string
    // Cti of `ClaimsSet`. Used by `encode()`.
    cti ?[]u8
    // Exp of `ClaimsSet`. Used by `encode()` and `expired()`.
    exp ?i64

    // extra_int_claims carries unmodelled integer-labelled claims.
    extra_int_claims []ClaimEntry

    // extra_text_claims carries unmodelled text-labelled claims.
    extra_text_claims []TextClaimEntry
    // Iat of `ClaimsSet`. Used by `encode()`.
    iat ?i64
    // Iss of `ClaimsSet`. Used by `encode()`.
    iss ?string
    // Nbf of `ClaimsSet`. Used by `encode()` and `not_yet_valid()`.
    nbf ?i64
    // Sub of `ClaimsSet`. Used by `encode()`.
    sub ?string
  }

  // MacOptions controls the MACing of a CWT (Mac0 mode).
  pub struct MacOptions {
  pub:
    // Set external aad when constructing `MacOptions`. Used by `mac()`.
    external_aad []u8
    // Set protected when constructing `MacOptions`. Used by `mac()`.
    protected cose.Headers

    // Defaults to `true` when omitted from the `MacOptions` initializer.
    tagged_cwt bool
    // Set unprotected when constructing `MacOptions`. Used by `mac()`.
    unprotected cose.Headers
    // Controls untagged cose for `MacOptions`. Used by `mac()`.
    untagged_cose bool
  }

  // SignOptions controls the signing of a CWT. The same fields as
  // `cose.Sign1Options` plus a CWT-specific `tagged_cwt` flag controlling
  // the outer tag 61 wrapper.
  pub struct SignOptions {
  pub:
    // Set external aad when constructing `SignOptions`. Used by `sign()`.
    external_aad []u8
    // Set protected when constructing `SignOptions`. Used by `sign()`.
    protected cose.Headers

    // tagged_cwt wraps the COSE message in CBOR tag 61. The default is
    // `true`. RFC 8392 §6 RECOMMENDS the tag for self-describing
    // payloads but allows omitting it when the context already
    // disambiguates.
    tagged_cwt bool
    // Set unprotected when constructing `SignOptions`. Used by `sign()`.
    unprotected cose.Headers

    // untagged_cose disables the inner COSE tag 18 wrapper. The default
    // (tagged) is what every interop test in RFC 8392 uses.
    untagged_cose bool
  }

  // TextClaimEntry is one (text label, value) pair.
  pub struct TextClaimEntry {
  pub:
    // Label of `TextClaimEntry`. Example initializer: `label: 'private'`.
    label string
    // Value stored in this `TextClaimEntry` entry, represented by `cbor.Value`. TextClaimEntry is one (text label, value) pair.
    value cbor.Value
  }

  // VerifyMacOptions mirrors MacOptions for the verification side.
  pub struct VerifyMacOptions {
  pub:
    // Set external aad when constructing `VerifyMacOptions`. Used by `verify_mac()`.
    external_aad []u8
  }

  // VerifyOptions mirrors SignOptions for the verification side.
  pub struct VerifyOptions {
  pub:
    // Set external aad when constructing `VerifyOptions`. Used by `verify()`.
    external_aad []u8
  }
