import std.digest;

/// This is a convenience function which returns an initialized digest, so it's not necessary to call start manually.
Hash makeDigest(Hash)();

/// Used to convert a hash value (a static or dynamic array of ubytes) to a string. Can be used with the OOP and with the template API.
char[num*2] toHexString(Order order = Order.increasing, size_t num, LetterCase letterCase = LetterCase.upper);

/// Used to convert a hash value (a static or dynamic array of ubytes) to a string. Can be used with the OOP and with the template API.
char[num*2] toHexString(LetterCase letterCase, Order order = Order.increasing, size_t num)(in ubyte[num] digest);

/// Used to convert a hash value (a static or dynamic array of ubytes) to a string. Can be used with the OOP and with the template API.
string toHexString(Order order = Order.increasing, LetterCase letterCase = LetterCase.upper);

/// Used to convert a hash value (a static or dynamic array of ubytes) to a string. Can be used with the OOP and with the template API.
string toHexString(LetterCase letterCase, Order order = Order.increasing)(in ubyte[] digest);

/// Wraps a template API hash struct into a Digest interface. Modules providing digest implementations will usually provide an alias for this template (e.g. MD5Digest, SHA1Digest, ...).
class WrapperDigest(T);

/// Securely compares two digest representations while protecting against timing attacks. Do not use `==` to compare digest representations.
bool secureEqual(R1, R2)(R1 r1, R2 r2);

/// Validates a hex string.
bool isHexString(String)(String hex);

/// Converts a hex text string to a range of bytes.
auto fromHexStringAsRange(String)(String hex);

/// Converts a hex text string to a range of bytes.
ubyte[] fromHexString(String)(String hex);
