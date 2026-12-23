// Package heap provides heap operations for any type that implements heap.Interface.
package heap // import "container/heap"

// The Interface type describes the requirements for a type using the routines in this package. Any type that implements it may be used as a min-heap with the following invariants (established after [Init] has been called or if the data is empty or sorted):
type Interface struct{}

  // add x as element Len()
  func (v Interface) Push(x any)

  // remove and return element Len() - 1.
  func (v Interface) Pop() any

// Init establishes the heap invariants required by the other routines in this package. Init is idempotent with respect to the heap invariants and may be called whenever the heap invariants may have been invalidated. The complexity is O(n) where n = h.Len().
func Init(h Interface)

// Push pushes the element x onto the heap. The complexity is O(log n) where n = h.Len().
func Push(h Interface, x any)

// Pop removes and returns the minimum element (according to Less) from the heap. The complexity is O(log n) where n = h.Len(). Pop is equivalent to [Remove](h, 0).
func Pop(h Interface) any

// Remove removes and returns the element at index i from the heap. The complexity is O(log n) where n = h.Len().
func Remove(h Interface, i int) any

// Fix re-establishes the heap ordering after the element at index i has changed its value. Changing the value of the element at index i and then calling Fix is equivalent to, but less expensive than, calling [Remove](h, i) followed by a Push of the new value. The complexity is O(log n) where n = h.Len().
func Fix(h Interface, i int)
