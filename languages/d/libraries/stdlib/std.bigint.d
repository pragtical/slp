import std.bigint;

/// Params: x = The `BigInt` to convert to a decimal `string`.
string toDecimalString(const(BigInt) x);

/// Params: x = The `BigInt` to convert to a hexadecimal `string`.
string toHex(const(BigInt) x);

/// Finds the quotient and remainder for the given dividend and divisor in one operation.
void divMod(const BigInt dividend, const BigInt divisor, out BigInt quotient, out BigInt remainder);

/// Fast power modulus calculation for `BigInt` operands. Params: base = the base `BigInt` operand. exponent = the exponent `BigInt` to raise `base` by. modulus = the `BigInt` modulus to use for the modular exponentiation. Returns: The power modulus value of (base ^ exponent) % modulus.
BigInt powmod(BigInt base, BigInt exponent, BigInt modulus);
