import groovy.io.PlatformLineWriter;

/** Use `groovy.io.PlatformLineWriter` to access these members. */
class PlatformLineWriter {

  /** Closes the stream, flushing it first. Once the stream has been closed, further write() or flush() invocations will cause an IOException to be thrown. Closing a previously closed stream has no effect. */
  void close();

  /** Flushes the stream. If the stream has saved any characters from the various write() methods in a buffer, write them immediately to their intended destination. Then, if that destination is another character or byte stream, flush it. Thus one flush() invocation will flush all the buffers in a chain of Writers and OutputStreams. */
  void flush();

  /** Writes characters while converting line endings to the platform format. */
  void write(char[] cbuf, int off, int len);

}
