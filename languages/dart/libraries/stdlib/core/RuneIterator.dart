/// Iterator for reading runes (integer Unicode code points) of a Dart string.
class RuneIterator implements Iterator {

  /// Create an iterator positioned before the `index`th code unit of the string.
  ///
  /// When created, there is no current value. A moveNext will use the rune starting at `index` the current value, and a movePrevious will use the rune ending just before `index` as the current value.
  RuneIterator.at(String string, int index);

  /// Create an iterator positioned at the beginning of the string.
  RuneIterator(String string);

  /// The rune (integer Unicode code point) starting at the current position in the string.
  ///
  /// The value is -1 if there is no current code point.
  int current;

  /// A string containing the current rune.
  ///
  /// For runes outside the basic multilingual plane, this will be a String of length 2, containing two code units.
  String currentAsString;

  /// The number of code units comprising the current rune.
  ///
  /// Returns zero if there is no current rune (current is -1).
  int currentSize;

  /// Move to the next code point.
  ///
  /// Returns `true` and updates current if there is a next code point. Returns `false` otherwise, and then there is no current code point.
  bool moveNext();

  /// Move back to the previous code point.
  ///
  /// Returns `true` and updates current if there is a previous code point. Returns `false` otherwise, and then there is no current code point.
  bool movePrevious();

  /// The starting position of the current rune in the string.
  ///
  /// Returns -1 if there is no current rune (current is -1).
  int rawIndex;

  /// Resets the iterator to the given index into the string.
  ///
  /// After this the current value is unset. You must call moveNext make the rune at the position current, or movePrevious for the last rune before the position.
  void reset([ int rawIndex = 0 ]);

  /// String being iterated.
  String string;

}
