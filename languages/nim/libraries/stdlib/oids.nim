import std/oids

## Nim OID support. An OID is a global ID that consists of a timestamp, a unique counter and a random value. This combination should suffice to produce a globally distributed unique ID.
module oids

  ## Generates the hash of an OID for use in hashtables.
  proc hash*(oid: Oid): Hash
  ## Interpret a hexadecimal character as a digit when parsing an object identifier.
  proc hexbyte*(hex: char): int

  ## Parses an OID.
  proc parseOid*(str: cstring): Oid

  ## Generates a new OID.
  proc genOid*(): Oid

  ## Returns the generated timestamp of the OID.
  proc generatedTime*(oid: Oid): Time
