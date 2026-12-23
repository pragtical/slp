/// Qualify names in `std` after including `<mdspan>`.
namespace std {
  /// A specialization of std::default_accessor class template is the default AccessorPolicy used by std::mdspan if no user-specified accessor policy is provided.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/default_accessor)
  class default_accessor;
  /// Represents a multidimensional index space of rank equal to sizeof...(Extents).
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/extents)
  class dextents;
  /// Represents a multidimensional index space of rank equal to sizeof...(Extents).
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/extents)
  class dims;
  /// Represents a multidimensional index space of rank equal to sizeof...(Extents).
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/extents)
  class extents;
  /// layout_left is a LayoutMappingPolicy which provides a layout mapping where the leftmost extent has stride 1, and strides increase left-to-right as the product of extents.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/layout_left)
  class layout_left;
  /// Every specialization of layout_left_padded is a LayoutMappingPolicy which provides a layout mapping that is similar to layout_left::mapping except that it has a padding stride.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/layout_left_padded)
  class layout_left_padded;
  /// layout_right is a LayoutMappingPolicy which provides a layout mapping where the rightmost extent has stride 1, and strides increase right-to-left as the product of extents.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/layout_right)
  class layout_right;
  /// Every specialization of layout_right_padded is a LayoutMappingPolicy which provides a layout mapping that is similar to layout_right::mapping except that it has a padding stride.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/layout_right_padded)
  class layout_right_padded;
  /// layout_stride is a LayoutMappingPolicy which provides a layout mapping where the strides are user-defined.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/layout_stride)
  class layout_stride;
  /// std::mdspan is a multidimensional array view that maps a multidimensional index to an element of the array. The mapping and element access policies are configurable, and the underlying array need not be contiguous or even exist in memory at all.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan)
  class mdspan;
  /// An instance of every specialization of strided_slice is a slice specifier used in std::submdspan to select a subset of elements using a set of regularly spaced indices at a specified dimension in std::mdspan.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/strided_slice)
  class strided_slice;
  /// Specializations of submdspan_mapping_result are result types returned by overloads of submdspan_mapping.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/mdspan/submdspan_mapping_result)
  class submdspan_mapping_result;
}
