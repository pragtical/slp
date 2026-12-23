import std.digest.hmac;

/// Overload of HMAC to be used if H doesn't provide information about its block size.
struct HMAC(H, size_t hashBlockSize);
