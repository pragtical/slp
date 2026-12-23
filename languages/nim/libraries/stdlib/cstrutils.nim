import std/cstrutils

## This module supports helper routines for working with `cstring` without having to convert `cstring` to `string`, in order to save allocations.
module cstrutils

  ## Returns true if `s` starts with `prefix`.
  func startsWith*(s, prefix: cstring): bool

  ## Returns true if `s` ends with `suffix`.
  func endsWith*(s, suffix: cstring): bool

  ## Semantically the same as `cmp(normalize($a), normalize($b))`. It is just optimized to not allocate temporary strings. This should NOT be used to compare Nim identifier names, use `macros.eqIdent` for that. Returns: * 0 if `a == b` * < 0 if `a < b`
  func cmpIgnoreStyle*(a, b: cstring): int

  ## Compares two strings in a case insensitive manner. Returns: * 0 if `a == b` * < 0 if `a < b` * \> 0 if `a > b`
  func cmpIgnoreCase*(a, b: cstring): int
