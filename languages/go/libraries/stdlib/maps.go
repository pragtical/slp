// Package maps defines various functions useful with maps of any type.
package maps // import "maps"

// All returns an iterator over key-value pairs from m. The iteration order is not specified and is not guaranteed to be the same from one call to the next.
func All(m Map) iter.Seq2[K, V]

// Keys returns an iterator over keys in m. The iteration order is not specified and is not guaranteed to be the same from one call to the next.
func Keys(m Map) iter.Seq[K]

// Values returns an iterator over values in m. The iteration order is not specified and is not guaranteed to be the same from one call to the next.
func Values(m Map) iter.Seq[V]

// Insert adds the key-value pairs from seq to m. If a key in seq already exists in m, its value will be overwritten.
func Insert(m Map, seq iter.Seq2[K, V])

// Collect collects key-value pairs from seq into a new map and returns it.
func Collect(seq iter.Seq2[K, V]) map[K]V

// Equal reports whether two maps contain the same key/value pairs. Values are compared using ==.
func Equal(m1 M1, m2 M2) bool

// EqualFunc is like Equal, but compares values using eq. Keys are still compared with ==.
func EqualFunc(m1 M1, m2 M2, eq func(V1, V2) bool) bool

// Clone returns a copy of m. This is a shallow clone: the new keys and values are set using ordinary assignment.
func Clone(m M) M

// Copy copies all key/value pairs in src adding them to dst. When a key in src is already present in dst, the value in dst will be overwritten by the value associated with the key in src.
func Copy(dst M1, src M2)

// DeleteFunc deletes any key/value pairs from m for which del returns true.
func DeleteFunc(m M, del func(K, V) bool)
