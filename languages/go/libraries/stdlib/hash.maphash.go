// Package maphash provides hash functions on byte sequences and comparable values.
package maphash // import "hash/maphash"

// A Hasher defines the interface between a hash-based container and its elements. It provides a hash function and an equivalence relation over values of type T, enabling those values to be inserted in hash tables and similar data structures.
type Hasher struct{}

  // Hash for `Hasher`. See [the package reference](https://pkg.go.dev/hash/maphash#Hasher.Hash).
  func (v Hasher) Hash(*Hash, T)

  // Equal for `Hasher`. Returns `bool`.
  func (v Hasher) Equal(x, y T) bool

// ComparableHasher is an implementation of [Hasher] whose Equal(x, y) method is consistent with x == y.
type ComparableHasher struct{}

  // Hash for `ComparableHasher`. See [the package reference](https://pkg.go.dev/hash/maphash#ComparableHasher.Hash).
  func (v ComparableHasher) Hash(h *Hash, v T)

  // Equal for `ComparableHasher`. Returns `bool`.
  func (v ComparableHasher) Equal(x, y T) bool

// A Seed is a random value that selects the specific hash function computed by a [Hash]. If two Hashes use the same Seeds, they will compute the same hash values for any given input. If two Hashes use different Seeds, they are very likely to compute distinct hash values for any given input.
type Seed struct{}

// Bytes returns the hash of b with the given seed.
func Bytes(seed Seed, b []byte) uint64

// String returns the hash of s with the given seed.
func String(seed Seed, s string) uint64

// A Hash computes a seeded hash of a byte sequence.
type Hash struct{}

  // WriteByte adds b to the sequence of bytes hashed by h. It never fails; the error result is for implementing [io.ByteWriter].
  func (v Hash) WriteByte(b byte) error

  // Write adds b to the sequence of bytes hashed by h. It always writes all of b and never fails; the count and error result are for implementing [io.Writer].
  func (v Hash) Write(b []byte) (int, error)

  // WriteString adds the bytes of s to the sequence of bytes hashed by h. It always writes all of s and never fails; the count and error result are for implementing [io.StringWriter].
  func (v Hash) WriteString(s string) (int, error)

  // Seed returns h's seed value.
  func (v Hash) Seed() Seed

  // SetSeed sets h to use seed, which must have been returned by [MakeSeed] or by another [Hash.Seed] method. Two [Hash] objects with the same seed behave identically. Two [Hash] objects with different seeds will very likely behave differently. Any bytes added to h before this call will be discarded.
  func (v Hash) SetSeed(seed Seed)

  // Reset discards all bytes added to h. (The seed remains the same.)
  func (v Hash) Reset()

  // Sum64 returns h's current 64-bit value, which depends on h's seed and the sequence of bytes added to h since the last call to [Hash.Reset] or [Hash.SetSeed].
  func (v Hash) Sum64() uint64

  // Sum appends the hash's current 64-bit value to b. It exists for implementing [hash.Hash]. For direct calls, it is more efficient to use [Hash.Sum64].
  func (v Hash) Sum(b []byte) []byte

  // Size returns h's hash value size, 8 bytes.
  func (v Hash) Size() int

  // BlockSize returns h's block size.
  func (v Hash) BlockSize() int

  // Clone implements [hash.Cloner].
  func (v Hash) Clone() (hash.Cloner, error)

// MakeSeed returns a new random seed.
func MakeSeed() Seed

// Comparable returns the hash of comparable value v with the given seed such that Comparable(s, v1) == Comparable(s, v2) if v1 == v2. If v != v, then the resulting hash is randomly distributed.
func Comparable(seed Seed, v T) uint64

// WriteComparable adds x to the data hashed by h.
func WriteComparable(h *Hash, x T)
