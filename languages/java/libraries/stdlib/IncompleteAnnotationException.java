import java.lang.annotation.IncompleteAnnotationException;

/**
 * Thrown to indicate that a program has attempted to access an element of an annotation interface that was added to the annotation interface definition after the annotation was compiled (or serialized).
 */
public class IncompleteAnnotationException extends RuntimeException {

  /**
   * Constructs an IncompleteAnnotationException to indicate that the named element was missing from the specified annotation interface.
   * @param annotationType the Class object for the annotation interface
   * @param elementName the name of the missing element
   * @throws NullPointerException if either parameter is `null`
   */
  public IncompleteAnnotationException(Class<? extends Annotation> annotationType, String elementName);

  /**
   * Returns the Class object for the annotation interface with the missing element.
   * @return the Class object for the annotation interface with the missing element
   */
  public Class<? extends Annotation> annotationType();

  /**
   * Returns the name of the missing element.
   * @return the name of the missing element
   */
  public String elementName();
}
