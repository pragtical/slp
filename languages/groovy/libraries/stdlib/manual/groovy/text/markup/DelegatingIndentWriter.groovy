import groovy.text.markup.DelegatingIndentWriter;

/** Use `groovy.text.markup.DelegatingIndentWriter` to access these members. */
class DelegatingIndentWriter {

  /** Appends the specified character to this writer. */
  Writer append(char c);

  /** Appends the specified character sequence to this writer. */
  Writer append(CharSequence csq);

  /** Appends a subsequence of the specified character sequence to this writer. Appendable. */
  Writer append(CharSequence csq, int start, int end);

  /** Closes the stream, flushing it first. Once the stream has been closed, further write() or flush() invocations will cause an IOException to be thrown. Closing a previously closed stream has no effect. */
  void close();

  /** Flushes the stream. If the stream has saved any characters from the various write() methods in a buffer, write them immediately to their intended destination. Then, if that destination is another character or byte stream, flush it. Thus one flush() invocation will flush all the buffers in a chain of Writers and OutputStreams. */
  void flush();

  /** Increases the current indentation level. */
  int next();

  /** Decreases the current indentation level. */
  int previous();

  /** Writes an array of characters. */
  void write(char[] cbuf);

  /** Writes a portion of an array of characters. */
  void write(char[] cbuf, int off, int len);

  /** Writes a single character. The character to be written is contained in the 16 low-order bits of the given integer value; the 16 high-order bits are ignored. */
  void write(int c);

  /** Writes a string. */
  void write(String str);

  /** Writes a portion of a string. */
  void write(String str, int off, int len);

  /** Writes the current indentation prefix to the delegate writer. */
  void writeIndent();

}
