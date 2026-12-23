import std/strtabs

## The ``strtabs`` module implements an efficient hash table that is a mapping from strings to strings. Supports a case-sensitive, case-insensitive and style-insensitive mode.
module strtabs
  ## Return the comparison policy of the string table. This determines whether case or spelling differences affect key lookup.
  proc mode*(t: StringTableRef): StringTableMode

  ## Iterates over every `(key, value)` pair in the table `t`.
  iterator pairs*(t: StringTableRef): tuple[key, value: string]

  ## Iterates over every key in the table `t`.
  iterator keys*(t: StringTableRef): string

  ## Iterates over every value in the table `t`.
  iterator values*(t: StringTableRef): string

  ## Returns the number of keys in `t`.
  proc len*(t: StringTableRef): int
  ## Returns true if `key` is in the table `t`.
  proc hasKey*(t: StringTableRef, key: string): bool

  ## Alias of `hasKey proc <#hasKey,StringTableRef,string>`_ for use with the `in` operator.
  proc contains*(t: StringTableRef, key: string): bool
  ## Creates a new empty string table.
  proc newStringTable*(mode: StringTableMode): owned(StringTableRef)
  ## Resets a string table to be empty again without changing the mode.
  proc clear*(s: StringTableRef, mode: StringTableMode)

  ## Resets a string table to be empty again without changing the mode.
  proc clear*(s: StringTableRef)

  ## Removes `key` from `t`.
  proc del*(t: StringTableRef, key: string)
