/// A specialized RangeError used when an index is not in the range `0..indexable.length-1`.
///
/// Also contains the indexable object, its length at the time of the error, and the invalid index itself.
class IndexError extends ArgumentError implements RangeError {

  /// Creates a new IndexError stating that `invalidValue` is not a valid index into `indexable`.
  ///
  /// The `length` is the length of `indexable` at the time of the error. If `length` is omitted, it defaults to `indexable.length`.
  IndexError(int invalidValue, dynamic indexable, [ String? name, String? message, int? length, ]);

  /// Creates a new IndexError stating that `invalidValue` is not a valid index into `indexable`.
  ///
  /// The `length` is the length of `indexable` at the time of the error.
  ///
  /// Available since Dart 2.19.
  IndexError.withLength(int invalidValue, int length, { Object? indexable, String? name, String? message, });

  /// Check that `index` is a valid index into an indexable object.
  ///
  /// Throws if `index` is not a valid index.
  ///
  /// Available since Dart 2.19.
  static int check(int index, int length, { Object? indexable, String? name, String? message, });

  /// The maximum value that value is allowed to assume.
  int end;

  /// The indexable object that invalidValue was not a valid index into.
  ///
  /// Can be, for example, a List or String, which both have index based operations.
  Object? indexable;

  /// The invalid value.
  int invalidValue;

  /// The length of indexable at the time of the error.
  int length;

  /// The minimum value that value is allowed to assume.
  int start;

}
