import java.nio.channels.Channels;

/**
 * Utility methods for channels and streams.
 */
public class Channels {

  /**
   * Constructs a stream that reads bytes from the given channel.
   * @param ch The channel from which bytes will be read
   * @return A new input stream
   */
  public static InputStream newInputStream(ReadableByteChannel ch);

  /**
   * Constructs a stream that writes bytes to the given channel.
   * @param ch The channel to which bytes will be written
   * @return A new output stream
   */
  public static OutputStream newOutputStream(WritableByteChannel ch);

  /**
   * Constructs a stream that reads bytes from the given channel.
   * @param ch The channel from which bytes will be read
   * @return A new input stream
   */
  public static InputStream newInputStream(AsynchronousByteChannel ch);

  /**
   * Constructs a stream that writes bytes to the given channel.
   * @param ch The channel to which bytes will be written
   * @return A new output stream
   */
  public static OutputStream newOutputStream(AsynchronousByteChannel ch);

  /**
   * Constructs a channel that reads bytes from the given stream.
   * @param in The stream from which bytes are to be read
   * @return A new readable byte channel
   */
  public static ReadableByteChannel newChannel(InputStream in);

  /**
   * Constructs a channel that writes bytes to the given stream.
   * @param out The stream to which bytes are to be written
   * @return A new writable byte channel
   */
  public static WritableByteChannel newChannel(OutputStream out);

  /**
   * Constructs a reader that decodes bytes from the given channel using the given decoder.
   * @param ch The channel from which bytes will be read
   * @param dec The charset decoder to be used
   * @param minBufferCap The minimum capacity of the internal byte buffer, or `-1` if an implementation-dependent default capacity is to be used
   * @return A new reader
   */
  public static Reader newReader(ReadableByteChannel ch, CharsetDecoder dec, int minBufferCap);

  /**
   * Constructs a reader that decodes bytes from the given channel according to the named charset.
   * @param ch The channel from which bytes will be read
   * @param csName The name of the charset to be used
   * @return A new reader
   * @throws UnsupportedCharsetException If no support for the named charset is available in this instance of the Java virtual machine
   */
  public static Reader newReader(ReadableByteChannel ch, String csName);

  /**
   * Constructs a reader that decodes bytes from the given channel according to the given charset.
   * @param ch The channel from which bytes will be read
   * @param charset The charset to be used
   * @return A new reader
   */
  public static Reader newReader(ReadableByteChannel ch, Charset charset);

  /**
   * Constructs a writer that encodes characters using the given encoder and writes the resulting bytes to the given channel.
   * @param ch The channel to which bytes will be written
   * @param enc The charset encoder to be used
   * @param minBufferCap The minimum capacity of the internal byte buffer, or `-1` if an implementation-dependent default capacity is to be used. The value of `minBufferCap` may be ignored
   * @return A new writer
   */
  public static Writer newWriter(WritableByteChannel ch, CharsetEncoder enc, int minBufferCap);

  /**
   * Constructs a writer that encodes characters according to the named charset and writes the resulting bytes to the given channel.
   * @param ch The channel to which bytes will be written
   * @param csName The name of the charset to be used
   * @return A new writer
   * @throws UnsupportedCharsetException If no support for the named charset is available in this instance of the Java virtual machine
   */
  public static Writer newWriter(WritableByteChannel ch, String csName);

  /**
   * Constructs a writer that encodes characters according to the given charset and writes the resulting bytes to the given channel.
   * @param ch The channel to which bytes will be written
   * @param charset The charset to be used
   * @return A new writer
   */
  public static Writer newWriter(WritableByteChannel ch, Charset charset);
}
