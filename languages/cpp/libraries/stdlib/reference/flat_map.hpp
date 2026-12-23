/// Qualify names in `std` after including `<flat_map>`.
namespace std {
  /// The flat map is a container adaptor that gives the functionality of an associative container that contains key-value pairs with unique keys. Keys are sorted by using the comparison function Compare.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/flat_map)
  class flat_map;
  /// The flat multimap is a container adaptor that gives the functionality of an associative container that contains key-value pairs, while permitting multiple entries with the same key value. Keys are sorted by using the comparison function Compare.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/flat_multimap)
  class flat_multimap;
}
