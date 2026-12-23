/// A file stream. Check `open` for a negative result and close the file when finished.
/// Available when the host registers this SDK add-on.
class file {
  /// Opens a file. The mode can be "r" for reading, "w" for writing, or "a" for appending. If
  /// the file couldn't be opened, a negative value is returned.
  int open(const string &in filename, const string &in mode);

  /// Closes the file. If no file is open, a negative value is returned.
  int close();

  /// Returns the size of the file, or a negative value if no file is open.
  int getSize();

  /// Returns true if the current position is at the end of the file.
  bool isEndOfFile();

  /// Reads length bytes into a string and returns it.
  string readString(uint length);

  /// Reads until a new line character, e.g. '\n', or end-of-file and returns the string. The
  /// new line character is also returned in the string.
  string readLine();

  /// Reads bytes as a signed integer number.
  int64 readInt(uint bytes);

  /// Reads bytes as an unsigned integer number.
  uint64 readUInt(uint bytes);

  /// Reads 4 bytes as a float number.
  float readFloat();

  /// Reads 8 bytes as a double number.
  double readDouble();

  /// Writes the bytes of the string into the file. Returns the number of bytes written, or a
  /// negative value on error.
  int writeString(const string &in str);

  /// Writes bytes as a signed integer value. Returns the number of bytes written, or a
  /// negative value on error.
  int writeInt(int64 value, uint bytes);

  /// Writes bytes as an unsigned integer value. Returns the number of bytes written, or a
  /// negative value on error.
  int writeUInt(uint64 value, uint bytes);

  /// Writes 4 bytes as a float value. Returns the number of bytes written, or a negative
  /// value on error.
  int writeFloat(float value);

  /// Writes 8 bytes as a double value. Returns the number of bytes written, or a negative
  /// value on error.
  int writeDouble(double value);

  /// Returns the current position in the file, or a negative value on error.
  int getPos();

  /// Sets the current position in the file. Returns the previous position or a negative value
  /// on error.
  int setPos(int pos);

  /// Moves the position delta bytes relative to the current position. Returns the previous
  /// position or a negative value on error.
  int movePos(int delta);
}
