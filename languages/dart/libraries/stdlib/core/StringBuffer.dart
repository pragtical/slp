/// A class for concatenating strings efficiently.
///
/// Allows for the incremental building of a string using `write*()` methods. The strings are concatenated to a single string only when toString is called.
class StringBuffer implements StringSink {

  /// Creates a string buffer containing the provided `content`.
  StringBuffer([ Object content = "" ]);

  /// Clears the string buffer.
  void clear();

  /// Returns whether the buffer is empty. This is a constant-time operation.
  bool isEmpty;

  /// Returns whether the buffer is not empty. This is a constant-time operation.
  bool isNotEmpty;

  /// Returns the length of the content that has been accumulated so far. This is a constant-time operation.
  int length;

  /// Returns the contents of buffer as a single string.
  String toString();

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
  void writeln([ Object? obj = "" ]);

}
