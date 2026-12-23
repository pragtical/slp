import std.typecons;

/// Encapsulates unique ownership of a resource.
struct Unique(T);

/// Creates a copy of a `Tuple` with its fields in _reverse order.
auto reverse(T)(T t);
/// `Rebindable!(T)` is a simple, efficient wrapper that behaves just like an object of type `T`, except that you can reassign it to refer to another object. For completeness, `Rebindable!(T)` aliases itself away to `T` if `T` is a non-const object type.
struct Rebindable(T);

/// Order the provided members to minimize size while preserving alignment. Alignment is not always optimal for 80-bit reals, nor for structs declared as align(1).
string alignForSize(E...)(const char[][] names...);

/// Defines a value paired with a distinctive "null" state that denotes the absence of a value. If default constructed, a `Nullable!T` object starts in the null state. Assigning it renders it non-null. Calling `nullify` can nullify it again.
struct Nullable(T);
/// Wrap a value that can be absent. Check `isNull` before accessing the contained value.
auto nullable(T)(T t);

/// Just like `Nullable!T`, except that the null state is defined as a particular value.
struct Nullable(T, T nullValue);
/// Wrap a value that can be absent. Check `isNull` before accessing the contained value.
auto nullable(alias nullValue, T)(T t);

/// Just like `Nullable!T`, except that the object refers to a value sitting elsewhere in memory.
struct NullableRef(T);
/// Wrap a value that can be absent. Check `isNull` before accessing the contained value.
auto nullableRef(T)(T* t);

/// `BlackHole!Base` is a subclass of `Base` which automatically implements all abstract member functions in `Base` as do-nothing functions. Each auto-implemented function just returns the default value of the return type without doing anything.
alias BlackHole(Base);

/// `WhiteHole!Base` is a subclass of `Base` which automatically implements all abstract member functions as functions that always fail. These functions simply throw an `Error` and never return. `Whitehole` is useful for trapping the use of class member functions that haven't been implemented.
alias WhiteHole(Base);

/// `AutoImplement` automatically implements (by default) all abstract member functions in the class or interface `Base` in specified way.
class AutoImplement(Base, alias how, alias what = isAbstractFunction);

/// `Typedef` allows the creation of a unique type which is based on an existing type. Unlike the `alias` feature, `Typedef` ensures the two types are not considered as equals.
struct Typedef(T, T init = T.init, string cookie=null);

/// A typesafe structure for storing combinations of enum values.
struct BitFlags(E, Flag!"unsafe" unsafe = No.unsafe);

/// Replaces all occurrences of `From` into `To`, in one or more types `T`. For example, `ReplaceType!(int, uint, Tuple!(int, float)[string])` yields `Tuple!(uint, float)[string]`. The types in which replacement is performed may be arbitrarily complex, including qualifiers, built-in type constructors (pointers, arrays, associative arrays, functions, and delegates), and template instantiations; replacement proceeds transitively through the type definition. However, member types in `struct`s or `class`es are not replaced because there are no ways to express the types resulting after replacement.
alias ReplaceType(From, To, T...);
