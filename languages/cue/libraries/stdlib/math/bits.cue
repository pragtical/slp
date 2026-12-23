// The bits package provides constraints and definitions from `math/bits`.
// Import with `import "math/bits"`.
package bits

// Lsh sets and returns x shifted left by n bits.
Lsh: func(x: int, n: int) -> int

// Rsh sets and returns x shifted right by n bits.
Rsh: func(x: int, n: int) -> int

// At returns the value of the i'th bit of x.
At: func(x: int, i: int) -> int

// Set sets and returns x with x's i'th bit set to b (0 or 1).
// That is, if b is 1 Set returns x with its i'th bit set;
// if b is 0 Set returns x with its i'th bit cleared.
Set: func(x: int, i: int, bit: int) -> int

// And sets and returns a to the bitwise "and" of a and b.
And: func(a: int, b: int) -> int

// Or sets and returns a to the bitwise "or" of a and b (a | b in Go).
Or: func(a: int, b: int) -> int

// Xor sets and returns a to the bitwise xor of a and b (a ^ b in Go).
Xor: func(a: int, b: int) -> int

// Clear sets and returns a to the bitwise "and not" of a and b (a &^ b in Go).
Clear: func(a: int, b: int) -> int

// OnesCount returns the number of one bits ("population count") in x.
OnesCount: func(x: int) -> int

// Len returns the length of the absolute value of x in bits. The bit length
// of 0 is 0.
Len: func(x: int) -> int
