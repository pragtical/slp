import std.uri;

/// Decodes the URI string encodedURI into a UTF-8 string and returns it. Escape sequences that resolve to reserved URI characters are not replaced. Escape sequences that resolve to the '#' character are not replaced.
string decode(Char)(scope const(Char)[] encodedURI);

/// Decodes the URI string encodedURI into a UTF-8 string and returns it. All escape sequences are decoded.
string decodeComponent(Char)(scope const(Char)[] encodedURIComponent);

/// Encodes the UTF-8 string uri into a URI and returns that URI. Any character not a valid URI character is escaped. The '#' character is not escaped.
string encode(Char)(scope const(Char)[] uri);

/// Encodes the UTF-8 string uriComponent into a URI and returns that URI. Any character not a letter, digit, or one of -_.!~*'() is escaped.
string encodeComponent(Char)(scope const(Char)[] uriComponent);

/// Does string s[] start with a URL? Returns: -1 it does not len it does, and s[0 .. len] is the slice of s[] that is that URL
ptrdiff_t uriLength(Char)(scope const(Char)[] s);

/// Does string s[] start with an email address? Returns: -1 it does not len it does, and s[0 .. i] is the slice of s[] that is that email address References: RFC2822
ptrdiff_t emailLength(Char)(scope const(Char)[] s);
