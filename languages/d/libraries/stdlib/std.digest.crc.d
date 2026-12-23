import std.digest.crc;

/// Generic Template API used for CRC32 and CRC64 implementations.
struct CRC(uint N, ulong P);
/// Compute the CRC32 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes. `buggy1 == "Hello World!".crc32Of()`.
ubyte[4] crc32Of(T...)(T data);
/// Compute the CRC64ECMA digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
ubyte[8] crc64ECMAOf(T...)(T data);
/// Compute the CRC64ISO digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
ubyte[8] crc64ISOOf(T...)(T data);
