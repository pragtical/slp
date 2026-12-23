/// Use `StringSink` from `dart:core` as a class type.
class StringSink {

  /// Writes the string representation of `object`.
  ///
  /// Converts `object` to a string using `object.toString()`.
  void write(Object? object);

  /// Writes the elements of `objects` separated by `separator`.
  ///
  /// Writes the string representation of every element of `objects`, in iteration order, and writes `separator` between any two elements.
  void writeAll(Iterable objects, [ String separator = "" ]);

  /// Writes a string containing the character with code point `charCode`.
  ///
  /// Equivalent to `write(String.fromCharCode(charCode))`.
  void writeCharCode(int charCode);

  /// Writes the string representation of `object` followed by a newline.
  ///
  /// Equivalent to `buffer.write(object)` followed by `buffer.write("\n")`.
  void writeln([ Object? object = "" ]);

}
