import groovy.xml.streamingmarkupsupport.StreamingMarkupWriter;

/** Use `groovy.xml.streamingmarkupsupport.StreamingMarkupWriter` to access these members. */
class StreamingMarkupWriter {

  /** Closes the stream, flushing it first. Once the stream has been closed, further write() or flush() invocations will cause an IOException to be thrown. Closing a previously closed stream has no effect. */
  void close();

  /** Returns a writer view that applies XML escaping before delegating here. */
  Writer escaped();

  /** Flushes the stream. If the stream has saved any characters from the various write() methods in a buffer, write them immediately to their intended destination. Then, if that destination is another character or byte stream, flush it. Thus one flush() invocation will flush all the buffers in a chain of Writers and OutputStreams. */
  void flush();

  /** Returns the normalized target encoding used for numeric escape decisions. */
  String getEncoding();

  /** Returns whether the encoding came from an explicit or discoverable source. */
  boolean getEncodingKnown();

  /** Switches escaping rules between element text and attribute value output. */
  void setWritingAttribute(boolean writingAttribute);

  /** Returns a writer view that bypasses the additional escaping layer. */
  Writer unescaped();

  /** Writes a portion of an array of characters. */
  void write(char[] cbuf, int off, int len);

  /** Writes a single character. The character to be written is contained in the 16 low-order bits of the given integer value; the 16 high-order bits are ignored. */
  void write(int c);

}
