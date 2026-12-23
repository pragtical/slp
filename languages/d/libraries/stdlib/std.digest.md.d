import std.digest.md;
/// Compute the MD5 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto md5Of(T...)(T data);
