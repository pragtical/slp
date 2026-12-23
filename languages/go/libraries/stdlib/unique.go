// The unique package provides facilities for canonicalizing ("interning") comparable values.
package unique // import "unique"

// Handle is a globally unique identity for some value of type T.
type Handle struct{}

  // Value returns a shallow copy of the T value that produced the Handle. Value is safe for concurrent use by multiple goroutines.
  func (v Handle) Value() T

// Make returns a globally unique handle for a value of type T. Handles are equal if and only if the values used to produce them are equal. Make is safe for concurrent use by multiple goroutines.
func Make(value T) Handle[T]
