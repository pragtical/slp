// Package hmac implements the Keyed-Hash Message Authentication Code (HMAC) as
// defined in U.S. Federal Information Processing Standards Publication 198.
//
// An HMAC is a cryptographic hash that uses a key to sign a message.
// The receiver verifies the hash by recomputing it using the same key.
// Import with `import "crypto/hmac"`.
package hmac

// Use `hmac.MD5` with the constraint `"MD5"`.
MD5: "MD5"

// Use `hmac.SHA1` with the constraint `"SHA1"`.
SHA1: "SHA1"

// Use `hmac.SHA224` with the constraint `"SHA224"`.
SHA224: "SHA224"

// Use `hmac.SHA256` with the constraint `"SHA256"`.
SHA256: "SHA256"

// Use `hmac.SHA384` with the constraint `"SHA384"`.
SHA384: "SHA384"

// Use `hmac.SHA512` with the constraint `"SHA512"`.
SHA512: "SHA512"

// Use `hmac.SHA512_224` with the constraint `"SHA512_224"`.
SHA512_224: "SHA512_224"

// Use `hmac.SHA512_256` with the constraint `"SHA512_256"`.
SHA512_256: "SHA512_256"

// Sign returns the HMAC signature of the data, using the provided key and hash function.
//
// Supported hash functions: "MD5", "SHA1", "SHA224", "SHA256", "SHA384", "SHA512", "SHA512_224",
// and "SHA512_256".
Sign: func(hashName: string, key: bytes | string, data: bytes | string) -> bytes
