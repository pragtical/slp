// The hex package provides constraints and definitions from `encoding/hex`.
// Import with `import "encoding/hex"`.
package hex

// EncodedLen returns the length of an encoding of n source bytes.
// Specifically, it returns n * 2.
EncodedLen: func(n: int) -> int

// DecodedLen returns the length of a decoding of x source bytes.
// Specifically, it returns x / 2.
DecodedLen: func(x: int) -> int

// Decode returns the bytes represented by the hexadecimal string s.
//
// Decode expects that s contains only hexadecimal
// characters and that s has even length.
// If the input is malformed, Decode returns
// the bytes decoded before the error.
Decode: func(s: string) -> bytes

// Dump returns a string that contains a hex dump of the given data. The format
// of the hex dump matches the output of `hexdump -C` on the command line.
Dump: func(data: bytes | string) -> string

// Encode returns the hexadecimal encoding of src.
Encode: func(src: bytes | string) -> string
