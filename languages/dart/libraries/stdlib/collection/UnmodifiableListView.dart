import 'dart:collection';

/// An unmodifiable List view of another List.
///
/// The source of the elements may be a List or any Iterable with efficient Iterable.length and Iterable.elementAt.
class UnmodifiableListView extends ListBase implements List {

  /// Creates an unmodifiable list backed by `source`.
  ///
  /// The `source` of the elements may be a List or any Iterable with efficient Iterable.length and Iterable.elementAt.
  UnmodifiableListView(Iterable<E> source);

  /// This operation is not supported by an unmodifiable list.
  void add(E value);

  /// This operation is not supported by an unmodifiable list.
  void addAll(Iterable<E> iterable);

  /// Returns a view of this list as a list of `R` instances.
  ///
  /// If this list contains only instances of `R`, all read operations will work correctly. If any operation tries to read an element that is not an instance of `R`, the access will throw instead.
  List<R> cast<R>();

  /// This operation is not supported by an unmodifiable list.
  void clear();

  /// This operation is not supported by an unmodifiable list.
  void fillRange(int start, int end, [ E? fillValue ]);

  /// This operation is not supported by an unmodifiable list.
  void insert(int index, E element);

  /// This operation is not supported by an unmodifiable list.
  void insertAll(int at, Iterable<E> iterable);

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  E operator [](int index);

  /// This operation is not supported by an unmodifiable list.
  void operator []=(int index, E value);

  /// This operation is not supported by an unmodifiable list.
  bool remove(Object? element);

  /// This operation is not supported by an unmodifiable list.
  E removeAt(int index);

  /// This operation is not supported by an unmodifiable list.
  E removeLast();

  /// This operation is not supported by an unmodifiable list.
  void removeRange(int start, int end);

  /// This operation is not supported by an unmodifiable list.
  void removeWhere(bool test( E element ));

  /// This operation is not supported by an unmodifiable list.
  void replaceRange(int start, int end, Iterable<E> iterable);

  /// This operation is not supported by an unmodifiable list.
  void retainWhere(bool test( E element ));

  /// This operation is not supported by an unmodifiable list.
  void setAll(int at, Iterable<E> iterable);

  /// This operation is not supported by an unmodifiable list.
  void setRange(int start, int end, Iterable<E> iterable, [ int skipCount = 0, ]);

  /// This operation is not supported by an unmodifiable list.
  void shuffle([ Random? random ]);

  /// This operation is not supported by an unmodifiable list.
  void sort([ Comparator<E>? compare ]);

}
