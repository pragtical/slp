import std/enumutils
## Use `import std/enumutils` for enumutils support. The module provides `items`, `symbolRank` and `symbolName`.
module enumutils

  ## Iterates over an enum with holes.
  iterator items*(E: typedesc[T]): T

  ## Returns the index in which `a` is listed in `T`.
  template symbolRank*(a: T): int

  ## Returns the symbol name of an enum.
  func symbolName*(a: T): string
