import java.lang.annotation.AnnotationTypeMismatchException;

/**
 * Thrown to indicate that a program has attempted to access an element of an annotation whose type has changed after the annotation was compiled (or serialized).
 */
public class AnnotationTypeMismatchException extends RuntimeException {

  /**
   * Constructs an AnnotationTypeMismatchException for the specified annotation type element and found data type.
   * @param element the `Method` object for the annotation element, may be `null`
   * @param foundType the (erroneous) type of data found in the annotation. This string may, but is not required to, contain the value as well. The exact format of the string is unspecified, may be `null`.
   */
  public AnnotationTypeMismatchException(Method element, String foundType);

  /**
   * Returns the `Method` object for the incorrectly typed element.
   * @return the `Method` object for the incorrectly typed element, or `null` if unavailable
   */
  public Method element();

  /**
   * Returns the type of data found in the incorrectly typed element.
   * @return the type of data found in the incorrectly typed element
   */
  public String foundType();
}
