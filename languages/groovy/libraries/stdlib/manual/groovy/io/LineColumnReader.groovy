import groovy.io.LineColumnReader;

/** Use `groovy.io.LineColumnReader` to access these members. */
class LineColumnReader {

  /** Closes the stream and releases any system resources associated with it. Once the stream has been closed, further read(), ready(), mark(), reset(), or skip() invocations will throw an IOException. Closing a previously closed stream has no effect. */
  void close();

  /** Returns the current column number. */
  long getColumn();

  /** Returns the marked column number. */
  long getColumnMark();

  /** Returns the current line number. */
  long getLine();

  /** Returns the marked line number. */
  long getLineMark();

  /** Marks the present position in the stream. Subsequent calls to reset() will attempt to reposition the stream to this point. */
  void mark(int readAheadLimit);

  /** Reads a single character. */
  int read();

  /** Reads characters into an array. This method will block until some input is available, an I/O error occurs, or the end of the stream is reached. */
  int read(char[] chars);

  /** Reads characters into a portion of an array. */
  int read(char[] chars, int startOffset, int length);

  /** Not implemented. */
  int read(CharBuffer buffer);

  /** Reads a line of text. A line is considered to be terminated by any one of a line feed ('\n'), a carriage return ('\r'), or a carriage return followed immediately by a linefeed. */
  String readLine();

  /** Resets the stream to the most recent mark. */
  void reset();

  /** Sets the current column number. */
  void setColumn(long column);

  /** Sets the marked column number. */
  void setColumnMark(long columnMark);

  /** Sets the current line number. */
  void setLine(long line);

  /** Sets the marked line number. */
  void setLineMark(long lineMark);

  /** Skips characters. */
  long skip(long toSkip);

}
