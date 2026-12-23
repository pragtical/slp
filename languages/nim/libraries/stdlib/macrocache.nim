import std/macrocache

## This module provides an API for macros to collect compile-time information across module boundaries. It should be used instead of global `{.compileTime.}` variables as those break incremental compilation.
module macrocache

  ## Returns the value of a counter `c`.
  proc value*(c: CacheCounter): int

  ## Increments the counter `c` with the value `by`.
  proc inc*(c: CacheCounter; by = 1)

  ## Adds `value` to `s`.
  proc add*(s: CacheSeq; value: NimNode)

  ## Adds `value` to `s`.
  proc incl*(s: CacheSeq; value: NimNode)

  ## Returns the length of `s`.
  proc len*(s: CacheSeq): int

  ## Iterates over each item in `s`.
  iterator items*(s: CacheSeq): NimNode

  ## Returns the number of elements in `t`.
  proc len*(t: CacheTable): int

  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: CacheTable; key: string): bool

  ## Alias of [hasKey][hasKey(CacheTable, string)] for use with the `in` operator.
  proc contains*(t: CacheTable; key: string): bool

  ## Iterates over all `(key, value)` pairs in `t`.
  iterator pairs*(t: CacheTable): (string, NimNode)
