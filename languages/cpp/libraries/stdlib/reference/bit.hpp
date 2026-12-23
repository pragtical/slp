/// Qualify names in `std` after including `<bit>`.
namespace std {
  /// Obtain a value of type To by reinterpreting the object representation of From. Every bit in the value representation of the returned To object is equal to the corresponding bit in the object representation of from. The values of padding bits in the returned To object are unspecified.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/bit_cast)
  To bit_cast(const From& from);
  /// Calculates the smallest integral power of two that is not smaller than x.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/bit_ceil)
  T bit_ceil(T x);
  /// If x is not zero, calculates the largest integral power of two that is not greater than x. If x is zero, returns zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/bit_floor)
  T bit_floor(T x);
  /// If x is not zero, calculates the number of bits needed to store the value x, that is, \(1 + \lfloor \log_2(x) \rfloor\)1 + floor(log2(x)). If x is zero, returns zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/bit_width)
  int bit_width(T x);
  /// Reverses the bytes in the given integer value n.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/byteswap)
  T byteswap(T n);
  /// Returns the number of consecutive 1 ("one") bits in the value of x, starting from the most significant bit ("left").
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/countl_one)
  int countl_one(T x);
  /// Returns the number of consecutive ​0​ bits in the value of x, starting from the most significant bit ("left").
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/countl_zero)
  int countl_zero(T x);
  /// Returns the number of consecutive 1 bits in the value of x, starting from the least significant bit ("right").
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/countr_one)
  int countr_one(T x);
  /// Returns the number of consecutive ​0​ bits in the value of x, starting from the least significant bit ("right").
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/countr_zero)
  int countr_zero(T x);
  /// Indicates the endianness of all scalar types:
  /// [cppreference](https://en.cppreference.com/w/cpp/types/endian)
  class endian;
  /// Checks if x is an integral power of two.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/has_single_bit)
  bool has_single_bit(T x);
  /// Returns the number of 1 bits in the value of x.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/popcount)
  int popcount(T x);
  /// Computes the result of bitwise left-rotating the value of x by s positions. This operation is also known as a left circular shift.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/rotl)
  T rotl(T x, int s);
  /// Computes the result of bitwise right-rotating the value of x by s positions. This operation is also known as a right circular shift.
  /// [cppreference](https://en.cppreference.com/w/cpp/numeric/rotr)
  T rotr(T x, int s);
}
