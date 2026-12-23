import java.nio.channels.CompletionHandler;

/**
 * A handler for consuming the result of an asynchronous I/O operation.
 */
public interface CompletionHandler {

  /**
   * Invoked when an operation has completed.
   * @param result The result of the I/O operation.
   * @param attachment The object attached to the I/O operation when it was initiated.
   */
  public void completed(V result, A attachment);

  /**
   * Invoked when an operation fails.
   * @param exc The exception to indicate why the I/O operation failed
   * @param attachment The object attached to the I/O operation when it was initiated.
   */
  public void failed(Throwable exc, A attachment);
}
