/// Qualify names in `std` after including `<iterator>`.
namespace std {
  /// Increments given iterator it by n elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/advance)
  void advance(InputIt& it, Distance n);
  /// std::back_insert_iterator is a LegacyOutputIterator that appends elements to a container for which it was constructed. The container's push_back() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::back_insert_iterator is a no-op.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/back_insert_iterator)
  class back_insert_iterator {
    /// std::back_insert_iterator is a LegacyOutputIterator that appends elements to a container for which it was constructed. The container's push_back() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::back_insert_iterator is a no-op.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/back_insert_iterator)
    extern auto container;
  };
  /// back_inserter is a convenience function template that constructs a std::back_insert_iterator for the container c with the type deduced from the type of the argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/back_inserter)
  std::back_insert_iterator<Container> back_inserter(Container& c);
  /// std::basic_const_iterator is an iterator adaptor which behaves exactly like the underlying iterator (which must be at least an LegacyInputIterator or model input_iterator), except that dereferencing converts the value returned by the underlying iterator as immutable. 
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/basic_const_iterator)
  extern auto basic_const_iterator;
  /// The concept bidirectional_iterator refines forward_iterator by adding the ability to move an iterator backward.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/bidirectional_iterator)
  class bidirectional_iterator;
  /// Defines the category of an iterator. Each tag is an empty type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_tags)
  class bidirectional_iterator_tag {
  };
  /// std::common_iterator is an iterator I / sentinel S adaptor that may represent a non-common range (where the types of I and S differ) as a common_range, by containing either an iterator or a sentinel, and defining the appropriate equality comparison operators operator==.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/common_iterator)
  class common_iterator;
  /// Include `<iterator>` to use `std::const_iterator`.
  class const_iterator;
  /// Include `<iterator>` to use `std::const_sentinel`.
  class const_sentinel;
  /// The contiguous_iterator concept refines random_access_iterator by providing a guarantee the denoted elements are stored contiguously in the memory.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/contiguous_iterator)
  class contiguous_iterator;
  /// Defines the category of an iterator. Each tag is an empty type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_tags)
  class contiguous_iterator_tag;
  /// std::counted_iterator is an iterator adaptor which behaves exactly like the underlying iterator, except that it keeps track of the distance to the end of its range. This iterator is equal to std::default_sentinel if and only if its count reaches zero.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/counted_iterator)
  class counted_iterator;
  /// default_sentinel_t is an empty class type used to denote the end of a range. It can be used together with iterator types that know the bound of their range (e.g., std::counted_iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/default_sentinel)
  extern auto default_sentinel;
  /// default_sentinel_t is an empty class type used to denote the end of a range. It can be used together with iterator types that know the bound of their range (e.g., std::counted_iterator).
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/default_sentinel)
  class default_sentinel_t;
  /// Include `<iterator>` to use `std::disable_sized_sentinel_for`.
  class disable_sized_sentinel_for;
  /// Returns the number of hops from first to last.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/distance)
  typename std::iterator_traits<InputIt>::difference_type distance(InputIt first, InputIt last);
  /// This concept refines std::input_iterator by requiring that I also model std::incrementable (thereby making it suitable for multi-pass algorithms), and guaranteeing that two iterators to the same range can be compared against each other.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/forward_iterator)
  class forward_iterator;
  /// Defines the category of an iterator. Each tag is an empty type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_tags)
  class forward_iterator_tag {
  };
  /// std::front_insert_iterator is a LegacyOutputIterator that prepends elements to a container for which it was constructed. The container's push_front() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::front_insert_iterator is a no-op.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/front_insert_iterator)
  class front_insert_iterator {
    /// std::front_insert_iterator is a LegacyOutputIterator that prepends elements to a container for which it was constructed. The container's push_front() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::front_insert_iterator is a no-op.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/front_insert_iterator)
    extern auto container;
  };
  /// front_inserter is a convenience function template that constructs a std::front_insert_iterator for the container c with the type deduced from the type of the argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/front_inserter)
  std::front_insert_iterator<Container> front_inserter(Container& c);
  /// This concept specifies requirements on types that can be incremented with the pre- and post-increment operators, whose increment operations are equality-preserving, and the type is std::equality_comparable.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/incrementable)
  class incrementable;
  /// Computes the associated difference type of the type I, if any. A program may specialize incrementable_traits for a program-defined type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/incrementable_traits)
  class incrementable_traits {
  };
  /// The concept indirect_binary_predicate specifies requirements for algorithms that call binary predicates as their arguments. The key difference between this concept and std::predicate is that it is applied to the types that I1 and I2 references, rather than I1 and I2 themselves.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirect_binary_predicate)
  class indirect_binary_predicate;
  /// The concept indirect_equivalence_relation specifies requirements for algorithms that call equivalence relations as their arguments. The key difference between this concept and std::equivalence_relation is that it is applied to the types that I1 and I2 references, rather than I1 and I2 themselves.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirect_equivalence_relation)
  class indirect_equivalence_relation;
  /// The alias template indirect_result_t obtains the result type of invoking an invocable type F on the result of dereferencing indirectly_readable types Is....
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirect_result_t)
  class indirect_result_t;
  /// The concept indirect_strict_weak_order specifies requirements for algorithms that call strict weak orders as their arguments. The key difference between this concept and std::strict_weak_order is that it is applied to the types that I1 and I2 references, rather than I1 and I2 themselves.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirect_strict_weak_order)
  class indirect_strict_weak_order;
  /// The concept indirect_unary_predicate specifies requirements for algorithms that call unary predicates as their arguments. The key difference between this concept and std::predicate is that it is applied to the type that I references, rather than I itself.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirect_unary_predicate)
  class indirect_unary_predicate;
  /// The concept indirectly_comparable specifies the fundamental algorithm requirement for comparing values across two independent ranges.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_comparable)
  class indirectly_comparable;
  /// The indirectly_copyable concept specifies the relationship between an indirectly_readable type and a type that is indirectly_writable. The indirectly_writable type must be able to directly copy the object that the indirectly_readable type references.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_copyable)
  class indirectly_copyable;
  /// The indirectly_copyable_storable concept specifies the relationship between an indirectly_readable type and an indirectly_writable type. In addition to indirectly_copyable, this concept specifies that the copy from the indirectly_readable type can be performed via an intermediate object.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_copyable_storable)
  class indirectly_copyable_storable;
  /// The indirectly_movable concept specifies the relationship between an indirectly_readable type and a type that is indirectly_writable. The indirectly_writable type must be able to directly move the object that the indirectly_readable type references.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_movable)
  class indirectly_movable;
  /// The indirectly_movable_storable concept specifies the relationship between an indirectly_readable type and an indirectly_writable type. In addition to indirectly_movable, this concept specifies that the move from the indirectly_readable type can be performed via an intermediate object.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_movable_storable)
  class indirectly_movable_storable;
  /// The concept indirectly_readable is modeled by types that are readable by applying operator*, such as pointers, smart pointers, and input iterators.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_readable)
  class indirectly_readable;
  /// Computes the associated value type of the template argument. If the associated value type exists, it is represented by the nested type value_type, otherwise value_type is not defined. A program may specialize indirectly_readable_traits for a program-defined type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_readable_traits)
  class indirectly_readable_traits;
  /// The concepts indirectly_unary_invocable and indirectly_regular_unary_invocable specify requirements for algorithms that call (regular) unary invocables as their arguments. The key difference between these concepts and std::invocable is that they are applied to the type the I references, rather than I itself.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_unary_invocable)
  class indirectly_regular_unary_invocable;
  /// The concept indirectly_swappable specifies a relationship between two types respectively modelling std::indirectly_readable, where their referenced types can be swapped.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_swappable)
  class indirectly_swappable;
  /// The concepts indirectly_unary_invocable and indirectly_regular_unary_invocable specify requirements for algorithms that call (regular) unary invocables as their arguments. The key difference between these concepts and std::invocable is that they are applied to the type the I references, rather than I itself.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_unary_invocable)
  class indirectly_unary_invocable;
  /// The concept indirectly_writable<Out, T> specifies the requirements for writing a value whose type and value category are encoded by T into an iterator Out's referenced object.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/indirectly_writable)
  class indirectly_writable;
  /// The input_iterator concept is a refinement of input_or_output_iterator, adding the requirement that the referenced values can be read (via indirectly_readable) and the requirement that the iterator concept tag be present.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/input_iterator)
  class input_iterator;
  /// Defines the category of an iterator. Each tag is an empty type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_tags)
  class input_iterator_tag {
  };
  /// The input_or_output_iterator concept forms the basis of the iterator concept taxonomy; every iterator type satisfies the input_or_output_iterator requirements.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/input_or_output_iterator)
  class input_or_output_iterator;
  /// std::insert_iterator is a LegacyOutputIterator that inserts elements into a container for which it was constructed, at the position pointed to by the supplied iterator. The container's insert() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::insert_iterator is a no-op.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/insert_iterator)
  class insert_iterator {
    /// std::insert_iterator is a LegacyOutputIterator that inserts elements into a container for which it was constructed, at the position pointed to by the supplied iterator. The container's insert() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::insert_iterator is a no-op.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/insert_iterator)
    extern auto container;
    /// std::insert_iterator is a LegacyOutputIterator that inserts elements into a container for which it was constructed, at the position pointed to by the supplied iterator. The container's insert() member function is called whenever the iterator (whether dereferenced or not) is assigned to. Incrementing the std::insert_iterator is a no-op.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/insert_iterator)
    extern auto iter;
  };
  /// inserter is a convenience function template that constructs a std::insert_iterator for the container c and its iterator i with the type deduced from the type of the argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/inserter)
  std::insert_iterator<Container> inserter(Container& c, typename Container::iterator i);
  /// inserter is a convenience function template that constructs a std::insert_iterator for the container c and its iterator i with the type deduced from the type of the argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/inserter)
  std::insert_iterator<Container> inserter(Container& c, ranges::iterator_t<Container> i);
  /// std::istream_iterator is a single-pass input iterator that reads successive objects of type T from the std::basic_istream object for which it was constructed, by calling the appropriate operator>>. 
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/istream_iterator)
  class istream_iterator {
  };
  /// std::istreambuf_iterator is a single-pass input iterator that reads successive characters from the std::basic_streambuf object for which it was constructed.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/istreambuf_iterator)
  class istreambuf_iterator {
    /// Checks whether both *this and it are valid, or both are invalid, regardless of the stream buffer objects they use.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/istreambuf_iterator/equal)
    bool equal(const istreambuf_iterator& it);
  };
  /// Compute the associated types of an iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iter_t)
  class iter_common_reference_t {
  };
  /// Compute the associated types of an iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iter_t)
  class iter_const_reference_t;
  /// Compute the associated types of an iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iter_t)
  class iter_difference_t {
  };
  /// Compute the associated types of an iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iter_t)
  class iter_reference_t {
  };
  /// Compute the associated types of an iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iter_t)
  class iter_rvalue_reference_t {
  };
  /// Compute the associated types of an iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iter_t)
  class iter_value_t {
  };
  /// std::iterator is the base class provided to simplify definitions of the required types for iterators.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator)
  class iterator {
  };
  /// std::iterator_traits is the type trait class that provides uniform interface to the properties of LegacyIterator types. This makes it possible to implement algorithms only in terms of iterators.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_traits)
  class iterator_traits {
  };
  /// Include `<iterator>` to use `std::make_const_iterator`.
  class make_const_iterator;
  /// Include `<iterator>` to use `std::make_const_sentinel`.
  class make_const_sentinel;
  /// make_move_iterator is a convenience function template that constructs a std::move_iterator for the given iterator i with the type deduced from the type of the argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/make_move_iterator)
  std::move_iterator<Iter> make_move_iterator(Iter i);
  /// make_reverse_iterator is a convenience function template that constructs a std::reverse_iterator for the given iterator i (which must be a LegacyBidirectionalIterator) with the type deduced from the type of the argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/make_reverse_iterator)
  std::reverse_iterator<Iter> make_reverse_iterator(Iter i);
  /// The mergeable concept specifies the requirements for algorithms that merge two input ranges into a single output range according to the strict weak ordering imposed by Comp.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/mergeable)
  class mergeable;
  /// std::move_iterator is an iterator adaptor which behaves exactly like the underlying iterator (which must be at least a LegacyInputIterator or model input_iterator(since C++20), or stronger iterator concept(since C++23)), except that dereferencing converts the value returned by the underlying iterator into an rvalue. 
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/move_iterator)
  class move_iterator {
    /// Returns the underlying iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/move_iterator/base)
    iterator_type base();
  };
  /// std::move_sentinel is a sentinel adaptor used for denoting ranges together with std::move_iterator.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/move_sentinel)
  class move_sentinel;
  /// Return the nth successor (or -nth predecessor if n is negative) of iterator it.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/next)
  InputIt next(InputIt it, typename std::iterator_traits<InputIt>::difference_type n = 1);
  /// std::ostream_iterator is a single-pass LegacyOutputIterator that writes successive objects of type T into the std::basic_ostream object for which it was constructed, using operator<<. 
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ostream_iterator)
  class ostream_iterator {
  };
  /// std::ostreambuf_iterator is a single-pass LegacyOutputIterator that writes successive characters into the std::basic_streambuf object for which it was constructed. The actual write operation is performed when the iterator (whether dereferenced or not) is assigned to. Incrementing the std::ostreambuf_iterator is a no-op.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ostreambuf_iterator)
  class ostreambuf_iterator {
    /// Returns true if the iterator encountered the end-of-file condition, that is, if an earlier call to std::basic_streambuf::sputc (made by operator=) returned Traits::eof.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ostreambuf_iterator/failed)
    bool failed();
  };
  /// The output_iterator concept is a refinement of input_or_output_iterator, adding the requirement that it can be used to write values of type and value category encoded by T (via indirectly_writable). equality_comparable is not required.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/output_iterator)
  class output_iterator;
  /// Defines the category of an iterator. Each tag is an empty type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_tags)
  class output_iterator_tag {
  };
  /// The concept permutable refines std::forward_iterator by adding requirements for reordering through moves and swaps.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/permutable)
  class permutable;
  /// Return the nth predecessor (or -nth successor if n is negative) of iterator it.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/prev)
  BidirIt prev(BidirIt it, typename std::iterator_traits<BidirIt>::difference_type n = 1);
  /// Class(until C++26)Alias(since C++26) template projected combines an indirectly_readable type I and a callable object type Proj into a new indirectly_readable type whose reference type is the result of applying Proj to the std::iter_reference_t<I>.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/projected)
  class projected;
  /// The concept random_access_iterator refines bidirectional_iterator by adding support for constant time advancement with the +=, +, -=, and - operators, constant time computation of distance with -, and array notation with subscripting [].
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/random_access_iterator)
  extern auto random_access_iterator;
  /// Defines the category of an iterator. Each tag is an empty type.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/iterator_tags)
  class random_access_iterator_tag {
  };
  /// std::reverse_iterator is an iterator adaptor that reverses the direction of a given iterator, which must be at least a LegacyBidirectionalIterator or model bidirectional_iterator(since C++20). 
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/reverse_iterator)
  class reverse_iterator {
    /// Returns the underlying iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/reverse_iterator/base)
    iterator_type base();
  };
  /// The sentinel_for concept specifies the relationship between an input_or_output_iterator type and a semiregular type whose values denote a range. The exposition-only concept __WeaklyEqualityComparableWith is described in equality_comparable.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/sentinel_for)
  class sentinel_for;
  /// The sized_sentinel_for concept specifies that an object of the iterator type I and an object of the sentinel type S can be subtracted to compute the distance between them in constant time.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/sized_sentinel_for)
  extern auto sized_sentinel_for;
  /// The sortable concept specifies the requirements for algorithms that permute a range into an ordered range according to Comp.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/sortable)
  class sortable;
  /// unreachable_sentinel_t is an empty class type that can be used to denote the “upper bound” of an unbounded interval.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/unreachable_sentinel_t)
  extern auto unreachable_sentinel;
  /// unreachable_sentinel_t is an empty class type that can be used to denote the “upper bound” of an unbounded interval.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/unreachable_sentinel_t)
  class unreachable_sentinel_t;
  /// For the definition of /*is-signed-integer-like*/, see is-integer-like ﻿.
  /// [cppreference](https://en.cppreference.com/w/cpp/iterator/weakly_incrementable)
  class weakly_incrementable;
}
/// Qualify names in `std::ranges` after including `<iterator>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<iterator>`.
  namespace ranges {
    /// Increments given iterator i for n times.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/advance)
    void advance(I& i, std::iter_difference_t<I> n);
    /// Increments given iterator i for n times.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/advance)
    void advance(I& i, S bound);
    /// Increments given iterator i for n times.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/advance)
    std::iter_difference_t<I> advance(I& i, std::iter_difference_t<I> n, S bound);
    /// 1,2) Returns the number of hops from first to last.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/distance)
    std::iter_difference_t<std::decay_t<I>> distance(I&& first, S last);
    /// 1,2) Returns the number of hops from first to last.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/distance)
    ranges::range_difference_t<R> distance(R&& r);
    /// Include `<iterator>` to use `std::ranges::iter_move`.
    class iter_move;
    /// Include `<iterator>` to use `std::ranges::iter_swap`.
    class iter_swap;
    /// Return the nth successor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/next)
    I next(I i);
    /// Return the nth successor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/next)
    I next(I i, std::iter_difference_t<I> n);
    /// Return the nth successor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/next)
    I next(I i, S bound);
    /// Return the nth successor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/next)
    I next(I i, std::iter_difference_t<I> n, S bound);
    /// Return the nth predecessor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/prev)
    I prev(I i);
    /// Return the nth predecessor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/prev)
    I prev(I i, std::iter_difference_t<I> n);
    /// Return the nth predecessor of iterator i.
    /// [cppreference](https://en.cppreference.com/w/cpp/iterator/ranges/prev)
    I prev(I i, std::iter_difference_t<I> n, I bound);
  }
}
