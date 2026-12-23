/// Qualify names in `std` after including `<spanstream>`.
namespace std {
  /// The class template std::basic_ispanstream implements input operations on streams based on fixed buffers.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ispanstream)
  class basic_ispanstream;
  /// The class template std::basic_ospanstream implements output operations on streams based on fixed buffers.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_ospanstream)
  class basic_ospanstream;
  /// std::basic_spanbuf is a std::basic_streambuf whose associated character sequence is a memory-resident sequence of arbitrary characters, which can be initialized from or made available as an instance of std::span<CharT>.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_spanbuf)
  class basic_spanbuf;
  /// The class template std::basic_spanstream implements input and output operations on streams based on fixed buffers.
  /// [cppreference](https://en.cppreference.com/w/cpp/io/basic_spanstream)
  class basic_spanstream;
  /// Include `<spanstream>` to use `std::ispanstream`.
  class ispanstream;
  /// Include `<spanstream>` to use `std::ospanstream`.
  class ospanstream;
  /// Include `<spanstream>` to use `std::spanbuf`.
  class spanbuf;
  /// Include `<spanstream>` to use `std::spanstream`.
  class spanstream;
  /// Include `<spanstream>` to use `std::wispanstream`.
  class wispanstream;
  /// Include `<spanstream>` to use `std::wospanstream`.
  class wospanstream;
  /// Include `<spanstream>` to use `std::wspanbuf`.
  class wspanbuf;
  /// Include `<spanstream>` to use `std::wspanstream`.
  class wspanstream;
}
