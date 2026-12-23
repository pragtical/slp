/// Qualify names in `std` after including `<initializer_list>`.
namespace std {
  /// An object of type std::initializer_list<T> is a lightweight proxy object that provides access to an array of objects of type const T (that may be allocated in read-only memory).
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/initializer_list)
  class initializer_list {
    /// Obtains a pointer to the first element in the initializer list.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/initializer_list/begin)
    const T* begin();
    /// Obtains a pointer to one past the last element in the initializer list, i.e. begin() + size().
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/initializer_list/end)
    const T* end();
    /// Obtains the number of elements in the initializer list.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/initializer_list/size)
    size_type size();
  };
}
