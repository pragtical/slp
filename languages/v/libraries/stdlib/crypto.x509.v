// Use `import crypto.x509` for x509 support. The module provides `parse_der`, `parse_pem` and `Certificate`.
module x509

  // Well-known attribute OIDs.
  pub const oid_common_name
  // Oid organization in `crypto.x509`, defined as `'2.5.4.10'`.
  pub const oid_organization
  // Oid san in `crypto.x509`, defined as `'2.5.29.17'`.
  pub const oid_san

  // check_host checks a DNS hostname against SAN identities, with legacy CN fallback
  // only when the SAN extension is absent. Wildcards match one leftmost label.
  // It does not verify signatures, trust, validity periods, or IP address identities.
  pub fn (s Certificate) check_host(name string) !

  // common_name returns the subject CN, or '' if absent.
  pub fn (s Certificate) common_name() string

  // organization returns the subject O, or '' if absent.
  pub fn (s Certificate) organization() string

  // parse_der parses one complete DER-encoded certificate without verifying its signature.
  pub fn parse_der(der []u8) !Certificate

  // parse_pem parses the first CERTIFICATE block of PEM text.
  pub fn parse_pem(pem_text string) !Certificate

  // Certificate is a parsed X.509 certificate: identity (issuer/subject),
  // validity window, and DNS names from the subject alternative names. It is
  // the V-idiomatic equivalent of the parsing half of Go's crypto/x509.
  // Chain building and full verification are follow-ups (they need the trust
  // store design of #28405); check_host covers the hostname step.
  pub struct Certificate {
  pub:
    // DNS names of `Certificate`. Used by `check_host()`.
    dns_names []string
    // Whether `Certificate` has san. Used by `check_host()`.
    has_san bool

    // OID string -> value, e.g. '2.5.4.3'
    issuer map[string]string
    // Not after of `Certificate`. Returned by `x509.parse_der()` and `x509.parse_pem()`.
    not_after time.Time
    // Not before of `Certificate`. Returned by `x509.parse_der()` and `x509.parse_pem()`.
    not_before time.Time
    // Raw of `Certificate`. Iterate over `obj.raw` or inspect `obj.raw.len` before indexing.
    raw []u8
    // Serial of `Certificate`. Iterate over `obj.serial` or inspect `obj.serial.len` before indexing.
    serial []u8
    // Subject of `Certificate`. Used by `common_name()` and `organization()`.
    subject map[string]string
    // Version of `Certificate`. Returned by `x509.parse_der()` and `x509.parse_pem()`.
    version int
  }
