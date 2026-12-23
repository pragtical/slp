import java.lang.annotation.AnnotationFormatError;

/**
 * Thrown when the annotation parser attempts to read an annotation from a class file and determines that the annotation is malformed.
 */
public class AnnotationFormatError extends Error {

  /**
   * Constructs a new `AnnotationFormatError` with the specified detail message.
   * @param message the detail message.
   */
  public AnnotationFormatError(String message);

  /**
   * Constructs a new `AnnotationFormatError` with the specified detail message and cause.
   * @param message the detail message
   * @param cause the cause (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public AnnotationFormatError(String message, Throwable cause);

  /**
   * Constructs a new `AnnotationFormatError` with the specified cause and a detail message of `(cause == null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
   * @param cause the cause (A `null` value is permitted, and indicates that the cause is nonexistent or unknown.)
   */
  public AnnotationFormatError(Throwable cause);
}
