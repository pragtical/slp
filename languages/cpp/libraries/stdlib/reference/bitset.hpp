/// Qualify names in `std` after including `<bitset>`.
namespace std {
  /// The class template bitset represents a fixed-size sequence of N bits. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset)
  class bitset {
    /// Checks if all bits are set to true.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/all_any_none)
    bool all();
    /// Checks if all bits are set to true.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/all_any_none)
    bool any();
    /// Returns the number of bits that are set to true.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/count)
    std::size_t count();
    /// Flips bits, i.e. changes true values to false and false values to true. Equivalent to a logical NOT operation on part or all of the bitset.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/flip)
    bitset& flip();
    /// Flips bits, i.e. changes true values to false and false values to true. Equivalent to a logical NOT operation on part or all of the bitset.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/flip)
    bitset& flip(std::size_t pos);
    /// Checks if all bits are set to true.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/all_any_none)
    bool none();
    /// Sets bits to false.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/reset)
    bitset& reset();
    /// Sets bits to false.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/reset)
    bitset& reset(std::size_t pos);
    /// Sets all bits to true or sets one bit to specified value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/set)
    bitset& set();
    /// Sets all bits to true or sets one bit to specified value.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/set)
    bitset& set(std::size_t pos, bool value = true);
    /// Returns the number of bits that the bitset holds.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/size)
    std::size_t size();
    /// Returns the value of the bit at the position pos (counting from 0).
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/test)
    bool test(std::size_t pos);
    /// Converts the contents of the bitset to a string. Uses zero to represent bits with value of false and one to represent bits with value of true.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/to_string)
    std::basic_string<CharT, Traits, Allocator> to_string(CharT zero = CharT('0'), CharT one = CharT('1'));
    /// Converts the contents of the bitset to a string. Uses zero to represent bits with value of false and one to represent bits with value of true.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/to_string)
    std::string to_string(char zero = '0', char one = '1');
    /// Converts the contents of the bitset to an unsigned long long integer.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/to_ullong)
    unsigned long long to_ullong();
    /// Converts the contents of the bitset to an unsigned long integer.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/bitset/to_ulong)
    unsigned long to_ulong();
  };
}
