import std/sysrand
## Use `import std/sysrand` for sysrand support. The module provides `urandom`.
module sysrand

  ## Fills `dest` with random bytes suitable for cryptographic use. If the call succeeds, returns `true`.
  proc urandom*(dest: var openArray[byte]): bool

  ## Returns random bytes suitable for cryptographic use.
  proc urandom*(size: Natural): seq[byte]
