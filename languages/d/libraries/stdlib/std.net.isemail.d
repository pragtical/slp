import std.net.isemail;

/// Check that an email address conforms to RFCs 5321, 5322 and others.
EmailStatus isEmail(Char);

/// Params: statusCode = The `EmailStatusCode` to read Returns: A detailed string describing the given status code
string statusCodeDescription(EmailStatusCode statusCode);
/// Internal representation of a parsed token, including the information needed to distinguish it during conversion.
struct TokenImpl(Char);
/// Compare up to the specified number of leading elements and stop at the first mismatch. `"abc".compareFirstN("abcdef", 3) == 0`.
int compareFirstN(alias pred = "a < b", S1, S2);
/// Return whether the input satisfies the up to four hex chars condition.
bool isUpToFourHexChars(Char)(scope const(Char)[] s);
