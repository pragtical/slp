// Package hash provides interfaces for hash functions.
package hash // import "hash"

// Hash is the common interface implemented by all hash functions.
type Hash struct{}

  // Sum appends the current hash to b and returns the resulting slice. It does not change the underlying hash state.
  func (v Hash) Sum(b []byte) []byte

  // Reset resets the Hash to its initial state.
  func (v Hash) Reset()

  // Size returns the number of bytes Sum will return.
  func (v Hash) Size() int

  // BlockSize returns the hash's underlying block size. The Write method must be able to accept any amount of data, but it may operate more efficiently if all writes are a multiple of the block size.
  func (v Hash) BlockSize() int

// Hash32 is the common interface implemented by all 32-bit hash functions.
type Hash32 struct{}

  // Sum32 for `Hash32`. Returns `uint32`.
  func (v Hash32) Sum32() uint32

// Hash64 is the common interface implemented by all 64-bit hash functions.
type Hash64 struct{}

  // Sum64 for `Hash64`. Returns `uint64`.
  func (v Hash64) Sum64() uint64

// A Cloner is a hash function whose state can be cloned, returning a value with equivalent and independent state.
type Cloner struct{}

  // Clone for `Cloner`. Check the returned error before using the result.
  func (v Cloner) Clone() (Cloner, error)

// XOF (extendable output function) is a hash function with arbitrary or unlimited output length.
type XOF struct{}

  // Reset resets the XOF to its initial state.
  func (v XOF) Reset()

  // BlockSize returns the XOF's underlying block size. The Write method must be able to accept any amount of data, but it may operate more efficiently if all writes are a multiple of the block size.
  func (v XOF) BlockSize() int
