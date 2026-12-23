// Package recorded by ``. Access this field on the builtins package’s `` value.
package builtin

// Append values to a slice. Use the returned slice because its backing array may change.
func append(slice []T, elems ...T) []T
// Return the capacity of a slice or buffered channel. For slices `len(s)` can be smaller
// than `cap(s)`.
func cap(v T) int
// Remove every map entry or reset the elements of a slice to their zero values.
func clear(t T)
// Signal that no more values will be sent on a channel. Closing a closed channel panics.
func close(c chan<- T)
// Copy as many elements as fit in both slices and return the count. Overlapping slices are
// allowed.
func copy(dst, src []T) int
// Remove a map key. A missing key or nil map is harmless.
func delete(m map[K]V, key K)

// Read the element count, or the byte length of a string.
func len(v T) int

// Initialize a slice, map or channel with the specified size.
func make(T, size ...int) T
// Allocate storage and return a pointer. For example, `new(int)` points to an integer
// initialized to zero.
func new(T) *T
// Stop ordinary control flow and unwind deferred calls. Return an error for expected
// failures.
func panic(v any)
// Call directly inside a deferred function to intercept a panic in the same goroutine.
func recover() any
