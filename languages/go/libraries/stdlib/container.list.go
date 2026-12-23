// Package list implements a doubly linked list.
package list // import "container/list"

// Element is an element of a linked list.
type Element struct{}

  // The value stored with this element.
  Value any

  // Next returns the next list element or nil.
  func (v Element) Next() *Element

  // Prev returns the previous list element or nil.
  func (v Element) Prev() *Element

// List represents a doubly linked list. The zero value for List is an empty list ready to use.
type List struct{}

  // Init initializes or clears list l.
  func (v List) Init() *List

  // Len returns the number of elements of list l. The complexity is O(1).
  func (v List) Len() int

  // Front returns the first element of list l or nil if the list is empty.
  func (v List) Front() *Element

  // Back returns the last element of list l or nil if the list is empty.
  func (v List) Back() *Element

  // Remove removes e from l if e is an element of list l. It returns the element value e.Value. The element must not be nil.
  func (v List) Remove(e *Element) any

  // PushFront inserts a new element e with value v at the front of list l and returns e.
  func (v List) PushFront(v any) *Element

  // PushBack inserts a new element e with value v at the back of list l and returns e.
  func (v List) PushBack(v any) *Element

  // InsertBefore inserts a new element e with value v immediately before mark and returns e. If mark is not an element of l, the list is not modified. The mark must not be nil.
  func (v List) InsertBefore(v any, mark *Element) *Element

  // InsertAfter inserts a new element e with value v immediately after mark and returns e. If mark is not an element of l, the list is not modified. The mark must not be nil.
  func (v List) InsertAfter(v any, mark *Element) *Element

  // MoveToFront moves element e to the front of list l. If e is not an element of l, the list is not modified. The element must not be nil.
  func (v List) MoveToFront(e *Element)

  // MoveToBack moves element e to the back of list l. If e is not an element of l, the list is not modified. The element must not be nil.
  func (v List) MoveToBack(e *Element)

  // MoveBefore moves element e to its new position before mark. If e or mark is not an element of l, or e == mark, the list is not modified. The element and mark must not be nil.
  func (v List) MoveBefore(e, mark *Element)

  // MoveAfter moves element e to its new position after mark. If e or mark is not an element of l, or e == mark, the list is not modified. The element and mark must not be nil.
  func (v List) MoveAfter(e, mark *Element)

  // PushBackList inserts a copy of another list at the back of list l. The lists l and other may be the same. They must not be nil.
  func (v List) PushBackList(other *List)

  // PushFrontList inserts a copy of another list at the front of list l. The lists l and other may be the same. They must not be nil.
  func (v List) PushFrontList(other *List)

// New returns an initialized list.
func New() *List
