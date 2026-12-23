/// Qualify names in `std` after including `<span>`.
namespace std {
  /// Obtains a view to the object representation of the elements of the span s.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/span/as_bytes)
  std::span<const std::byte, S/* see below */> as_bytes(std::span<T, N> s);
  /// Obtains a view to the object representation of the elements of the span s.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/span/as_bytes)
  std::span<std::byte, S/* see below */> as_writable_bytes(std::span<T, N> s);
  /// std::dynamic_extent is a constant of type std::size_t that is generally used to indicate that any type using std::dynamic_extent will dynamically store its value (e.g., size) rather than having the value statically known in the type.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/span/dynamic_extent)
  extern auto dynamic_extent;
  /// The class template span describes an object that can refer to a contiguous sequence of objects with the first element of the sequence at position zero. A span can either have a static extent, in which case the number of elements in the sequence is known at compile-time and encoded in the type, or a dynamic extent.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/span)
  class span {
    /// Returns a reference to the last element in the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/back)
    reference back();
    /// Returns an iterator to the first element of the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/begin)
    iterator begin();
    /// Returns an iterator to the first element of the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/end)
    const_iterator cend();
    /// Returns a reverse iterator to the first element of the reversed span. It corresponds to the last element of the non-reversed span. If the span is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed span. It corresponds to the element preceding the first element of the non-reversed span. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the beginning of the sequence.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/data)
    pointer data();
    /// Checks if the span is empty.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/end)
    iterator end();
    /// Obtains a span that is a view over the first Count elements of this span. The program is ill-formed if Count > Extent. The behavior is undefined if Count > size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/first)
    std::span<element_type, Count> first();
    /// Obtains a span that is a view over the first Count elements of this span. The program is ill-formed if Count > Extent. The behavior is undefined if Count > size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/first)
    std::span<element_type, std::dynamic_extent> first(size_type Count);
    /// Returns a reference to the first element in the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/front)
    reference front();
    /// Obtains a span that is a view over the last Count elements of this span. The program is ill-formed if Count > Extent. The behavior is undefined if Count > size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/last)
    std::span<element_type, Count> last();
    /// Obtains a span that is a view over the last Count elements of this span. The program is ill-formed if Count > Extent. The behavior is undefined if Count > size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/last)
    std::span<element_type, std::dynamic_extent> last(size_type Count);
    /// Returns a reverse iterator to the first element of the reversed span. It corresponds to the last element of the non-reversed span. If the span is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed span. It corresponds to the element preceding the first element of the non-reversed span. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/rend)
    reverse_iterator rend();
    /// Returns the number of elements in the span.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/size)
    size_type size();
    /// Returns the size of the sequence in bytes.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/size_bytes)
    size_type size_bytes();
    /// Obtains a span that is a view over the Count elements of this span starting at offset Offset. If Count is std::dynamic_extent, the number of elements in the subspan is size() - offset (i.e., it ends at the end of *this).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/subspan)
    std::span<element_type, E /* see below */> subspan();
    /// Obtains a span that is a view over the Count elements of this span starting at offset Offset. If Count is std::dynamic_extent, the number of elements in the subspan is size() - offset (i.e., it ends at the end of *this).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/span/subspan)
    std::span<element_type, std::dynamic_extent> subspan(size_type Offset, size_type Count = std::dynamic_extent);
  };
}
