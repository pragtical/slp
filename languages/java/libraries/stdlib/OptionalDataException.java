import java.io.OptionalDataException;

/**
 * Exception indicating the failure of an object read operation due to unread primitive data, or the end of data belonging to a serialized object in the stream.
 */
public class OptionalDataException extends ObjectStreamException {

  /**
   * The number of bytes of primitive data available to be read in the current buffer.
   */
  public int length;

  /**
   * True if there is no more data in the buffered part of the stream.
   */
  public boolean eof;
}
