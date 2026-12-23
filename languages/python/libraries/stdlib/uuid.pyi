"""
UUID objects (universally unique identifiers) according to RFC 4122/9562.
"""

class SafeUUID(Enum):
  """
  An enumeration.
  """

  safe: int
  """
  Declared as `safe = 0`.
  """

  unsafe: int
  """
  Declared as `unsafe = -1`.
  """

  unknown: None
  """
  Declared as `unknown = None`.
  """

class UUID:
  """
  Instances of the UUID class represent UUIDs as specified in RFC 4122. UUID objects are immutable, hashable, and usable as dictionary keys. Converting a UUID to a string with str() yields something in the form '12345678-1234-1234-1234-123456789abc'.
  """

  is_safe: SafeUUID
  """
  An enumeration of `SafeUUID` which indicates whether the platform generated the UUID in a multiprocessing-safe way.
  """

  int: builtins.int
  """
  The UUID as a 128-bit integer.
  """

  bytes: builtins.bytes
  """
  The UUID as a 16-byte `bytes` object (containing the six integer fields in big-endian byte order).
  """

  bytes_le: builtins.bytes
  """
  The UUID as a 16-byte `bytes` object (with *time_low*, *time_mid*, and *time_hi_version* in little-endian byte order).
  """

  clock_seq: builtins.int
  """
  Returns `(self.clock_seq_hi_variant & 63) << 8 | self.clock_seq_low`.
  """

  clock_seq_hi_variant: builtins.int
  """
  Returns `self.int >> 56 & 255`.
  """

  clock_seq_low: builtins.int
  """
  Returns `self.int >> 48 & 255`.
  """

  fields: _FieldsType
  """
  Fields exposed by `UUID`. Read it from the instance as `obj.fields`.
  """

  hex: str
  """
  The UUID as a 32-character lowercase hexadecimal string.
  """

  node: builtins.int
  """
  Returns `self.int & 281474976710655`.
  """

  time: builtins.int
  """
  Time exposed by `UUID`. Read it from the instance as `obj.time`.
  """

  time_hi_version: builtins.int
  """
  Returns `self.int >> 64 & 65535`.
  """

  time_low: builtins.int
  """
  Returns `self.int >> 96`.
  """

  time_mid: builtins.int
  """
  Returns `self.int >> 80 & 65535`.
  """

  urn: str
  """
  The UUID as a URN as specified in `9562`.
  """

  variant: str
  """
  The UUID variant, which determines the internal layout of the UUID. This will be one of the constants `RESERVED_NCS`, `RFC_4122`,
  """

  version: builtins.int | None
  """
  The UUID version number (1 through 8, meaningful only when the variant is
  """

def getnode() -> int:
  """
  Get the hardware address as a 48-bit positive integer.
  """
  ...

def uuid1(node: int | None=None, clock_seq: int | None=None) -> UUID:
  """
  Generate a UUID from a host ID, sequence number, and the current time. If 'node' is not given, getnode() is used to obtain the hardware address. If 'clock_seq' is given, it is used as the sequence number; otherwise a random 14-bit sequence number is chosen.
  """
  ...

def uuid6(node: int | None=None, clock_seq: int | None=None) -> UUID:
  """
  Similar to :func:`uuid1` but where fields are ordered differently for improved DB locality.
  """
  ...

def uuid7() -> UUID:
  """
  Generate a UUID from a Unix timestamp in milliseconds and random bits.
  """
  ...

def uuid8(a: int | None=None, b: int | None=None, c: int | None=None) -> UUID:
  """
  Generate a UUID from three custom blocks.
  """
  ...

def uuid3(namespace: UUID, name: str | bytes) -> UUID:
  """
  Generate a UUID from the MD5 hash of a namespace UUID and a name.
  """
  ...

def uuid3(namespace: UUID, name: str) -> UUID:
  """
  Generate a UUID from the MD5 hash of a namespace UUID and a name.
  """
  ...

def uuid4() -> UUID:
  """
  Generate a random UUID.
  """
  ...

def uuid5(namespace: UUID, name: str | bytes) -> UUID:
  """
  Generate a UUID from the SHA-1 hash of a namespace UUID and a name.
  """
  ...

def uuid5(namespace: UUID, name: str) -> UUID:
  """
  Generate a UUID from the SHA-1 hash of a namespace UUID and a name.
  """
  ...

NIL: UUID
"""
A special form of UUID that is specified to have all 128 bits set to zero according to RFC 9562, §5.9.
"""

MAX: UUID
"""
A special form of UUID that is specified to have all 128 bits set to one according to RFC 9562, §5.10.
"""

NAMESPACE_DNS: UUID
"""
When this namespace is specified, the *name* string is a fully qualified domain name.
"""

NAMESPACE_URL: UUID
"""
When this namespace is specified, the *name* string is a URL.
"""

NAMESPACE_OID: UUID
"""
When this namespace is specified, the *name* string is an ISO OID.
"""

NAMESPACE_X500: UUID
"""
When this namespace is specified, the *name* string is an X.500 DN in DER or a text output format.
"""

RESERVED_NCS: LiteralString
"""
Reserved for NCS compatibility.
"""

RFC_4122: LiteralString
"""
Specifies the UUID layout given in `4122`. This constant is kept for backward compatibility even though `4122` has been superseded by `9562`.
"""

RESERVED_MICROSOFT: LiteralString
"""
Reserved for Microsoft compatibility.
"""

RESERVED_FUTURE: LiteralString
"""
Reserved for future definition.
"""

def main() -> None:
  """
  Run the uuid command line interface.
  """
  ...
