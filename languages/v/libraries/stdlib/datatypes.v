// This module provides implementations of less frequently used, but still common data types.
module datatypes
  // Select one of the direction alternatives in `datatypes`. Pass to `datatypes.DoublyLinkedList.push_many()`.
  pub enum Direction

  // contains checks if an element with a given `value` is inside the BST.
  pub fn (s BSTree) contains(value T) bool

  // in_order_traversal traverses the BST in order, and returns the result as an array.
  pub fn (s BSTree) in_order_traversal() []T

  // insert give the possibility to insert an element in the BST.
  pub fn (s BSTree) insert(value T) bool

  // is_empty checks if the BST is empty
  pub fn (s BSTree) is_empty() bool

  // max return the max element inside the BST.
  // Time complexity O(N) if the BST is not balanced
  pub fn (s BSTree) max() !T

  // min return the minimum element in the BST.
  // Time complexity O(N) if the BST is not balanced.
  pub fn (s BSTree) min() !T

  // post_order_traversal traverses the BST in post order, and returns the result in an array.
  pub fn (s BSTree) post_order_traversal() []T

  // pre_order_traversal traverses the BST in pre order, and returns the result as an array.
  pub fn (s BSTree) pre_order_traversal() []T

  // remove removes an element with `value` from the BST.
  pub fn (s BSTree) remove(value T) bool

  // to_left returns the value of the node to the left of the node with `value` specified if it exists
  pub fn (s BSTree) to_left(value T) !T

  // to_right returns the value of the node to the right of the node with `value` specified if it exists
  pub fn (s BSTree) to_right(value T) !T

  // delete removes key, returning false if it was absent.
  pub fn (s BTree) delete(key K) bool

  // exists reports whether key is present.
  pub fn (s BTree) exists(key K) bool

  // get returns the value for key, or none if absent.
  pub fn (s BTree) get(key K) ?V

  // is_empty reports whether the tree holds no entries.
  pub fn (s BTree) is_empty() bool

  // iterate returns an entry iterator over lo <= k <= hi (snapshot semantics).
  pub fn (s BTree) iterate(lo K, hi K) BTreeIter[BTreeEntry[K, V]]

  // keys returns all keys in ascending order.
  pub fn (s BTree) keys() []K

  // len returns the number of entries.
  pub fn (s BTree) len() int

  // max_key returns the largest key, or none if empty.
  pub fn (s BTree) max_key() ?K

  // min_key returns the smallest key, or none if empty.
  pub fn (s BTree) min_key() ?K

  // range_keys returns the keys k with lo <= k <= hi, in ascending order.
  pub fn (s BTree) range_keys(lo K, hi K) []K

  // set inserts or replaces key with value.
  pub fn (s BTree) set(key K, value V)

  // next returns the next entry, or none when exhausted.
  pub fn (s BTreeIter) next() ?E

  // add inserts value, returning false if it was already present.
  pub fn (s BTreeSet) add(value V) bool

  // contains reports whether value is present.
  pub fn (s BTreeSet) contains(value V) bool

  // is_empty reports whether the set holds no elements.
  pub fn (s BTreeSet) is_empty() bool

  // len returns the number of elements.
  pub fn (s BTreeSet) len() int

  // max returns the largest element, or none if empty.
  pub fn (s BTreeSet) max() ?V

  // min returns the smallest element, or none if empty.
  pub fn (s BTreeSet) min() ?V

  // range returns the elements v with lo <= v <= hi, in ascending order.
  pub fn (s BTreeSet) range(lo V, hi V) []V

  // remove deletes value, returning false if it was absent.
  pub fn (s BTreeSet) remove(value V) bool

  // adds the element to bloom filter.
  pub fn (s BloomFilter) add(element T)

  // checks the element is exists.
  pub fn (s BloomFilter) exists(element T) bool

  // intersection returns the intersection of bloom filters.
  pub fn (s BloomFilter) intersection(r &BloomFilter[T]) !&BloomFilter[T]

  // array returns the elements in front-to-back order.
  pub fn (s Deque) array() []T

  // cap returns the current ring capacity (for tests and tuning).
  pub fn (s Deque) cap() int

  // is_empty reports whether the deque holds no elements.
  pub fn (s Deque) is_empty() bool

  // len returns the number of elements.
  pub fn (s Deque) len() int

  // peek_back returns the back element without removing it.
  pub fn (s Deque) peek_back() !T

  // peek_front returns the front element without removing it.
  pub fn (s Deque) peek_front() !T

  // pop_back removes and returns the back element, or an error if empty.
  // The vacated slot no longer retains the removed value.
  pub fn (s Deque) pop_back() !T

  // pop_front removes and returns the front element, or an error if empty.
  // The vacated slot no longer retains the removed value.
  pub fn (s Deque) pop_front() !T

  // push_back appends item at the back.
  pub fn (s Deque) push_back(item T)

  // push_front prepends item at the front.
  pub fn (s Deque) push_front(item T)

  // array returns a array representation of the linked list
  pub fn (s DoublyLinkedList) array() []T

  // back_iterator returns a new backwards iterator instance for the `list`.
  pub fn (s DoublyLinkedList) back_iterator() DoublyListIterBack[T]

  // delete removes index idx from the linked list and is safe to call
  // for any idx.
  pub fn (s DoublyLinkedList) delete(idx int)

  // first returns the first element of the linked list
  pub fn (s DoublyLinkedList) first() !T

  // index searches the linked list for item and returns the forward index
  // or none if not found.
  pub fn (s DoublyLinkedList) index(item T) !int

  // insert adds an element to the linked list at the given index
  pub fn (s DoublyLinkedList) insert(idx int, item T) !

  // is_empty checks if the linked list is empty
  pub fn (s DoublyLinkedList) is_empty() bool

  // iterator returns a new iterator instance for the `list`.
  pub fn (s DoublyLinkedList) iterator() DoublyListIter[T]

  // last returns the last element of the linked list
  pub fn (s DoublyLinkedList) last() !T

  // len returns the length of the linked list
  pub fn (s DoublyLinkedList) len() int

  // next implements the iter interface to use DoublyLinkedList with
  // V's `for x in list {` loop syntax.
  pub fn (s DoublyLinkedList) next() ?T

  // pop_back removes the last element of the linked list
  pub fn (s DoublyLinkedList) pop_back() !T

  // pop_front removes the last element of the linked list
  pub fn (s DoublyLinkedList) pop_front() !T

  // push_back adds an element to the end of the linked list
  pub fn (s DoublyLinkedList) push_back(item T)

  // push_front adds an element to the beginning of the linked list
  pub fn (s DoublyLinkedList) push_front(item T)

  // push_many adds array of elements to the beginning of the linked list
  pub fn (s DoublyLinkedList) push_many(elements []T, direction Direction)

  // str returns a string representation of the linked list
  pub fn (s DoublyLinkedList) str() string

  // next returns *the next* element of the list, or `none` when the end of the list is reached.
  // It is called by V's `for x in iter{` on each iteration.
  pub fn (s DoublyListIter) next() ?T

  // next returns *the previous* element of the list, or `none` when the start of the list is reached.
  // It is called by V's `for x in iter{` on each iteration.
  pub fn (s DoublyListIterBack) next() ?T

  // add_edge adds the directed edge from -> to (creating both endpoints).
  // Parallel edges are tolerated.
  pub fn (s Graph) add_edge(from T, to T)

  // add_node ensures v exists (isolated nodes need this; edge endpoints are
  // added implicitly).
  pub fn (s Graph) add_node(v T)

  // has_cycle reports whether the graph contains a directed cycle
  // (a self-loop counts).
  pub fn (s Graph) has_cycle() bool

  // successors returns an independent array of direct successors of v (empty if none).
  pub fn (s Graph) successors(v T) []T

  // topo_sort returns the nodes in dependency order (dependencies first).
  // Cyclic graphs are an error naming nodes that could not be ordered,
  // including successors blocked by a cycle.
  pub fn (s Graph) topo_sort() ![]T

  // array returns a array representation of the linked list
  pub fn (s LinkedList) array() []T

  // first returns the first element of the linked list
  pub fn (s LinkedList) first() !T

  // index returns the element at the given index of the linked list
  pub fn (s LinkedList) index(idx int) !T

  // insert adds an element to the linked list at the given index
  pub fn (s LinkedList) insert(idx int, item T) !

  // is_empty checks if the linked list is empty
  pub fn (s LinkedList) is_empty() bool

  // iterator returns a new iterator instance for the `list`.
  pub fn (s LinkedList) iterator() ListIter[T]

  // last returns the last element of the linked list
  pub fn (s LinkedList) last() !T

  // len returns the length of the linked list
  pub fn (s LinkedList) len() int

  // next implements the iteration interface to use LinkedList
  // with V's `for` loop syntax.
  pub fn (s LinkedList) next() ?T

  // pop removes the last element of the linked list
  pub fn (s LinkedList) pop() !T

  // prepend adds an element to the beginning of the linked list (equivalent to insert(0, item))
  pub fn (s LinkedList) prepend(item T)

  // push adds an element to the end of the linked list
  pub fn (s LinkedList) push(item T)

  // push adds an array of elements to the end of the linked list
  pub fn (s LinkedList) push_many(elements []T)

  // shift removes the first element of the linked list
  pub fn (s LinkedList) shift() !T

  // str returns a string representation of the linked list
  pub fn (s LinkedList) str() string

  // next returns the next element of the list, or `none` when the end of the list is reached.
  // It is called by V's `for x in iter{` on each iteration.
  pub fn (s ListIter) next() ?T

  // insert adds an element to the heap.
  pub fn (s MinHeap) insert(item T)

  // insert array of elements to the heap.
  pub fn (s MinHeap) insert_many(elements []T)

  // len returns the number of elements in the heap.
  pub fn (s MinHeap) len() int

  // peek gets the top-most element from the heap without removing it.
  pub fn (s MinHeap) peek() !T

  // pop removes the top-most element from the heap.
  pub fn (s MinHeap) pop() !T

  // pushpop pushes item and pops the smallest element (Python's
  // heapq.heappushpop). When item is the smallest, the heap is left untouched
  // and item is returned, so no sift work is needed; otherwise the old root is
  // returned and item takes its place.
  pub fn (s MinHeap) pushpop(item T) !T

  // replace pops the smallest element and pushes item afterwards (the reverse
  // order of pushpop, matching Python's heapq.heapreplace).
  pub fn (s MinHeap) replace(item T) !T

  // clear flushes out nodes and particles from the tree.
  pub fn (s Quadtree) clear()

  // create returns a new configurable root node for the tree.
  pub fn (s Quadtree) create(x f64, y f64, width f64, height f64, capacity int, depth int, level int) Quadtree

  // get_nodes recursively returns the subdivisions the tree has.
  pub fn (s Quadtree) get_nodes() []Quadtree

  // insert recursively adds a particle in the correct index of the tree.
  pub fn (s Quadtree) insert(p AABB)

  // retrieve recursively checks if a particle is in a specific index of the tree.
  pub fn (s Quadtree) retrieve(p AABB) []AABB

  // array returns a array representation of the queue
  pub fn (s Queue) array() []T

  // index returns the element at the given index of the queue
  pub fn (s Queue) index(idx int) !T

  // is_empty checks if the queue is empty
  pub fn (s Queue) is_empty() bool

  // last returns the tail of the queue (last element added)
  pub fn (s Queue) last() !T

  // len returns the length of the queue
  pub fn (s Queue) len() int

  // peek returns the head of the queue (first element added)
  pub fn (s Queue) peek() !T

  // pop removes the element at the head of the queue and returns it
  pub fn (s Queue) pop() !T

  // push adds an element to the tail of the queue
  pub fn (s Queue) push(item T)

  // str returns a string representation of the queue
  pub fn (s Queue) str() string

  // capacity returns the capacity of the ring buffer.
  pub fn (s RingBuffer) capacity() int

  // clear empties the ring buffer and all pushed elements.
  pub fn (s RingBuffer) clear()

  // is_empty returns `true` if the ring buffer is empty, `false` otherwise.
  pub fn (s RingBuffer) is_empty() bool

  // is_full returns `true` if the ring buffer is full, `false` otherwise.
  pub fn (s RingBuffer) is_full() bool

  // occupied returns the occupied capacity of the buffer.
  pub fn (s RingBuffer) occupied() int

  // pop returns the oldest element in the buffer.
  pub fn (s RingBuffer) pop() !T

  // pop_many returns `n` elements of the buffer starting with the oldest one.
  pub fn (s RingBuffer) pop_many(n u64) ![]T

  // push adds an element to the ring buffer.
  pub fn (s RingBuffer) push(element T) !

  // push_many pushes an array to the buffer.
  pub fn (s RingBuffer) push_many(elements []T) !

  // remaining returns the remaining capacity of the buffer.
  pub fn (s RingBuffer) remaining() int

  // adds the element to set, if it is not present already.
  pub fn (s Set) add(element T)

  // add_all adds the whole `elements` array to the set
  pub fn (s Set) add_all(elements []T)

  // array returns an array representation of the set
  pub fn (s Set) array() []T

  // delete all elements of set.
  pub fn (s Set) clear()

  // copy returns a copy of all the elements in the set.
  pub fn (s Set) copy() Set[T]

  // checks the element is exists.
  pub fn (s Set) exists(element T) bool

  // intersection returns the intersection of sets.
  pub fn (s Set) intersection(r Set[T]) Set[T]

  // is_empty checks whether the set is empty or not.
  pub fn (s Set) is_empty() bool

  // pick returns an arbitrary element of set, if set is not empty.
  pub fn (s Set) pick() !T

  // pop returns an arbitrary element and deleting it from set.
  pub fn (s Set) pop() !T

  // removes the element from set.
  pub fn (s Set) remove(element T)

  // rest returns the set consisting of all elements except for the arbitrary element.
  pub fn (s Set) rest() ![]T

  // size returns the number of elements in the set.
  pub fn (s Set) size() int

  // subset returns true if the set `r` is a subset of the set `l`.
  pub fn (s Set) subset(r Set[T]) bool

  // array returns a array representation of the stack
  pub fn (s Stack) array() []T

  // is_empty checks if the stack is empty
  pub fn (s Stack) is_empty() bool

  // len returns the length of the stack
  pub fn (s Stack) len() int

  // peek returns the top of the stack
  pub fn (s Stack) peek() !T

  // pop removes the element at the top of the stack and returns it
  pub fn (s Stack) pop() !T

  // push adds an element to the top of the stack
  pub fn (s Stack) push(item T)

  // str returns a string representation of the stack
  pub fn (s Stack) str() string

  // heapify builds a MinHeap from elements in O(n) using Floyd's
  // bottom-up heap construction (repeated insert would be O(n log n)).
  // It is the V-idiomatic equivalent of Python's heapq.heapify.
  pub fn heapify(elements []T) MinHeap[T]

  // new_bloom_filter creates a new bloom_filter. `table_size` should be greater than 0, and `num_functions` should be 1~16.
  pub fn new_bloom_filter(hash_func fn (T) u32, table_size int, num_functions int) !&BloomFilter[T]

  // new_bloom_filter_fast creates a new bloom_filter. `table_size` is 16384, and `num_functions` is 4.
  pub fn new_bloom_filter_fast(hash_func fn (T) u32) &BloomFilter[T]

  // new_btree creates an empty BTree.
  pub fn new_btree() &BTree[K, V]

  // new_btree_set creates an empty BTreeSet.
  pub fn new_btree_set() &BTreeSet[V]

  // new_deque creates an empty Deque.
  pub fn new_deque() Deque[T]

  // new_graph creates an empty Graph.
  pub fn new_graph() Graph[T]

  // new_ringbuffer creates an empty ring buffer of size `s`.
  pub fn new_ringbuffer(s int) RingBuffer[T]

  // nlargest returns the n largest elements of items in descending order
  // (Python's heapq.nlargest). k <= 0 yields an empty array; the input is
  // not modified. A min-heap of size k is maintained, so the cost is
  // O(len * log k).
  pub fn nlargest(n int, items []T) []T

  // nsmallest returns the n smallest elements of items in ascending order
  // (Python's heapq.nsmallest).
  pub fn nsmallest(n int, items []T) []T
  // Represents aabb in `datatypes`. Pass to `datatypes.Quadtree.insert()` and `datatypes.Quadtree.retrieve()`.
  pub struct AABB {
  pub:
    // Height of `AABB`. Example initializer: `height: 100`.
    height f64
    // Width of `AABB`. Example initializer: `width: 60`.
    width f64
    // X of `AABB`. Example initializer: `x: 100`.
    x f64
    // Y of `AABB`. Example initializer: `y: 50`.
    y f64
  }

  // Pure Binary Seach Tree implementation
  //
  // Pure V implementation of the Binary Search Tree
  // Time complexity of main operation O(log N)
  // Space complexity O(N)
  pub struct BSTree {
  }

  // BTree is an ordered map with logarithmic insert, lookup and delete. Keys
  // must have a total order consistent with `<` and `==`; floating-point NaN
  // keys are unsupported. Integer, other float and string keys work. It is
  // the V-idiomatic equivalent of Rust's `std::collections::BTreeMap`,
  // complementing the string-only builtin `SortedMap` and the unordered builtin
  // `map` and `datatypes.Set`.
  pub struct BTree {
  }

  // BTreeEntry is one key/value pair yielded by BTree iteration.
  pub struct BTreeEntry {
  pub:
    // Lookup key identifying the entry in `BTreeEntry`. Returned by `datatypes.BTree.iterate()`.
    key K
    // Value stored in this `BTreeEntry` entry, represented by `V`. Returned by `datatypes.BTree.iterate()`.
    value V
  }

  // BTreeIter iterates over BTree entries in ascending order.
  pub struct BTreeIter {
  }

  // BTreeSet is an ordered set built on BTree.
  pub struct BTreeSet {
  }

  // Deque is a double-ended queue: both ends support push and pop in amortized
  // O(1). It is ring-buffer backed, so unlike Queue it is also usable as a
  // stack or a palindrome buffer. Like Queue, it requires external
  // synchronization when shared between threads.
  pub struct Deque {
  }

  // DoublyLinkedList[T] represents a generic doubly linked list of elements, each of type T.
  pub struct DoublyLinkedList {
  pub:
    // Number of units tracked by `DoublyLinkedList`. Use this count when iterating over the corresponding data. Used by `is_empty()` and `push_back()`.
    len int
  }

  // DoublyListIter[T] is an iterator for DoublyLinkedList.
  // It starts from *the start* and moves forwards to *the end* of the list.
  // It can be used with V's `for x in iter {` construct.
  // One list can have multiple independent iterators, pointing to different positions/places in the list.
  // A DoublyListIter iterator instance always traverses the list from *start to finish*.
  pub struct DoublyListIter {
  }

  // DoublyListIterBack[T] is an iterator for DoublyLinkedList.
  // It starts from *the end* and moves backwards to *the start* of the list.
  // It can be used with V's `for x in iter {` construct.
  // One list can have multiple independent iterators, pointing to different positions/places in the list.
  // A DoublyListIterBack iterator instance always traverses the list from *finish to start*.
  pub struct DoublyListIterBack {
  }

  // Graph is a directed graph with topological sorting (Kahn's algorithm). It
  // is the V-idiomatic equivalent of Python's `graphlib`: the core of build
  // systems, DI containers and task schedulers. Node keys must be supported V map key types.
  pub struct Graph {
  }
  // Represents linked list in `datatypes`. Available operations include `array`, `first` and `index`.
  pub struct LinkedList {
  }

  // ListIter[T] is an iterator for LinkedList.
  // It can be used with V's `for x in iter {` construct.
  // One list can have multiple independent iterators, pointing to different positions/places in the list.
  // An iterator instance always traverses the list from start to finish.
  pub struct ListIter {
  }
  // Represents list node in `datatypes`. Refer to the type as `ListNode` in declarations that use this module.
  pub struct ListNode {
  }

  // MinHeap is a binary minimum heap data structure.
  pub struct MinHeap {
  }
  // Represents quadtree in `datatypes`. Available operations include `clear`, `create` and `get_nodes`.
  pub struct Quadtree {
  pub:
    // Capacity of `Quadtree`. Used by `insert()`.
    capacity int
    // Depth of `Quadtree`. Used by `insert()`.
    depth int
    // Level of `Quadtree`. Used by `insert()`.
    level int
    // Nodes of `Quadtree`. Used by `insert()` and `retrieve()`.
    nodes []Quadtree
    // Particles of `Quadtree`. Used by `insert()` and `retrieve()`.
    particles []AABB
    // Perimeter stored as `AABB` on `Quadtree`.
    perimeter AABB
  }
  // Represents queue in `datatypes`. Available operations include `array`, `index` and `is_empty`.
  pub struct Queue {
  }

  // RingBuffer represents a ring buffer also known as a circular buffer.
  pub struct RingBuffer {
  }
  // Represents set in `datatypes`. Available operations include `add`, `add_all` and `array`.
  pub struct Set {
  pub:
    // Elements of `Set`. Used by `exists()` and `add()`.
    elements map[T]u8
  }
  // Represents stack in `datatypes`. Available operations include `array`, `is_empty` and `len`.
  pub struct Stack {
  }
