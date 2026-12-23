/// Qualify names in `std` after including `<valarray>`.
namespace std {
  /// std::gslice is the selector class that identifies a subset of std::valarray indices defined by a multi-level set of strides and sizes. Objects of type std::gslice can be used as indices with valarray's operator[] to select, for example, columns of a multidimensional array represented as a valarray.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/gslice)
  class gslice {
    /// std::gslice is the selector class that identifies a subset of std::valarray indices defined by a multi-level set of strides and sizes. Objects of type std::gslice can be used as indices with valarray's operator[] to select, for example, columns of a multidimensional array represented as a valarray.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/gslice)
    auto size(...);
    /// std::gslice is the selector class that identifies a subset of std::valarray indices defined by a multi-level set of strides and sizes. Objects of type std::gslice can be used as indices with valarray's operator[] to select, for example, columns of a multidimensional array represented as a valarray.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/gslice)
    auto start(...);
    /// std::gslice is the selector class that identifies a subset of std::valarray indices defined by a multi-level set of strides and sizes. Objects of type std::gslice can be used as indices with valarray's operator[] to select, for example, columns of a multidimensional array represented as a valarray.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/gslice)
    auto stride(...);
  };
  /// std::gslice_array is a helper template used by the valarray subscript operator with std::gslice argument. It has reference semantics to a subset of the array specified by the std::gslice object.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/gslice_array)
  class gslice_array {
  };
  /// std::indirect_array is a helper template used by the valarray subscript operator with std::valarray<std::size_t> argument. It has reference semantics to a subset of the array whose indices specified by the std::valarray<std::size_t> object.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/indirect_array)
  class indirect_array {
  };
  /// std::mask_array is a helper template used by the valarray subscript operator with std::valarray<bool> argument. It has reference semantics and provides access to the subset of the valarray consisting of the elements whose indices correspond to true values in the std::valarray<bool> mask.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/mask_array)
  class mask_array {
  };
  /// std::slice is the selector class that identifies a subset of std::valarray similar to BLAS slice. An object of type std::slice holds three values: the starting index, the stride, and the total number of values in the subset. Objects of type std::slice can be used as indices with valarray's operator[].
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/slice)
  class slice {
    /// std::slice is the selector class that identifies a subset of std::valarray similar to BLAS slice. An object of type std::slice holds three values: the starting index, the stride, and the total number of values in the subset. Objects of type std::slice can be used as indices with valarray's operator[].
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/slice)
    auto size(...);
    /// std::slice is the selector class that identifies a subset of std::valarray similar to BLAS slice. An object of type std::slice holds three values: the starting index, the stride, and the total number of values in the subset. Objects of type std::slice can be used as indices with valarray's operator[].
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/slice)
    auto start(...);
    /// std::slice is the selector class that identifies a subset of std::valarray similar to BLAS slice. An object of type std::slice holds three values: the starting index, the stride, and the total number of values in the subset. Objects of type std::slice can be used as indices with valarray's operator[].
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/slice)
    auto stride(...);
  };
  /// std::slice_array is a helper template used by the valarray subscript operator with std::slice argument. It has reference semantics to a subset of the array specified by the std::slice object.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/slice_array)
  class slice_array {
  };
  /// std::valarray is the class for representing and manipulating arrays of values. It supports element-wise mathematical operations and various forms of generalized subscript operators, slicing and indirect access.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray)
  class valarray {
    /// Returns a new valarray of the same size with values which are acquired by applying function func to the previous values of the elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/apply)
    valarray<T> apply(T func(T));
    /// Returns a new valarray of the same size with values which are acquired by applying function func to the previous values of the elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/apply)
    valarray<T> apply(T func(const T&));
    /// Returns a new valarray of the same size with elements whose positions are shifted circularly by count elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/cshift)
    valarray<T> cshift(int count);
    /// Computes the maximum value of the elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/max)
    T max();
    /// Computes the minimum value of the elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/min)
    T min();
    /// Resizes the valarray to contain count elements and assigns value to each element.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/resize)
    void resize(std::size_t count, T value = T());
    /// Returns a new valarray of the same size with elements whose positions are shifted by count elements. The new position of each element is i−count where i is the previous position. The value of shifted in elements is T().
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/shift)
    valarray<T> shift(int count);
    /// Returns the number of elements in the valarray.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/size)
    std::size_t size();
    /// Computes the sum of the elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/sum)
    T sum();
    /// Swaps the contents with those of other.
    /// [cppreference](https://en.cppreference.com/w/cpp/numeric/valarray/swap)
    void swap(valarray& other);
  };
}
