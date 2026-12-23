// The sha256 package provides constraints and definitions from `crypto/sha256`.
// Import with `import "crypto/sha256"`.
package sha256

// The size of a SHA256 checksum in bytes.
Size: 32

// The size of a SHA224 checksum in bytes.
Size224: 28

// The blocksize of SHA256 and SHA224 in bytes.
BlockSize: 64

// Sum256 returns the SHA256 checksum of the data.
Sum256: func(data: bytes | string) -> bytes

// Sum224 returns the SHA224 checksum of the data.
Sum224: func(data: bytes | string) -> bytes
