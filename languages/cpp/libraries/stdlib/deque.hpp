/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Sequence with efficient insertion and removal at both ends. Its storage need not be
  /// contiguous.
  class deque {

    /// Append a copy or a moved value to the end of the container.
    void push_back(const T &value);
    /// Insert before the first element of the sequence.
    void push_front(const T &value);
    /// Discard the first element of a nonempty sequence.
    void pop_front();
    /// Remove the final element. Read `back()` first if you need the value.
    void pop_back();

    /// Return the number of elements currently stored.
    size_t size();

    /// Test whether the container has no elements.
    bool empty();
    /// Access an end element by reference. Check `empty()` first.
    T & front();
    /// Access an end element by reference. Check `empty()` first.
    T & back();
    /// Erase every element and leave the container empty.
    void clear();
  };
}
