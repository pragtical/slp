/// Qualify names in `std` after including `<type_traits>`.
namespace std {
  /// Provides the member typedef type which is the same as T, except it has a cv-qualifier added (unless T is a function, a reference, or already has this cv-qualifier)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_cv)
  class add_const {
  };
  /// Provides the member typedef type which is the same as T, except it has a cv-qualifier added (unless T is a function, a reference, or already has this cv-qualifier)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_cv)
  class add_const_t {
  };
  /// Provides the member typedef type which is the same as T, except it has a cv-qualifier added (unless T is a function, a reference, or already has this cv-qualifier)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_cv)
  class add_cv {
  };
  /// Provides the member typedef type which is the same as T, except it has a cv-qualifier added (unless T is a function, a reference, or already has this cv-qualifier)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_cv)
  class add_cv_t {
  };
  /// Creates an lvalue or rvalue reference type of T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_reference)
  class add_lvalue_reference {
  };
  /// Creates an lvalue or rvalue reference type of T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_reference)
  class add_lvalue_reference_t {
  };
  /// If T is a referenceable type or (possibly cv-qualified) void, the member typedef type provided is typename std::remove_reference<T>::type*.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_pointer)
  class add_pointer {
  };
  /// If T is a referenceable type or (possibly cv-qualified) void, the member typedef type provided is typename std::remove_reference<T>::type*.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_pointer)
  class add_pointer_t {
  };
  /// Creates an lvalue or rvalue reference type of T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_reference)
  class add_rvalue_reference {
  };
  /// Creates an lvalue or rvalue reference type of T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_reference)
  class add_rvalue_reference_t {
  };
  /// Provides the member typedef type which is the same as T, except it has a cv-qualifier added (unless T is a function, a reference, or already has this cv-qualifier)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_cv)
  class add_volatile {
  };
  /// Provides the member typedef type which is the same as T, except it has a cv-qualifier added (unless T is a function, a reference, or already has this cv-qualifier)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/add_cv)
  class add_volatile_t {
  };
  /// Provides the nested type type, which satisfies TrivialType and StandardLayoutType and suitable for use as uninitialized storage for any object whose size is at most Len and whose alignment requirement is a divisor of Align.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/aligned_storage)
  class aligned_storage {
  };
  /// Provides the nested type type, which satisfies TrivialType and StandardLayoutType and suitable for use as uninitialized storage for any object whose size is at most Len and whose alignment requirement is a divisor of Align.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/aligned_storage)
  class aligned_storage_t {
  };
  /// Provides the nested type type, which is a trivial standard-layout type of a size and alignment suitable for use as uninitialized storage for an object of any of the types listed in Types. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/aligned_union)
  class aligned_union {
  };
  /// Provides the nested type type, which is a trivial standard-layout type of a size and alignment suitable for use as uninitialized storage for an object of any of the types listed in Types. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/aligned_union)
  class aligned_union_t {
  };
  /// Provides the member constant value equal to the alignment requirement of the type T, as if obtained by an alignof expression. If T is an array type, returns the alignment requirements of the element type. If T is a reference type, returns the alignment requirements of the type referred to.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/alignment_of)
  class alignment_of {
  };
  /// Provides the member constant value equal to the alignment requirement of the type T, as if obtained by an alignof expression. If T is an array type, returns the alignment requirements of the element type. If T is a reference type, returns the alignment requirements of the type referred to.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/alignment_of)
  extern auto alignment_of_v;
  /// Determines the common reference type of the types T..., that is, the type to which all the types in T... 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/common_reference)
  class basic_common_reference {
  };
  /// std::integral_constant wraps a static constant of specified type. It is the base class for the C++ type traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/integral_constant)
  class bool_constant {
  };
  /// Determines the common reference type of the types T..., that is, the type to which all the types in T... 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/common_reference)
  class common_reference {
  };
  /// Determines the common reference type of the types T..., that is, the type to which all the types in T... 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/common_reference)
  class common_reference_t {
  };
  /// Determines the common type among all types T..., that is the type all T... can be implicitly converted to. If such a type exists (as determined according to the rules below), the member type names that type. Otherwise, there is no member type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/common_type)
  class common_type {
  };
  /// Determines the common type among all types T..., that is the type all T... can be implicitly converted to. If such a type exists (as determined according to the rules below), the member type names that type. Otherwise, there is no member type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/common_type)
  class common_type_t {
  };
  /// Provides member typedef type, which is defined as T if B is true at compile time, or as F if B is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/conditional)
  class conditional {
  };
  /// Provides member typedef type, which is defined as T if B is true at compile time, or as F if B is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/conditional)
  class conditional_t {
  };
  /// Forms the logical conjunction of the type traits B..., effectively performing a logical AND on the sequence of traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/conjunction)
  class conjunction {
  };
  /// Forms the logical conjunction of the type traits B..., effectively performing a logical AND on the sequence of traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/conjunction)
  extern auto conjunction_v;
  /// Performs the type conversions equivalent to the ones performed when passing function arguments by value. Formally:
  /// [cppreference](https://en.cppreference.com/w/cpp/types/decay)
  class decay {
  };
  /// Performs the type conversions equivalent to the ones performed when passing function arguments by value. Formally:
  /// [cppreference](https://en.cppreference.com/w/cpp/types/decay)
  class decay_t {
  };
  /// Forms the logical disjunction of the type traits B..., effectively performing a logical OR on the sequence of traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/disjunction)
  class disjunction {
  };
  /// Forms the logical disjunction of the type traits B..., effectively performing a logical OR on the sequence of traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/disjunction)
  extern auto disjunction_v;
  /// If B is true, std::enable_if has a public member typedef type, equal to T; otherwise, there is no member typedef.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/enable_if)
  class enable_if {
  };
  /// If B is true, std::enable_if has a public member typedef type, equal to T; otherwise, there is no member typedef.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/enable_if)
  class enable_if_t {
  };
  /// If T is an array type, provides the member constant value equal to the number of elements along the Nth dimension of the array, if N is in [​0​, std::rank<T>::value). For any other type, or if T is an array of unknown bound along its first dimension and N is ​0​, value is ​0​.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/extent)
  class extent {
  };
  /// If T is an array type, provides the member constant value equal to the number of elements along the Nth dimension of the array, if N is in [​0​, std::rank<T>::value). For any other type, or if T is an array of unknown bound along its first dimension and N is ​0​, value is ​0​.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/extent)
  extern auto extent_v;
  /// std::integral_constant wraps a static constant of specified type. It is the base class for the C++ type traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/integral_constant)
  class false_type {
  };
  /// std::has_unique_object_representations is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/has_unique_object_representations)
  class has_unique_object_representations {
  };
  /// std::has_unique_object_representations is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/has_unique_object_representations)
  extern auto has_unique_object_representations_v;
  /// std::has_virtual_destructor is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/has_virtual_destructor)
  class has_virtual_destructor {
  };
  /// std::has_virtual_destructor is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/has_virtual_destructor)
  extern auto has_virtual_destructor_v;
  /// std::integral_constant wraps a static constant of specified type. It is the base class for the C++ type traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/integral_constant)
  class integral_constant {
  };
  /// Deduces the return type of an INVOKE expression at compile time.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/result_of)
  class invoke_result {
  };
  /// Deduces the return type of an INVOKE expression at compile time.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/result_of)
  class invoke_result_t {
  };
  /// std::is_abstract is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_abstract)
  class is_abstract {
  };
  /// std::is_abstract is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_abstract)
  extern auto is_abstract_v;
  /// std::is_aggregate is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_aggregate)
  class is_aggregate {
  };
  /// std::is_aggregate is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_aggregate)
  extern auto is_aggregate_v;
  /// std::is_arithmetic is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_arithmetic)
  class is_arithmetic {
  };
  /// std::is_arithmetic is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_arithmetic)
  extern auto is_arithmetic_v;
  /// std::is_array is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_array)
  class is_array {
  };
  /// std::is_array is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_array)
  extern auto is_array_v;
  /// If the expression std::declval<T>() = std::declval<U>() is well-formed in unevaluated context, provides the member constant value equal to true. Otherwise, value is false. Access checks are performed as if from a context unrelated to either type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_assignable)
  class is_assignable {
  };
  /// If the expression std::declval<T>() = std::declval<U>() is well-formed in unevaluated context, provides the member constant value equal to true. Otherwise, value is false. Access checks are performed as if from a context unrelated to either type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_assignable)
  extern auto is_assignable_v;
  /// std::is_base_of is a BinaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_base_of)
  class is_base_of {
  };
  /// std::is_base_of is a BinaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_base_of)
  extern auto is_base_of_v;
  /// std::is_bounded_array is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_bounded_array)
  class is_bounded_array {
  };
  /// std::is_bounded_array is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_bounded_array)
  extern auto is_bounded_array_v;
  /// std::is_class is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_class)
  class is_class {
  };
  /// std::is_class is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_class)
  extern auto is_class_v;
  /// std::is_compound is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_compound)
  class is_compound {
  };
  /// std::is_compound is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_compound)
  extern auto is_compound_v;
  /// std::is_const is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_const)
  class is_const {
  };
  /// std::is_const is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_const)
  extern auto is_const_v;
  /// Detects whether the function call occurs within a constant-evaluated context. Returns true if the evaluation of the call occurs within the evaluation of an expression or conversion that is manifestly constant-evaluated; otherwise returns false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constant_evaluated)
  bool is_constant_evaluated();
  /// If T is an object or reference type and the variable definition T obj(std::declval<Args>()...); is well-formed, provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constructible)
  class is_constructible {
  };
  /// If T is an object or reference type and the variable definition T obj(std::declval<Args>()...); is well-formed, provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constructible)
  extern auto is_constructible_v;
  /// If the imaginary function definition To test() { return std::declval<From>(); } is well-formed, (that is, either std::declval<From>() can be converted to To using implicit conversions, or both From and To are possibly cv-qualified void), provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_convertible)
  class is_convertible {
  };
  /// If the imaginary function definition To test() { return std::declval<From>(); } is well-formed, (that is, either std::declval<From>() can be converted to To using implicit conversions, or both From and To are possibly cv-qualified void), provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_convertible)
  extern auto is_convertible_v;
  /// checks if a type has a copy assignment operator (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_assignable)
  class is_copy_assignable {
  };
  /// Include `<type_traits>` to use `std::is_copy_assignable_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_assignable)
  extern auto is_copy_assignable_v;
  /// checks if a type has a copy constructor (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_constructible)
  class is_copy_constructible {
  };
  /// Include `<type_traits>` to use `std::is_copy_constructible_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_constructible)
  extern auto is_copy_constructible_v;
  /// Determines whether mp and mq refer corresponding members in the common initial sequence of S1 and S2. The program is ill-formed if either S1 or S2 is an incomplete type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_corresponding_member)
  bool is_corresponding_member(M1 S1::* mp, M2 S2::* mq);
  /// Provides the member constant value equal to std::is_constructible<T>::value.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_default_constructible)
  class is_default_constructible {
  };
  /// Provides the member constant value equal to std::is_constructible<T>::value.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_default_constructible)
  extern auto is_default_constructible_v;
  /// If T is a reference type, provides the member constant value equal to true.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_destructible)
  class is_destructible {
  };
  /// If T is a reference type, provides the member constant value equal to true.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_destructible)
  extern auto is_destructible_v;
  /// std::is_empty is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_empty)
  class is_empty {
  };
  /// std::is_empty is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_empty)
  extern auto is_empty_v;
  /// std::is_enum is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_enum)
  class is_enum {
  };
  /// std::is_enum is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_enum)
  extern auto is_enum_v;
  /// std::is_final is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_final)
  class is_final {
  };
  /// std::is_final is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_final)
  extern auto is_final_v;
  /// std::is_floating_point is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_floating_point)
  class is_floating_point {
  };
  /// std::is_floating_point is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_floating_point)
  extern auto is_floating_point_v;
  /// std::is_function is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_function)
  class is_function {
  };
  /// std::is_function is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_function)
  extern auto is_function_v;
  /// std::is_fundamental is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_fundamental)
  class is_fundamental {
  };
  /// std::is_fundamental is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_fundamental)
  extern auto is_fundamental_v;
  /// std::is_implicit_lifetime is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_implicit_lifetime)
  class is_implicit_lifetime;
  /// std::is_integral is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_integral)
  class is_integral {
  };
  /// std::is_integral is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_integral)
  extern auto is_integral_v;
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  class is_invocable {
  };
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  class is_invocable_r {
  };
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  extern auto is_invocable_r_v;
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  extern auto is_invocable_v;
  /// If T and U are layout-compatible types, provides the member constant value equal to true. Otherwise value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_layout_compatible)
  class is_layout_compatible;
  /// Include `<type_traits>` to use `std::is_layout_compatible_v`.
  extern auto is_layout_compatible_v;
  /// std::is_literal_type is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_literal_type)
  class is_literal_type {
  };
  /// std::is_literal_type is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_literal_type)
  extern auto is_literal_type_v;
  /// std::is_lvalue_reference is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_lvalue_reference)
  class is_lvalue_reference {
  };
  /// std::is_lvalue_reference is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_lvalue_reference)
  extern auto is_lvalue_reference_v;
  /// std::is_member_function_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_member_function_pointer)
  class is_member_function_pointer {
  };
  /// std::is_member_function_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_member_function_pointer)
  extern auto is_member_function_pointer_v;
  /// std::is_member_object_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_member_object_pointer)
  class is_member_object_pointer {
  };
  /// std::is_member_object_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_member_object_pointer)
  extern auto is_member_object_pointer_v;
  /// std::is_member_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_member_pointer)
  class is_member_pointer {
  };
  /// std::is_member_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_member_pointer)
  extern auto is_member_pointer_v;
  /// checks if a type has a move assignment operator (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_assignable)
  class is_move_assignable {
  };
  /// Include `<type_traits>` to use `std::is_move_assignable_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_assignable)
  extern auto is_move_assignable_v;
  /// checks if a type can be constructed from an rvalue reference (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_constructible)
  class is_move_constructible {
  };
  /// Include `<type_traits>` to use `std::is_move_constructible_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_constructible)
  extern auto is_move_constructible_v;
  /// If the expression std::declval<T>() = std::declval<U>() is well-formed in unevaluated context, provides the member constant value equal to true. Otherwise, value is false. Access checks are performed as if from a context unrelated to either type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_assignable)
  class is_nothrow_assignable {
  };
  /// If the expression std::declval<T>() = std::declval<U>() is well-formed in unevaluated context, provides the member constant value equal to true. Otherwise, value is false. Access checks are performed as if from a context unrelated to either type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_assignable)
  extern auto is_nothrow_assignable_v;
  /// If T is an object or reference type and the variable definition T obj(std::declval<Args>()...); is well-formed, provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constructible)
  class is_nothrow_constructible {
  };
  /// If T is an object or reference type and the variable definition T obj(std::declval<Args>()...); is well-formed, provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constructible)
  extern auto is_nothrow_constructible_v;
  /// If the imaginary function definition To test() { return std::declval<From>(); } is well-formed, (that is, either std::declval<From>() can be converted to To using implicit conversions, or both From and To are possibly cv-qualified void), provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_convertible)
  class is_nothrow_convertible {
  };
  /// If the imaginary function definition To test() { return std::declval<From>(); } is well-formed, (that is, either std::declval<From>() can be converted to To using implicit conversions, or both From and To are possibly cv-qualified void), provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_convertible)
  extern auto is_nothrow_convertible_v;
  /// checks if a type has a copy assignment operator (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_assignable)
  class is_nothrow_copy_assignable {
  };
  /// Include `<type_traits>` to use `std::is_nothrow_copy_assignable_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_assignable)
  extern auto is_nothrow_copy_assignable_v;
  /// checks if a type has a copy constructor (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_constructible)
  class is_nothrow_copy_constructible {
  };
  /// Include `<type_traits>` to use `std::is_nothrow_copy_constructible_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_constructible)
  extern auto is_nothrow_copy_constructible_v;
  /// Provides the member constant value equal to std::is_constructible<T>::value.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_default_constructible)
  class is_nothrow_default_constructible {
  };
  /// Provides the member constant value equal to std::is_constructible<T>::value.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_default_constructible)
  extern auto is_nothrow_default_constructible_v;
  /// If T is a reference type, provides the member constant value equal to true.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_destructible)
  class is_nothrow_destructible {
  };
  /// If T is a reference type, provides the member constant value equal to true.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_destructible)
  extern auto is_nothrow_destructible_v;
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  class is_nothrow_invocable {
  };
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  class is_nothrow_invocable_r {
  };
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  extern auto is_nothrow_invocable_r_v;
  /// Determines whether INVOKE(std::declval<Fn>(), std::declval<ArgTypes>()...) is well formed when treated as an unevaluated operand.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_invocable)
  extern auto is_nothrow_invocable_v;
  /// checks if a type has a move assignment operator (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_assignable)
  class is_nothrow_move_assignable {
  };
  /// Include `<type_traits>` to use `std::is_nothrow_move_assignable_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_assignable)
  extern auto is_nothrow_move_assignable_v;
  /// checks if a type can be constructed from an rvalue reference (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_constructible)
  class is_nothrow_move_constructible {
  };
  /// Include `<type_traits>` to use `std::is_nothrow_move_constructible_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_constructible)
  extern auto is_nothrow_move_constructible_v;
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  class is_nothrow_swappable {
  };
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  extern auto is_nothrow_swappable_v;
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  class is_nothrow_swappable_with {
  };
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  extern auto is_nothrow_swappable_with_v;
  /// std::is_null_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_null_pointer)
  class is_null_pointer {
  };
  /// std::is_null_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_null_pointer)
  extern auto is_null_pointer_v;
  /// std::is_object is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_object)
  class is_object {
  };
  /// std::is_object is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_object)
  extern auto is_object_v;
  /// std::is_pod is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_pod)
  class is_pod {
  };
  /// std::is_pod is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_pod)
  extern auto is_pod_v;
  /// std::is_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_pointer)
  class is_pointer {
  };
  /// If Derived is unambiguously derived from Base and every Derived object is pointer-interconvertible with its Base subobject, or if both are the same non-union class (in both cases ignoring cv-qualification), provides the member constant value equal to true. Otherwise value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_pointer_interconvertible_base_of)
  class is_pointer_interconvertible_base_of;
  /// Include `<type_traits>` to use `std::is_pointer_interconvertible_base_of_v`.
  extern auto is_pointer_interconvertible_base_of_v;
  /// Given an object s of type S, determines whether s.*mp refers to a subobject of s and s is pointer-interconvertible with its subobject s.*mp. The program is ill-formed if S is not a complete type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_pointer_interconvertible_with_class)
  bool is_pointer_interconvertible_with_class(M S::* mp);
  /// std::is_pointer is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_pointer)
  extern auto is_pointer_v;
  /// std::is_polymorphic is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_polymorphic)
  class is_polymorphic {
  };
  /// std::is_polymorphic is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_polymorphic)
  extern auto is_polymorphic_v;
  /// std::is_reference is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_reference)
  class is_reference {
  };
  /// std::is_reference is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_reference)
  extern auto is_reference_v;
  /// std::is_rvalue_reference is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_rvalue_reference)
  class is_rvalue_reference {
  };
  /// std::is_rvalue_reference is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_rvalue_reference)
  extern auto is_rvalue_reference_v;
  /// If T and U name the same type (taking into account const/volatile qualifications), provides the member constant value equal to true. Otherwise value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_same)
  class is_same {
  };
  /// If T and U name the same type (taking into account const/volatile qualifications), provides the member constant value equal to true. Otherwise value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_same)
  extern auto is_same_v;
  /// std::is_scalar is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_scalar)
  class is_scalar {
  };
  /// std::is_scalar is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_scalar)
  extern auto is_scalar_v;
  /// std::is_scoped_enum is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_scoped_enum)
  extern auto is_scoped_enum;
  /// Include `<type_traits>` to use `std::is_scoped_enum_v`.
  extern auto is_scoped_enum_v;
  /// std::is_signed is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_signed)
  class is_signed {
  };
  /// std::is_signed is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_signed)
  extern auto is_signed_v;
  /// std::is_standard_layout is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_standard_layout)
  class is_standard_layout {
  };
  /// std::is_standard_layout is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_standard_layout)
  extern auto is_standard_layout_v;
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  class is_swappable {
  };
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  extern auto is_swappable_v;
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  class is_swappable_with {
  };
  /// If the expressions swap(std::declval<T>(), std::declval<U>()) and swap(std::declval<U>(), std::declval<T>()) are both well-formed in unevaluated context after using std::swap; (see Swappable), provides the member constant value equal true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_swappable)
  extern auto is_swappable_with_v;
  /// std::is_trivial is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_trivial)
  class is_trivial {
  };
  /// std::is_trivial is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_trivial)
  extern auto is_trivial_v;
  /// If the expression std::declval<T>() = std::declval<U>() is well-formed in unevaluated context, provides the member constant value equal to true. Otherwise, value is false. Access checks are performed as if from a context unrelated to either type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_assignable)
  class is_trivially_assignable {
  };
  /// If the expression std::declval<T>() = std::declval<U>() is well-formed in unevaluated context, provides the member constant value equal to true. Otherwise, value is false. Access checks are performed as if from a context unrelated to either type.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_assignable)
  extern auto is_trivially_assignable_v;
  /// If T is an object or reference type and the variable definition T obj(std::declval<Args>()...); is well-formed, provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constructible)
  class is_trivially_constructible {
  };
  /// If T is an object or reference type and the variable definition T obj(std::declval<Args>()...); is well-formed, provides the member constant value equal to true. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_constructible)
  extern auto is_trivially_constructible_v;
  /// checks if a type has a copy assignment operator (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_assignable)
  class is_trivially_copy_assignable {
  };
  /// Include `<type_traits>` to use `std::is_trivially_copy_assignable_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_assignable)
  extern auto is_trivially_copy_assignable_v;
  /// checks if a type has a copy constructor (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_constructible)
  class is_trivially_copy_constructible {
  };
  /// Include `<type_traits>` to use `std::is_trivially_copy_constructible_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_copy_constructible)
  extern auto is_trivially_copy_constructible_v;
  /// std::is_trivially_copyable is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_trivially_copyable)
  class is_trivially_copyable {
  };
  /// std::is_trivially_copyable is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_trivially_copyable)
  extern auto is_trivially_copyable_v;
  /// Provides the member constant value equal to std::is_constructible<T>::value.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_default_constructible)
  class is_trivially_default_constructible {
  };
  /// Provides the member constant value equal to std::is_constructible<T>::value.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_default_constructible)
  extern auto is_trivially_default_constructible_v;
  /// If T is a reference type, provides the member constant value equal to true.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_destructible)
  class is_trivially_destructible {
  };
  /// If T is a reference type, provides the member constant value equal to true.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_destructible)
  extern auto is_trivially_destructible_v;
  /// checks if a type has a move assignment operator (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_assignable)
  class is_trivially_move_assignable {
  };
  /// Include `<type_traits>` to use `std::is_trivially_move_assignable_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_assignable)
  extern auto is_trivially_move_assignable_v;
  /// checks if a type can be constructed from an rvalue reference (class template)
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_constructible)
  class is_trivially_move_constructible {
  };
  /// Include `<type_traits>` to use `std::is_trivially_move_constructible_v`.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_move_constructible)
  extern auto is_trivially_move_constructible_v;
  /// std::is_unbounded_array is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_unbounded_array)
  class is_unbounded_array {
  };
  /// std::is_unbounded_array is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_unbounded_array)
  extern auto is_unbounded_array_v;
  /// std::is_union is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_union)
  class is_union {
  };
  /// std::is_union is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_union)
  extern auto is_union_v;
  /// std::is_unsigned is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_unsigned)
  class is_unsigned {
  };
  /// std::is_unsigned is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_unsigned)
  extern auto is_unsigned_v;
  /// std::is_virtual_base_of is a BinaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_virtual_base_of)
  class is_virtual_base_of;
  /// Include `<type_traits>` to use `std::is_virtual_base_of_v`.
  extern auto is_virtual_base_of_v;
  /// std::is_void is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_void)
  class is_void {
  };
  /// std::is_void is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_void)
  extern auto is_void_v;
  /// std::is_volatile is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_volatile)
  class is_volatile {
  };
  /// std::is_volatile is a UnaryTypeTrait.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_volatile)
  extern auto is_volatile_v;
  /// Determines whether the pointer ptr points to an object that is within its lifetime.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/is_within_lifetime)
  consteval bool is_within_lifetime(const T* ptr);
  /// If T is an integral (except bool) or enumeration type, provides the member typedef type which is the signed integer type corresponding to T, with the same cv-qualifiers.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/make_signed)
  class make_signed {
  };
  /// If T is an integral (except bool) or enumeration type, provides the member typedef type which is the signed integer type corresponding to T, with the same cv-qualifiers.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/make_signed)
  class make_signed_t {
  };
  /// If T is an integral (except bool) or enumeration type, provides the member typedef type which is the unsigned integer type corresponding to T, with the same cv-qualifiers.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/make_unsigned)
  class make_unsigned {
  };
  /// If T is an integral (except bool) or enumeration type, provides the member typedef type which is the unsigned integer type corresponding to T, with the same cv-qualifiers.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/make_unsigned)
  class make_unsigned_t {
  };
  /// Forms the logical negation of the type trait B.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/negation)
  class negation {
  };
  /// Forms the logical negation of the type trait B.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/negation)
  extern auto negation_v;
  /// If T is an array type, provides the member constant value equal to the number of dimensions of the array. For any other type, value is ​0​.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/rank)
  class rank {
  };
  /// If T is an array type, provides the member constant value equal to the number of dimensions of the array. For any other type, value is ​0​.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/rank)
  extern auto rank_v;
  /// Let V be std::remove_cv_t<U> if U is a scalar type or cv void, or U otherwise. If T is a reference type, and given a hypothetic expression e such that decltype(e) is V, the variable definition T ref(e); is well-formed and binds a temporary object to ref, then provides the member constant value equal to true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/reference_constructs_from_temporary)
  class reference_constructs_from_temporary;
  /// Let V be std::remove_cv_t<U> if U is a scalar type or cv ﻿ void, or U otherwise. If T is a reference type, and given a hypothetical expression e such that decltype(e) is V, the variable definition T ref = e; is well-formed and binds a temporary object to ref, then provides the member constant value equal to true. Otherwise, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/reference_converts_from_temporary)
  class reference_converts_from_temporary;
  /// If T is a multidimensional array of some type X, provides the member typedef type equal to X, otherwise type is T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_all_extents)
  class remove_all_extents {
  };
  /// If T is a multidimensional array of some type X, provides the member typedef type equal to X, otherwise type is T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_all_extents)
  class remove_all_extents_t {
  };
  /// Provides the member typedef type which is the same as T, except that its topmost cv-qualifiers are removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cv)
  class remove_const {
  };
  /// Provides the member typedef type which is the same as T, except that its topmost cv-qualifiers are removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cv)
  class remove_const_t {
  };
  /// Provides the member typedef type which is the same as T, except that its topmost cv-qualifiers are removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cv)
  class remove_cv {
  };
  /// Provides the member typedef type which is the same as T, except that its topmost cv-qualifiers are removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cv)
  class remove_cv_t {
  };
  /// If the type T is a reference type, provides the member typedef type which is the type referred to by T with its topmost cv-qualifiers removed. Otherwise type is T with its topmost cv-qualifiers removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cvref)
  class remove_cvref {
  };
  /// If the type T is a reference type, provides the member typedef type which is the type referred to by T with its topmost cv-qualifiers removed. Otherwise type is T with its topmost cv-qualifiers removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cvref)
  class remove_cvref_t {
  };
  /// If T is an array of some type X, provides the member typedef type equal to X, otherwise type is T. Note that if T is a multidimensional array, only the first dimension is removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_extent)
  class remove_extent {
  };
  /// If T is an array of some type X, provides the member typedef type equal to X, otherwise type is T. Note that if T is a multidimensional array, only the first dimension is removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_extent)
  class remove_extent_t {
  };
  /// Provides the member typedef type which is the type pointed to by T, or, if T is not a pointer, then type is the same as T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_pointer)
  class remove_pointer {
  };
  /// Provides the member typedef type which is the type pointed to by T, or, if T is not a pointer, then type is the same as T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_pointer)
  class remove_pointer_t {
  };
  /// If the type T is a reference type, provides the member typedef type which is the type referred to by T. Otherwise type is T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_reference)
  class remove_reference {
  };
  /// If the type T is a reference type, provides the member typedef type which is the type referred to by T. Otherwise type is T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_reference)
  class remove_reference_t {
  };
  /// Provides the member typedef type which is the same as T, except that its topmost cv-qualifiers are removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cv)
  class remove_volatile {
  };
  /// Provides the member typedef type which is the same as T, except that its topmost cv-qualifiers are removed.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/remove_cv)
  class remove_volatile_t {
  };
  /// Deduces the return type of an INVOKE expression at compile time.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/result_of)
  class result_of {
  };
  /// Deduces the return type of an INVOKE expression at compile time.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/result_of)
  class result_of_t {
  };
  /// std::integral_constant wraps a static constant of specified type. It is the base class for the C++ type traits.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/integral_constant)
  class true_type {
  };
  /// Provides the member typedef type that names T (i.e., the identity transformation).
  /// [cppreference](https://en.cppreference.com/w/cpp/types/type_identity)
  class type_identity {
  };
  /// Provides the member typedef type that names T (i.e., the identity transformation).
  /// [cppreference](https://en.cppreference.com/w/cpp/types/type_identity)
  class type_identity_t {
  };
  /// If T is a complete enumeration (enum) type, provides a member typedef type that names the underlying type of T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/underlying_type)
  class underlying_type {
  };
  /// If T is a complete enumeration (enum) type, provides a member typedef type that names the underlying type of T.
  /// [cppreference](https://en.cppreference.com/w/cpp/types/underlying_type)
  class underlying_type_t {
  };
  /// Utility metafunction that maps a sequence of any types to the type void. 
  /// [cppreference](https://en.cppreference.com/w/cpp/types/void_t)
  class void_t {
  };
}
