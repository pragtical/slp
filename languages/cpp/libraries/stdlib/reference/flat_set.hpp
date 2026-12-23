/// Qualify names in `std` after including `<flat_set>`.
namespace std {
  /// The flat multiset is a container adaptor that gives the functionality of an associative container that stores a sorted set of objects of type Key. Unlike std::flat_set, multiple keys with equivalent values are allowed. Sorting is done using the key comparison function Compare.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/flat_multiset)
  class flat_multiset;
  /// The flat set is a container adaptor that gives the functionality of an associative container that stores a sorted set of unique objects of type Key. Sorting is done using the key comparison function Compare.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/flat_set)
  class flat_set;
}
