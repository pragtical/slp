// The sha1 package provides constraints and definitions from `crypto/sha1`.
// Import with `import "crypto/sha1"`.
package sha1

// The size of a SHA-1 checksum in bytes.
Size: 20

// The blocksize of SHA-1 in bytes.
BlockSize: 64

// Sum returns the SHA-1 checksum of the data.
Sum: func(data: bytes | string) -> bytes
