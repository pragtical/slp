/// Qualify names in `std` after including `<concepts>`.
namespace std {
  /// The concept assignable_from<LHS, RHS> specifies that an expression of the type and value category specified by RHS can be assigned to an lvalue expression whose type is specified by LHS.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/assignable_from)
  class assignable_from;
  /// The concept common_reference_with<T, U> specifies that two types T and U share a common reference type (as computed by std::common_reference_t) to which both can be converted.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/common_reference_with)
  class common_reference_with;
  /// The concept common_with<T, U> specifies that two types T and U share a common type (as computed by std::common_type_t) to which both can be converted.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/common_with)
  class common_with;
  /// The constructible_from concept specifies that a variable of type T can be initialized with the given set of argument types Args....
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/constructible_from)
  extern auto constructible_from;
  /// The concept convertible_to<From, To> specifies that an expression of the same type and value category as those of std::declval<From>() can be implicitly and explicitly converted to the type To, and the two forms of conversion produce equal results.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/convertible_to)
  class convertible_to;
  /// The concept copy_constructible is satisfied if T is an lvalue reference type, or if it is a move_constructible object type where an object of that type can constructed from a (possibly const) lvalue or const rvalue of that type in both direct- and copy-initialization contexts with the usual semantics (a copy is constructed with the source unchanged).
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/copy_constructible)
  class copy_constructible;
  /// The concept copyable<T> specifies that T is a movable object type that can also be copied (that is, it supports copy construction and copy assignment).
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/copyable)
  class copyable;
  /// The default_initializable concept checks whether variables of type T can be
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/default_initializable)
  class default_initializable;
  /// The concept derived_from<Derived, Base> is satisfied if and only if Base is a class type that is either Derived or a public and unambiguous base of Derived, ignoring cv-qualifiers.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/derived_from)
  class derived_from;
  /// The concept destructible specifies the concept of all types whose instances can safely be destroyed at the end of their lifetime (including reference types).
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/destructible)
  class destructible;
  /// The concept std::equality_comparable specifies that the comparison operators == and != on T reflects equality: == yields true if and only if the operands are equal.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/equality_comparable)
  class equality_comparable;
  /// The concept std::equality_comparable specifies that the comparison operators == and != on T reflects equality: == yields true if and only if the operands are equal.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/equality_comparable)
  class equality_comparable_with;
  /// The concept equivalence_relation<R, T, U> specifies that the relation R imposes an equivalence relation on its arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/equivalence_relation)
  class equivalence_relation;
  /// The concept floating_point<T> is satisfied if and only if T is a floating-point type.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/floating_point)
  class floating_point;
  /// The concept integral<T> is satisfied if and only if T is an integral type.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/integral)
  class integral;
  /// The invocable concept specifies that a callable type F can be called with a set of arguments Args... using the function template std::invoke.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/invocable)
  class invocable;
  /// The concept movable<T> specifies that T is an object type that can be moved (that is, it can be move constructed, move assigned, and lvalues of type T can be swapped).
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/movable)
  class movable;
  /// The concept move_constructible is satisfied if T is a reference type, or if it is an object type where an object of that type can be constructed from an rvalue of that type in both direct- and copy-initialization contexts, with the usual semantics.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/move_constructible)
  class move_constructible;
  /// The concept std::predicate<F, Args...> specifies that F is a predicate that accepts arguments whose types and value categories are encoded by Args..., i.e., it can be invoked with these arguments to produce a boolean-testable result.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/predicate)
  class predicate;
  /// The regular concept specifies that a type is regular, that is, it is copyable, default constructible, and equality comparable. It is satisfied by types that behave similarly to built-in types like int, and that are comparable with ==.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/regular)
  class regular;
  /// The invocable concept specifies that a callable type F can be called with a set of arguments Args... using the function template std::invoke.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/invocable)
  class regular_invocable;
  /// The concept relation<R, T, U> specifies that R defines a binary relation over the set of expressions whose type and value category are those encoded by either T or U.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/relation)
  class relation;
  /// The concept same_as<T, U> is satisfied if and only if T and U denote the same type.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/same_as)
  class same_as;
  /// The semiregular concept specifies that a type is both copyable and default constructible. It is satisfied by types that behave similarly to built-in types like int, except that they need not support comparison with ==.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/semiregular)
  class semiregular;
  /// The concept signed_integral<T> is satisfied if and only if T is an integral type and std::is_signed_v<T> is true.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/signed_integral)
  class signed_integral;
  /// The concept strict_weak_order<R, T, U> specifies that the relation R imposes a strict weak ordering on its arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/strict_weak_order)
  class strict_weak_order;
  /// The concept swappable<T> specifies that lvalues of type T are swappable.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/swappable)
  class swappable;
  /// The concept swappable<T> specifies that lvalues of type T are swappable.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/swappable)
  class swappable_with;
  /// The concept std::totally_ordered specifies that the comparison operators ==,!=,<,>,<=,>= on a type yield results consistent with a strict total order on the type.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/totally_ordered)
  class totally_ordered;
  /// The concept std::totally_ordered specifies that the comparison operators ==,!=,<,>,<=,>= on a type yield results consistent with a strict total order on the type.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/totally_ordered)
  class totally_ordered_with;
  /// The concept unsigned_integral<T> is satisfied if and only if T is an integral type and std::is_signed_v<T> is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/concepts/unsigned_integral)
  class unsigned_integral;
}
/// Qualify names in `std::ranges` after including `<concepts>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<concepts>`.
  namespace ranges {
    /// Exchanges the values referenced by t and u.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/ranges/swap)
    void ranges:: swap(T&& t, U&& u);
  }
}
