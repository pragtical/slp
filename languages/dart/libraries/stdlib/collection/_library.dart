/// Classes and utilities that supplement the collection support in dart:core.
///
/// To use this library in your code:
library collection;

import 'dart:collection';

/// Base class for implementing Iterable.
///
/// This class implements all methods of Iterable, except Iterable.iterator, in terms of `iterator`.
typedef IterableBase = Iterable<E>;

/// This Iterable mixin implements all Iterable members except `iterator`.
///
/// All other methods are implemented in terms of `iterator`.
typedef IterableMixin = Iterable<E>;

/// Base mixin implementation of a List class.
///
/// `ListMixin` can be used as a mixin to make a class implement the `List` interface.
typedef ListMixin = ListBase<E>;

/// Mixin implementing a Map.
///
/// This mixin has a basic implementation of all but five of the members of Map. A basic `Map` class can be implemented by mixin in this class and implementing `keys`, `operator[]`, `operator[]=`, `remove` and `clear`. The remaining operations are implemented in terms of these five.
typedef MapMixin = MapBase<K, V>;

/// Mixin implementation of Set.
///
/// This class provides a base implementation of a `Set` that depends only on the abstract members: add, contains, lookup, remove, iterator, length and toSet.
typedef SetMixin = SetBase<E>;
