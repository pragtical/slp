import std/base64

## This module implements a base64 encoder and decoder.
module base64

  ## Encodes `s` into base64 representation.
  proc encode*(s: openArray[T], safe = false): string
  ## Encodes `s` into base64 representation. `encode("Hello World") == "SGVsbG8gV29ybGQ="`.
  proc encode*(s: openArray[T], safe = false): string
  ## Construct a byte-indexed lookup table for mapping Base64 characters to decoded values.
  proc initDecodeTable*(): array[256, char]

  ## Decodes string `s` in base64 representation back into its original form. The initial whitespace is skipped.
  proc decode*(s: string): string
