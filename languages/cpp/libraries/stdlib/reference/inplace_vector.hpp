/// Qualify names in `std` after including `<inplace_vector>`.
namespace std {
  /// inplace_vector is a dynamically-resizable array with contiguous inplace storage. The elements of type T are stored and properly aligned within the object itself. The capacity of the internal storage is fixed at compile-time and is equal to N.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/inplace_vector)
  class inplace_vector;
}
