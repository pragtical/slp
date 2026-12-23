/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// A contiguous sequence that grows dynamically. Reserve space up front if repeated appends
  /// would invalidate pointers.
  class vector {
    /// Start with an empty sequence, for example `std::vector<int> values;`.
    vector();

    /// Construct `count` default-inserted elements. With the default allocator,
    /// `std::vector<int> counts(5)` starts with five zeroes.
    explicit vector(size_type count, const Allocator& alloc = Allocator());

    /// Make `count` copies of `value`. Use parentheses for repetition, as in
    /// `std::vector<int> flags(8, -1)`. Braces select the list overload.
    vector(size_type count, const T& value, const Allocator& alloc = Allocator());

    /// Copy the half-open range `[first, last)`. The iterators must belong to
    /// the same sequence and the end must be reachable from the beginning.
    vector(InputIt first, InputIt last, const Allocator& alloc = Allocator());

    /// Copy the elements of a braced list, for example `std::vector<int> ids{1, 3}`.
    vector(std::initializer_list<T> init, const Allocator& alloc = Allocator());

    /// Copy the elements so later writes through either vector are independent.
    vector(const vector& other);

    /// Transfer storage from `other`. Its state remains valid after the move.
    vector(vector&& other);

    /// Number of elements currently stored.
    size_type size();

    /// Test whether the container has no elements.
    bool empty();

    /// Access an element with bounds checking.
    T& at(size_type index);

    /// Get an iterator to the beginning of the range.
    iterator begin();

    /// Get the past-the-end iterator. It cannot be dereferenced.
    iterator end();
    /// Access an end element by reference. Check `empty()` first.
    T& front();
    /// Access an end element by reference. Check `empty()` first.
    T& back();
    /// Borrow the underlying contiguous storage. Keep the owner alive and avoid operations that
    /// reallocate it.
    T* data();
    /// Erase every element and leave the container empty.
    void clear();

    /// Append a copy of *item* to the end of the container.
    void push_back(const T &item);
    /// Remove the final element. Read `back()` first if you need the value.
    void pop_back();

    /// Request storage for at least the given capacity without changing the size.
    void reserve(size_type capacity);
    /// Return the number of elements that fit before a new allocation is needed.
    size_type capacity();
    /// Grow or shrink the sequence to the requested number of elements. Shrinking destroys
    /// trailing elements.
    void resize(size_type size);
    /// Add an element. For unique keys inspect the returned insertion status to detect a
    /// duplicate.
    iterator insert(const_iterator pos, const T &item);
    /// Remove the selected element or key. Iterators to erased elements become invalid.
    iterator erase(const_iterator pos);

    /// Construct a new element at the end using the forwarded arguments.
    T& emplace_back(Args&&... args);
  };
}
