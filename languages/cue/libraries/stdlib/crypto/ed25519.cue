// The ed25519 package provides constraints and definitions from `crypto/ed25519`.
// Import with `import "crypto/ed25519"`.
package ed25519

// PublicKeySize is the size of a public key in bytes.
PublicKeySize: 32

// Valid verifies the provided signature of the message using the public key.
// An error is returned if and only if an invalid public key is provided.
Valid: (func(message: bytes | string, signature: bytes | string) -> validator(bytes | string)) | (func(publicKey: bytes | string, message: bytes | string, signature: bytes | string) -> bool)
