import std.digest.ripemd;
/// Compute the RIPEMD160 digest of the supplied input. Use the digest module’s hexadecimal conversion helper to display the returned bytes.
auto ripemd160Of(T...)(T data);
