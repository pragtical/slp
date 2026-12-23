// The md5 package provides constraints and definitions from `crypto/md5`.
// Import with `import "crypto/md5"`.
package md5

// The size of an MD5 checksum in bytes.
Size: 16

// The blocksize of MD5 in bytes.
BlockSize: 64

// Sum returns the MD5 checksum of the data.
Sum: func(data: bytes | string) -> bytes
