import java.io.WriteAbortedException;

/**
 * Signals that one of the ObjectStreamExceptions was thrown during a write operation.
 */
public class WriteAbortedException extends ObjectStreamException {

  /**
   * Exception that was caught while writing the ObjectStream.
   */
  public Exception detail;

  /**
   * Constructs a WriteAbortedException with a string describing the exception and the exception causing the abort.
   * @param s String describing the exception.
   * @param ex Exception causing the abort.
   */
  public WriteAbortedException(String s, Exception ex);

  /**
   * Produce the message and include the message from the nested exception, if there is one.
   */
  public String getMessage();

  /**
   * Returns the exception that terminated the operation (the cause).
   * @return the exception that terminated the operation (the cause), which may be null.
   */
  public Throwable getCause();
}
