import std/md5

## Module for computing [MD5 checksums](https://en.wikipedia.org/wiki/MD5).
module md5
  ## Initializes an `MD5Context`.
  proc md5Init*(c: var MD5Context)
  ## Finishes the `MD5Context` and stores the result in `digest`.
  proc md5Final*(c: var MD5Context, digest: var MD5Digest)
  ## Updates the `MD5Context` with the `input` data.
  proc md5Update*(c: var MD5Context, input: cstring, len: int)

  ## Computes the `MD5Digest` value for a string `s`.
  proc toMD5*(s: string): MD5Digest

  ## Computes an MD5 value of `s` and returns its string representation.
  proc getMD5*(s: string): string

  ## Initializes an `MD5Context`.
  proc md5Init*(c: var MD5Context)

  ## Updates the `MD5Context` with the `input` data.
  proc md5Update*(c: var MD5Context, input: openArray[uint8])

  ## Finishes the `MD5Context` and stores the result in `digest`.
  proc md5Final*(c: var MD5Context, digest: var MD5Digest)
