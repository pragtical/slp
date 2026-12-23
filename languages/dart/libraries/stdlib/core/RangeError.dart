/// Error thrown due to an argument value being outside an accepted range.
class RangeError extends ArgumentError {

  /// Creates a new RangeError stating that `index` is not a valid index into `indexable`.
  ///
  /// An optional `name` can specify the argument name that has the invalid value, and the `message` can override the default error description.
  RangeError.index(int index, dynamic indexable, [ String? name, String? message, int? length, ]);

  /// Create a new RangeError with the given `message`.
  RangeError(dynamic message);

  /// Create a new RangeError for a value being outside the valid range.
  ///
  /// The allowed range is from `minValue` to `maxValue`, inclusive. If `minValue` or `maxValue` are `null`, the range is infinite in that direction.
  RangeError.range(num invalidValue, int? minValue, int? maxValue, [ String? name, String? message, ]);

  /// Create a new RangeError with a message for the given `value`.
  ///
  /// An optional `name` can specify the argument name that has the invalid value, and the `message` can override the default error description.
  RangeError.value(num value, [ String? name, String? message ]);

  /// Check that an integer value is non-negative.
  ///
  /// Throws if the value is negative.
  static int checkNotNegative(int value, [ String? name, String? message ]);

  /// Check that `index` is a valid index into an indexable object.
  ///
  /// Throws if `index` is not a valid index into `indexable`.
  static int checkValidIndex(int index, dynamic indexable, [ String? name, int? length, String? message, ]);

  /// Check that a range represents a slice of an indexable object.
  ///
  /// Throws if the range is not valid for an indexable object with the given `length`. A range is valid for an indexable object with a given `length`
  static int checkValidRange(int start, int? end, int length, [ String? startName, String? endName, String? message, ]);

  /// Check that an integer `value` lies in a specific interval.
  ///
  /// Throws if `value` is not in the interval. The interval is from `minValue` to `maxValue`, both inclusive.
  static int checkValueInInterval(int value, int minValue, int maxValue, [ String? name, String? message, ]);

  /// The maximum value that value is allowed to assume.
  num? end;

  /// The invalid value.
  num? invalidValue;

  /// The minimum value that value is allowed to assume.
  num? start;

}
