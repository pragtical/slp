import java.lang.invoke.LambdaConversionException;

/**
 * LambdaConversionException
 */
public class LambdaConversionException extends Exception {

  /**
   * Constructs a `LambdaConversionException`.
   */
  public LambdaConversionException();

  /**
   * Constructs a `LambdaConversionException` with a message.
   * @param message the detail message
   */
  public LambdaConversionException(String message);

  /**
   * Constructs a `LambdaConversionException` with a message and cause.
   * @param message the detail message
   * @param cause the cause
   */
  public LambdaConversionException(String message, Throwable cause);

  /**
   * Constructs a `LambdaConversionException` with a cause.
   * @param cause the cause
   */
  public LambdaConversionException(Throwable cause);

  /**
   * Constructs a `LambdaConversionException` with a message, cause, and other settings.
   * @param message the detail message
   * @param cause the cause
   * @param enableSuppression whether or not suppressed exceptions are enabled
   * @param writableStackTrace whether or not the stack trace is writable
   */
  public LambdaConversionException(String message, Throwable cause, boolean enableSuppression, boolean writableStackTrace);
}
