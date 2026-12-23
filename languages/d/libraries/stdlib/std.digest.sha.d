import std.digest.sha;

/// Template API SHA1/SHA2 implementation. Supports: SHA-1, SHA-224, SHA-256, SHA-384, SHA-512, SHA-512/224 and SHA-512/256.
struct SHA(uint hashBlockSize, uint digestSize);
/// Compute the SHA1 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha1Of(T...)(T data);
/// Compute the SHA224 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha224Of(T...)(T data);
/// Compute the SHA256 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha256Of(T...)(T data);
/// Compute the SHA384 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha384Of(T...)(T data);
/// Compute the SHA512 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha512Of(T...)(T data);
/// Compute the SHA512/224 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha512_224Of(T...)(T data);
/// Compute the SHA512/256 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto sha512_256Of(T...)(T data);
