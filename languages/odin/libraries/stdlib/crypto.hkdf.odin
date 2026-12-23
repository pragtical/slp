import "core:crypto/hkdf"

// Use `import "core:crypto/hkdf"` for hkdf support. The module provides `expand`, `extract` and `extract_and_expand`.
package hkdf

  // expand derives output keying material (OKM) via the HKDF-Expand algorithm, with the specified hash function, pseudorandom key (PRK), and optional info. The dst buffer must be less-than-or-equal to 255 HMAC tags.
  expand :: proc(algorithm: hash.Algorithm, prk, info, dst: []byte)

  // extract derives a pseudorandom key (PRK) via the HKDF-Extract algorithm, with the specified hash function, salt, and input keying material (IKM). It requires that the dst buffer be the HMAC tag size for the specified hash function.
  extract :: proc(algorithm: hash.Algorithm, salt, ikm, dst: []byte)

  // extract_and_expand derives output keying material (OKM) via the HKDF-Extract and HKDF-Expand algorithms, with the specified has function, salt, input keying material (IKM), and optional info. The dst buffer must be less-than-or-equal to 255 HMAC tags.
  extract_and_expand :: proc(algorithm: hash.Algorithm, salt, ikm, info, dst: []byte)
