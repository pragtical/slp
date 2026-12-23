// Package weak provides ways to safely reference memory weakly, that is, without preventing its reclamation.
package weak // import "weak"

// Pointer is a weak pointer to a value of type T.
type Pointer struct{}

  // Value returns the original pointer used to create the weak pointer. It returns nil if the value pointed to by the original pointer was reclaimed by the garbage collector. If a weak pointer points to an object with a finalizer, then Value will return nil as soon as the object's finalizer is queued for execution.
  func (v Pointer) Value() *T

// Make creates a weak pointer from a pointer to some value of type T.
func Make(ptr *T) Pointer[T]
