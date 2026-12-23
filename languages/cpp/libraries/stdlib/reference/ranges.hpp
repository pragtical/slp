/// Qualify names in `std` after including `<ranges>`.
namespace std {
  /// std::from_range is a disambiguation tag that can be passed to the constructors of the suitable containers to indicate that the contained member is range constructed.
  /// [cppreference](https://en.cppreference.com/w/cpp/ranges/from_range)
  class from_range;
  /// std::from_range is a disambiguation tag that can be passed to the constructors of the suitable containers to indicate that the contained member is range constructed.
  /// [cppreference](https://en.cppreference.com/w/cpp/ranges/from_range)
  class from_range_t;
}
/// Qualify names in `std::ranges` after including `<ranges>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<ranges>`.
  namespace ranges {
    /// adjacent_transform_view is a range adaptor that takes a view and an invocable object fun, and produces a view whose ith element is a value that is the result of applying fun to each element in [i, i + N) of the original view. F always has arity N.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/adjacent_transform_view)
    auto adjacent_transform_view(...);
    /// adjacent_view is a range adaptor that takes a view, and produces a view whose ith element (a "window") is a std::tuple that holds N references to the elements of the original view, from ith up to i + N - 1th inclusively.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/adjacent_view)
    class adjacent_view;
    /// A range adaptor that represents a view of underlying view that is also a constant_range. An as_const_view always has read-only elements (if not empty).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/as_const_view)
    extern auto as_const_view;
    /// A range adaptor that represents a view of underlying view whose elements are rvalues.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/as_rvalue_view)
    class as_rvalue_view;
    /// A range factory that generates a sequence of elements by repeatedly calling operator>>.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/basic_istream_view)
    class basic_istream_view;
    /// The bidirectional_range concept is a refinement of range for which ranges::begin returns a model of bidirectional_iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/bidirectional_range)
    class bidirectional_range;
    /// std::ranges::iterator_t<R> if R models borrowed_range, std::ranges::dangling otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/borrowed_iterator_t)
    class borrowed_iterator_t;
    /// The concept borrowed_range defines the requirements of a range such that a function can take it by value and return iterators obtained from it without danger of dangling.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/borrowed_range)
    class borrowed_range;
    /// std::ranges::iterator_t<R> if R models borrowed_range, std::ranges::dangling otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/borrowed_iterator_t)
    class borrowed_subrange_t;
    /// cartesian_product_view is a range adaptor that takes n views, where n > 0, and produces a view of tuples calculated by the n-ary cartesian product of the provided ranges. The size of produced view is a multiple of sizes of provided ranges, while each element is a tuple (of references) of the size n.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/cartesian_product_view)
    class cartesian_product_view;
    /// chunk_by_view is a range adaptor that takes a view and an invocable object pred (the binary predicate), and produces a view of subranges (chunks), by splitting the underlying view between each pair of adjacent elements for which pred returns false. 
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/chunk_by_view)
    class chunk_by_view;
    /// chunk_view takes a view and a number n and produces a range of views (the chunks) of the original view, such that each chunk, except maybe the last one, has the size n. These chunks are non-overlapping, successive sub-ranges of the elements of the original view, in order.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/chunk_view)
    class chunk_view;
    /// The common_range concept is a refinement of range for which std::ranges::begin() and std::ranges::end() return the same type (e.g. all standard library containers).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/common_range)
    class common_range;
    /// Adapts a given view with different types for iterator/sentinel pair into a view that is also a common_range. A common_view always has the same iterator/sentinel type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/common_view)
    class common_view;
    /// a view consisting of concatenation of the adapted views(class template) (customization point object)
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/concat_view)
    class concat_view;
    /// Used to obtain the iterator type of the type T.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/iterator_t)
    class const_iterator_t;
    /// The constant_range concept is a refinement of range for which ranges::begin returns a constant iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/constant_range)
    class constant_range;
    /// The contiguous_range concept is a refinement of range for which ranges::begin returns a model of contiguous_iterator and the customization point ranges::data is usable.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/contiguous_range)
    class contiguous_range;
    /// dangling is a placeholder type and an empty class type, used together with the template aliases ranges::borrowed_iterator_t and ranges::borrowed_subrange_t.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/dangling)
    class dangling;
    /// Include `<ranges>` to use `std::ranges::disable_sized_range`.
    class disable_sized_range;
    /// A range adaptor consisting of elements of the underlying sequence, skipping the first N elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/drop_view)
    class drop_view;
    /// A range adaptor that represents view of elements from an underlying sequence, beginning at the first element for which the predicate returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/drop_while_view)
    class drop_while_view;
    /// Encapsulates a range. Specializations of elements_of act as a tag in overload sets to disambiguate when a range should be treated as a sequence rather than a single value.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/elements_of)
    class elements_of;
    /// Accepts a view of tuple-like values, and issues a view with a value type of the Nth element of the adapted view's value-type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/elements_view)
    class elements_view;
    /// A range factory that produces a view of no elements of a particular type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/empty_view)
    extern auto empty_view;
    /// Include `<ranges>` to use `std::ranges::enable_borrowed_range`.
    class enable_borrowed_range;
    /// Include `<ranges>` to use `std::ranges::enable_view`.
    class enable_view;
    /// enumerate_view is a range adaptor that takes a view and produces a view of tuples. ith element (the tuple) of the resulting sequence holds: the value equal to i, which is a zero-based index of the element of underlying sequence, and the reference to the underlying element.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/enumerate_view)
    class enumerate_view;
    /// A range adaptor that represents view of an underlying sequence without the elements that fail to satisfy a predicate.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/filter_view)
    class filter_view;
    /// The forward_range concept is a refinement of range for which ranges::begin returns a model of forward_iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/forward_range)
    class forward_range;
    /// Include `<ranges>` to use `std::ranges::get`.
    class get;
    /// The input_range concept is a refinement of range for which ranges::begin returns a model of input_iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/input_range)
    class input_range;
    /// A range factory that generates a sequence of elements by repeatedly incrementing an initial value. Can be either bounded or unbounded (infinite).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/iota_view)
    class iota_view;
    /// Include `<ranges>` to use `std::ranges::istream_view`.
    class istream_view;
    /// Used to obtain the iterator type of the type T.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/iterator_t)
    class iterator_t;
    /// A range adaptor that represents view consisting of the sequence obtained from flattening a view of ranges.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/join_view)
    class join_view;
    /// A range adaptor that represents view consisting of the sequence obtained from flattening a view of ranges, with every element of the delimiter inserted in between elements of the view. The delimiter can be a single element or a view of elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/join_with_view)
    class join_with_view;
    /// Takes a view of tuple-like values (e.g. std::tuple or std::pair), and produces a view with a value-type of the first element of the adapted view's value-type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/keys_view)
    class keys_view;
    /// lazy_split_view takes a view and a delimiter, and splits the view into subranges on the delimiter. Two major scenarios are supported: The view is an input_range, the delimiter is a single element (wrapped in a single_view). The view is a forward_range, the delimiter is a view of elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/lazy_split_view)
    class lazy_split_view;
    /// The output_range concept is a refinement of range for which ranges::begin returns a model of output_iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/output_range)
    class output_range;
    /// owning_view is a view that has unique ownership of a range. It is move-only and stores that range within it.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/owning_view)
    class owning_view;
    /// The random_access_range concept is a refinement of range for which ranges::begin returns a model of random_access_iterator.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/random_access_range)
    class random_access_range;
    /// The range concept defines the requirements of a type that allows iteration over its elements by providing an iterator and sentinel that denote the elements of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range)
    class range;
    /// std::ranges::range_adaptor_closure is a helper class template for defining a RangeAdaptorClosureObject.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_adaptor_closure)
    class range_adaptor_closure;
    /// Used to obtain the reference type of the iterator type of range type R.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_reference_t)
    class range_const_reference_t;
    /// Used to obtain the size type of the sized_range type R.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_size_t)
    class range_difference_t;
    /// Used to obtain the reference type of the iterator type of range type R.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_reference_t)
    class range_reference_t;
    /// Used to obtain the reference type of the iterator type of range type R.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_reference_t)
    class range_rvalue_reference_t;
    /// Used to obtain the size type of the sized_range type R.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_size_t)
    class range_size_t;
    /// Used to obtain the size type of the sized_range type R.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/range_size_t)
    class range_value_t;
    /// ref_view is a view of the elements of some other range. It wraps a reference to that range.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/ref_view)
    class ref_view;
    /// A range factory that generates a sequence of elements by repeatedly producing the same value. Can be either bounded or unbounded (infinite).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/repeat_view)
    class repeat_view;
    /// A range adaptor that represents a view of underlying view with reversed order.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/reverse_view)
    class reverse_view;
    /// Used to obtain the iterator type of the type T.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/iterator_t)
    class sentinel_t;
    /// Produces a view that contains exactly one element of a specified value.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/single_view)
    class single_view;
    /// The sized_range concept specifies the requirements of a range type that knows its size in constant time with the size function.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/sized_range)
    extern auto sized_range;
    /// slide_view is a range adaptor that takes a view and a number n and produces a view whose mth element (a "window") is a view over the mth through (m + n - 1)th elements of the original view.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/slide_view)
    class slide_view;
    /// split_view takes a view and a delimiter, and splits the view into subranges on the delimiter.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/split_view)
    class split_view;
    /// stride_view is a range adaptor that takes a view and a number n and produces a view, that consists of elements of the original view by advancing over n elements at a time. 
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/stride_view)
    class stride_view;
    /// The subrange class template combines together an iterator and a sentinel into a single view. It models sized_range whenever the final template parameter is subrange_kind​::​sized (which happens when std::sized_sentinel_for<S, I> is satisfied or when size is passed explicitly as a constructor argument).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/subrange)
    class subrange;
    /// Specifies if a std::ranges::subrange models std::ranges::sized_range or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/subrange_kind)
    class subrange_kind;
    /// A range adaptor that represents view of the elements from an underlying sequence, starting at the beginning and ending at a given bound.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/take_view)
    class take_view;
    /// A range adaptor that represents view of the elements from an underlying sequence, starting at the beginning and ending at the first element for which the predicate returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/take_while_view)
    class take_while_view;
    /// The overloads of the range conversion function construct a new non-view object from a source range as its first argument by calling a constructor taking a range, a std::from_range_t tagged ranged constructor, a constructor taking an iterator-sentinel pair, or by back inserting each element of the source range into the arguments-constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/to)
    auto to(R&& r, Args&&... args);
    /// The overloads of the range conversion function construct a new non-view object from a source range as its first argument by calling a constructor taking a range, a std::from_range_t tagged ranged constructor, a constructor taking an iterator-sentinel pair, or by back inserting each element of the source range into the arguments-constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/to)
    /*range adaptor closure*/ to(Args&&... args);
    /// A range adaptor that represents view of an underlying sequence after applying a transformation function to each element.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/transform_view)
    auto transform_view(...);
    /// Takes a view of tuple-like values (e.g. std::tuple or std::pair), and produces a view with a value-type of the second element of the adapted view's value-type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/values_view)
    class values_view;
    /// The view concept specifies the requirements of a range type that has suitable semantic properties for use in constructing range adaptor pipelines.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/view)
    extern auto view;
    /// Include `<ranges>` to use `std::ranges::view_base`.
    class view_base;
    /// std::ranges::view_interface is a helper class template for defining a view interface.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/view_interface)
    class view_interface;
    /// The viewable_range concept is a refinement of range that describes a range that can be converted into a view through views::all.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/viewable_range)
    class viewable_range;
    /// Include `<ranges>` to use `std::ranges::wistream_view`.
    class wistream_view;
    /// zip_transform_view is a range adaptor that takes an invocable object and one or more views, and produces a view whose ith element is the result of applying the invocable object to the ith elements of all views. A type T models the exposition-only concept /*can-reference*/ if and only if T& is a valid type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/zip_transform_view)
    auto zip_transform_view(...);
    /// zip_view is a range adaptor that takes one or more views, and produces a view whose ith element is a tuple-like value consisting of the ith elements of all views. The size of produced view is the minimum of sizes of all adapted views.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/zip_view)
    class zip_view;
  }
}
/// Qualify names in `std::ranges::views` after including `<ranges>`.
namespace std {
  /// Qualify names in `std::ranges::views` after including `<ranges>`.
  namespace ranges {
    /// Qualify names in `std::ranges::views` after including `<ranges>`.
    namespace views {
      /// Include `<ranges>` to use `std::ranges::views::adjacent`.
      extern auto adjacent;
      /// Include `<ranges>` to use `std::ranges::views::adjacent_transform`.
      extern auto adjacent_transform;
      /// Include `<ranges>` to use `std::ranges::views::all`.
      extern auto all;
      /// Include `<ranges>` to use `std::ranges::views::all_t`.
      extern auto all_t;
      /// Include `<ranges>` to use `std::ranges::views::as_const`.
      extern auto as_const;
      /// Include `<ranges>` to use `std::ranges::views::as_rvalue`.
      extern auto as_rvalue;
      /// Include `<ranges>` to use `std::ranges::views::cartesian_product`.
      extern auto cartesian_product;
      /// Include `<ranges>` to use `std::ranges::views::chunk`.
      extern auto chunk;
      /// Include `<ranges>` to use `std::ranges::views::chunk_by`.
      extern auto chunk_by;
      /// Include `<ranges>` to use `std::ranges::views::common`.
      extern auto common;
      /// Include `<ranges>` to use `std::ranges::views::concat`.
      extern auto concat;
      /// Include `<ranges>` to use `std::ranges::views::counted`.
      extern auto counted;
      /// Include `<ranges>` to use `std::ranges::views::drop`.
      extern auto drop;
      /// Include `<ranges>` to use `std::ranges::views::drop_while`.
      extern auto drop_while;
      /// Include `<ranges>` to use `std::ranges::views::elements`.
      extern auto elements;
      /// Include `<ranges>` to use `std::ranges::views::empty`.
      extern auto empty;
      /// Include `<ranges>` to use `std::ranges::views::enumerate`.
      extern auto enumerate;
      /// Include `<ranges>` to use `std::ranges::views::filter`.
      extern auto filter;
      /// Include `<ranges>` to use `std::ranges::views::iota`.
      extern auto iota;
      /// Include `<ranges>` to use `std::ranges::views::istream`.
      extern auto istream;
      /// Include `<ranges>` to use `std::ranges::views::join`.
      extern auto join;
      /// Include `<ranges>` to use `std::ranges::views::join_with`.
      extern auto join_with;
      /// Include `<ranges>` to use `std::ranges::views::keys`.
      extern auto keys;
      /// Include `<ranges>` to use `std::ranges::views::lazy_split`.
      extern auto lazy_split;
      /// Include `<ranges>` to use `std::ranges::views::pairwise`.
      extern auto pairwise;
      /// Include `<ranges>` to use `std::ranges::views::pairwise_transform`.
      extern auto pairwise_transform;
      /// Include `<ranges>` to use `std::ranges::views::repeat`.
      extern auto repeat;
      /// Include `<ranges>` to use `std::ranges::views::reverse`.
      extern auto reverse;
      /// Include `<ranges>` to use `std::ranges::views::single`.
      extern auto single;
      /// Include `<ranges>` to use `std::ranges::views::slide`.
      extern auto slide;
      /// Include `<ranges>` to use `std::ranges::views::split`.
      extern auto split;
      /// Include `<ranges>` to use `std::ranges::views::stride`.
      extern auto stride;
      /// Include `<ranges>` to use `std::ranges::views::take`.
      extern auto take;
      /// Include `<ranges>` to use `std::ranges::views::take_while`.
      extern auto take_while;
      /// Include `<ranges>` to use `std::ranges::views::transform`.
      extern auto transform;
      /// Include `<ranges>` to use `std::ranges::views::values`.
      extern auto values;
      /// Include `<ranges>` to use `std::ranges::views::zip`.
      extern auto zip;
      /// Include `<ranges>` to use `std::ranges::views::zip_transform`.
      extern auto zip_transform;
    }
  }
}
/// Qualify names in `std::views` after including `<ranges>`.
namespace std {
  /// Qualify names in `std::views` after including `<ranges>`.
  namespace views {
    /// adjacent_view is a range adaptor that takes a view, and produces a view whose ith element (a "window") is a std::tuple that holds N references to the elements of the original view, from ith up to i + N - 1th inclusively.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/adjacent_view)
    extern auto adjacent;
    /// adjacent_transform_view is a range adaptor that takes a view and an invocable object fun, and produces a view whose ith element is a value that is the result of applying fun to each element in [i, i + N) of the original view. F always has arity N.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/adjacent_transform_view)
    extern auto adjacent_transform;
    /// A RangeAdaptorObject (also a RangeAdaptorClosureObject) that returns a view that includes all elements of its range argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/all_view)
    extern auto all;
    /// A RangeAdaptorObject (also a RangeAdaptorClosureObject) that returns a view that includes all elements of its range argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/all_view)
    extern auto all_t;
    /// A range adaptor that represents a view of underlying view that is also a constant_range. An as_const_view always has read-only elements (if not empty).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/as_const_view)
    requires /* see below */ constexpr ranges::view auto as_const(R&& r);
    /// A range adaptor that represents a view of underlying view whose elements are rvalues.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/as_rvalue_view)
    requires /* see below */ constexpr ranges::view auto as_rvalue(R&& r);
    /// cartesian_product_view is a range adaptor that takes n views, where n > 0, and produces a view of tuples calculated by the n-ary cartesian product of the provided ranges. The size of produced view is a multiple of sizes of provided ranges, while each element is a tuple (of references) of the size n.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/cartesian_product_view)
    requires /* see below */ constexpr ranges::view auto cartesian_product(Rs&&... rs);
    /// chunk_view takes a view and a number n and produces a range of views (the chunks) of the original view, such that each chunk, except maybe the last one, has the size n. These chunks are non-overlapping, successive sub-ranges of the elements of the original view, in order.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/chunk_view)
    ranges::view auto chunk(R&& r, ranges::range_difference_t<R> n);
    /// chunk_view takes a view and a number n and produces a range of views (the chunks) of the original view, such that each chunk, except maybe the last one, has the size n. These chunks are non-overlapping, successive sub-ranges of the elements of the original view, in order.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/chunk_view)
    /*range adaptor closure*/ chunk(DifferenceType&& n);
    /// chunk_by_view is a range adaptor that takes a view and an invocable object pred (the binary predicate), and produces a view of subranges (chunks), by splitting the underlying view between each pair of adjacent elements for which pred returns false. 
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/chunk_by_view)
    requires /* see below */ constexpr ranges::view auto chunk_by(R&& r, Pred&& pred);
    /// chunk_by_view is a range adaptor that takes a view and an invocable object pred (the binary predicate), and produces a view of subranges (chunks), by splitting the underlying view between each pair of adjacent elements for which pred returns false. 
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/chunk_by_view)
    /*range adaptor closure*/ chunk_by(Pred&& pred);
    /// Adapts a given view with different types for iterator/sentinel pair into a view that is also a common_range. A common_view always has the same iterator/sentinel type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/common_view)
    requires /* see below */ constexpr ranges::view auto common(R&& r);
    /// a view consisting of concatenation of the adapted views(class template) (customization point object)
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/concat_view)
    requires /* see below */ constexpr ranges::view auto concat(Rs&&... rs);
    /// A counted view presents a view of the elements of the counted range [i, n) for some iterator i and non-negative integer n.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/counted_view)
    requires /* see below */ constexpr /*span-or-subrange*/ counted(Iterator&& it, DifferenceType&& count);
    /// A range adaptor consisting of elements of the underlying sequence, skipping the first N elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/drop_view)
    requires /* see below */ constexpr ranges::view auto drop(R&& r, ranges::range_difference_t<R> count);
    /// A range adaptor consisting of elements of the underlying sequence, skipping the first N elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/drop_view)
    /* range adaptor closure */ drop(DifferenceType&& count);
    /// A range adaptor that represents view of elements from an underlying sequence, beginning at the first element for which the predicate returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/drop_while_view)
    requires /* see below */ constexpr ranges::view auto drop_while(R&& r, Pred&& pred);
    /// A range adaptor that represents view of elements from an underlying sequence, beginning at the first element for which the predicate returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/drop_while_view)
    /*range adaptor closure*/ drop_while(Pred&& pred);
    /// Accepts a view of tuple-like values, and issues a view with a value type of the Nth element of the adapted view's value-type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/elements_view)
    extern auto elements;
    /// A range factory that produces a view of no elements of a particular type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/empty_view)
    extern auto empty;
    /// enumerate_view is a range adaptor that takes a view and produces a view of tuples. ith element (the tuple) of the resulting sequence holds: the value equal to i, which is a zero-based index of the element of underlying sequence, and the reference to the underlying element.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/enumerate_view)
    requires /* see below */ constexpr /* see below */ enumerate(R&& r);
    /// A range adaptor that represents view of an underlying sequence without the elements that fail to satisfy a predicate.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/filter_view)
    requires /* see below */ constexpr ranges::view auto filter(R&& r, Pred&& pred);
    /// A range adaptor that represents view of an underlying sequence without the elements that fail to satisfy a predicate.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/filter_view)
    /* range adaptor closure */ filter(Pred&& pred);
    /// A range factory that generates a sequence of elements by repeatedly incrementing an initial value. Can be either bounded or unbounded (infinite).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/iota_view)
    requires /* see below */ constexpr /* see below */ iota(W&& value);
    /// A range factory that generates a sequence of elements by repeatedly incrementing an initial value. Can be either bounded or unbounded (infinite).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/iota_view)
    requires /* see below */ constexpr /* see below */ iota(W&& value, Bound&& bound);
    /// A range factory that generates a sequence of elements by repeatedly calling operator>>.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/basic_istream_view)
    extern auto istream;
    /// A range adaptor that represents view consisting of the sequence obtained from flattening a view of ranges.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/join_view)
    requires /* see below */ constexpr ranges::view auto join(R&& r);
    /// A range adaptor that represents view consisting of the sequence obtained from flattening a view of ranges, with every element of the delimiter inserted in between elements of the view. The delimiter can be a single element or a view of elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/join_with_view)
    requires /* see below */ constexpr ranges::view auto join_with(R&& r, Pattern&& pattern);
    /// A range adaptor that represents view consisting of the sequence obtained from flattening a view of ranges, with every element of the delimiter inserted in between elements of the view. The delimiter can be a single element or a view of elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/join_with_view)
    /* range adaptor closure */ join_with(Pattern&& pattern);
    /// Takes a view of tuple-like values (e.g. std::tuple or std::pair), and produces a view with a value-type of the first element of the adapted view's value-type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/keys_view)
    extern auto keys;
    /// lazy_split_view takes a view and a delimiter, and splits the view into subranges on the delimiter. Two major scenarios are supported: The view is an input_range, the delimiter is a single element (wrapped in a single_view). The view is a forward_range, the delimiter is a view of elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/lazy_split_view)
    requires /* see below */ constexpr ranges::view auto lazy_split(R&& r, Pattern&& pattern);
    /// lazy_split_view takes a view and a delimiter, and splits the view into subranges on the delimiter. Two major scenarios are supported: The view is an input_range, the delimiter is a single element (wrapped in a single_view). The view is a forward_range, the delimiter is a view of elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/lazy_split_view)
    /* range adaptor closure */ lazy_split(Pattern&& pattern);
    /// Include `<ranges>` to use `std::views::pairwise`.
    extern auto pairwise;
    /// Include `<ranges>` to use `std::views::pairwise_transform`.
    extern auto pairwise_transform;
    /// A range factory that generates a sequence of elements by repeatedly producing the same value. Can be either bounded or unbounded (infinite).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/repeat_view)
    requires /* see below */ constexpr /* see below */ repeat(W&& value);
    /// A range factory that generates a sequence of elements by repeatedly producing the same value. Can be either bounded or unbounded (infinite).
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/repeat_view)
    requires /* see below */ constexpr /* see below */ repeat(W&& value, Bound&& bound);
    /// A range adaptor that represents a view of underlying view with reversed order.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/reverse_view)
    requires /* see below */ constexpr ranges::view auto reverse(R&& r);
    /// Produces a view that contains exactly one element of a specified value.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/single_view)
    requires /* see below */ constexpr /* see below */ single(T&& t);
    /// slide_view is a range adaptor that takes a view and a number n and produces a view whose mth element (a "window") is a view over the mth through (m + n - 1)th elements of the original view.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/slide_view)
    ranges::view auto slide(R&& r, ranges::range_difference_t<R> n);
    /// slide_view is a range adaptor that takes a view and a number n and produces a view whose mth element (a "window") is a view over the mth through (m + n - 1)th elements of the original view.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/slide_view)
    /* range adaptor object */ slide(DifferenceType&& n);
    /// split_view takes a view and a delimiter, and splits the view into subranges on the delimiter.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/split_view)
    requires /* see below */ constexpr ranges::view auto split(R&& r, Pattern&& pattern);
    /// split_view takes a view and a delimiter, and splits the view into subranges on the delimiter.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/split_view)
    /* range adaptor closure */ split(Pattern&& pattern);
    /// stride_view is a range adaptor that takes a view and a number n and produces a view, that consists of elements of the original view by advancing over n elements at a time. 
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/stride_view)
    ranges::view auto stride(R&& r, ranges::range_difference_t<R> n);
    /// stride_view is a range adaptor that takes a view and a number n and produces a view, that consists of elements of the original view by advancing over n elements at a time. 
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/stride_view)
    /*range adaptor closure*/ stride(DifferenceType&& n);
    /// A range adaptor that represents view of the elements from an underlying sequence, starting at the beginning and ending at a given bound.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/take_view)
    requires /* see below */ constexpr ranges::view auto take(R&& r, ranges::range_difference_t<R> count);
    /// A range adaptor that represents view of the elements from an underlying sequence, starting at the beginning and ending at a given bound.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/take_view)
    /* range adaptor closure */ take(DifferenceType&& count);
    /// A range adaptor that represents view of the elements from an underlying sequence, starting at the beginning and ending at the first element for which the predicate returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/take_while_view)
    requires /* see below */ constexpr ranges::view auto take_while(R&& r, Pred&& pred);
    /// A range adaptor that represents view of the elements from an underlying sequence, starting at the beginning and ending at the first element for which the predicate returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/take_while_view)
    /*range adaptor closure*/ take_while(Pred&& pred);
    /// A range adaptor that represents view of an underlying sequence after applying a transformation function to each element.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/transform_view)
    requires /* see below */ constexpr ranges::view auto transform(R&& r, F&& fun);
    /// A range adaptor that represents view of an underlying sequence after applying a transformation function to each element.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/transform_view)
    /*range adaptor closure*/ transform(F&& fun);
    /// Takes a view of tuple-like values (e.g. std::tuple or std::pair), and produces a view with a value-type of the second element of the adapted view's value-type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/values_view)
    extern auto values;
    /// zip_view is a range adaptor that takes one or more views, and produces a view whose ith element is a tuple-like value consisting of the ith elements of all views. The size of produced view is the minimum of sizes of all adapted views.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/zip_view)
    requires /* see below */ constexpr ranges::view auto zip(Rs&&... rs);
    /// zip_transform_view is a range adaptor that takes an invocable object and one or more views, and produces a view whose ith element is the result of applying the invocable object to the ith elements of all views. A type T models the exposition-only concept /*can-reference*/ if and only if T& is a valid type.
    /// [cppreference](https://en.cppreference.com/w/cpp/ranges/zip_transform_view)
    requires /* see below */ constexpr auto zip_transform(F&& f, Rs&&... rs);
  }
}
