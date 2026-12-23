import std/sha1

## [SHA-1 (Secure Hash Algorithm 1)](https://en.wikipedia.org/wiki/SHA-1) is a cryptographic hash function which takes an input and produces a 160-bit (20-byte) hash value known as a message digest.
module sha1

  ## Creates a `Sha1State`.
  proc newSha1State*(): Sha1State

  ## Updates the `Sha1State` with `data`.
  proc update*(ctx: var Sha1State, data: openArray[char])

  ## Finalizes the `Sha1State` and returns a `Sha1Digest`.
  proc finalize*(ctx: var Sha1State): Sha1Digest

  ## Generates a `SecureHash` from `str`.
  proc secureHash*(str: openArray[char]): SecureHash

  ## Generates a `SecureHash` from a file.
  proc secureHashFile*(filename: string): SecureHash

  ## Converts a string `hash` to a `SecureHash`.
  proc parseSecureHash*(hash: string): SecureHash

  ## Checks if a string is a valid sha1 hash sum.
  proc isValidSha1Hash*(s: string): bool
