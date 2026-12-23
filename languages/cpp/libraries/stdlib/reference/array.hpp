/// Qualify names in `std` after including `<array>`.
namespace std {
  /// std::array is a container that encapsulates fixed size arrays.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/array)
  class array {
    /// Returns a reference to the element at specified location pos, with bounds checking.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/at)
    reference at(size_type pos);
    /// Returns a reference to the last element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/back)
    reference back();
    /// Returns an iterator to the first element of the array.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/begin)
    iterator begin();
    /// Returns an iterator to the first element of the array.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the array.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/end)
    const_iterator cend();
    /// Returns a reverse iterator to the first element of the reversed array. It corresponds to the last element of the non-reversed array. If the array is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed array. It corresponds to the element preceding the first element of the non-reversed array. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as element storage. The pointer is such that range [data(), data() + size()) is always a valid range, even if the container is empty (data() is not dereferenceable in that case).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/data)
    T* data();
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the array.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/end)
    iterator end();
    /// Assigns the value to all elements in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/fill)
    void fill(const T& value);
    /// Returns a reference to the first element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/front)
    reference front();
    /// Returns the maximum number of elements the container is able to hold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/max_size)
    size_type max_size();
    /// Returns a reverse iterator to the first element of the reversed array. It corresponds to the last element of the non-reversed array. If the array is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed array. It corresponds to the element preceding the first element of the non-reversed array. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/rend)
    reverse_iterator rend();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not cause iterators and references to associate with the other container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/array/swap)
    void swap(array& other);
  };
  /// Creates a std::array from the one dimensional built-in array a. Copying or moving multidimensional built-in array is not supported.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/array/to_array)
  std::array<std::remove_cv_t<T>, N> to_array(T (&a)[N]);
  /// Creates a std::array from the one dimensional built-in array a. Copying or moving multidimensional built-in array is not supported.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/array/to_array)
  std::array<std::remove_cv_t<T>, N> to_array(T (&&a)[N]);
}
