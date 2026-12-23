import java.lang.reflect.AnnotatedElement;

/**
 * Represents an annotated construct of the program currently running in this VM.
 */
public interface AnnotatedElement {

  /**
   * Returns true if an annotation for the specified type is present on this element, else false.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return true if an annotation for the specified annotation type is present on this element, else false
   * @throws NullPointerException if the given annotation class is null
   */
  public boolean isAnnotationPresent(Class<? extends Annotation> annotationClass);

  /**
   * Returns this element's annotation for the specified type if such an annotation is present, else null.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return this element's annotation for the specified annotation type if present on this element, else null
   * @throws NullPointerException if the given annotation class is null
   */
  public T getAnnotation(Class<T> annotationClass);

  /**
   * Returns annotations that are present on this element.
   * @return annotations present on this element
   */
  public Annotation[] getAnnotations();

  /**
   * Returns annotations that are associated with this element.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return all this element's annotations for the specified annotation type if associated with this element, else an array of length zero
   * @throws NullPointerException if the given annotation class is null
   */
  public T[] getAnnotationsByType(Class<T> annotationClass);

  /**
   * Returns this element's annotation for the specified type if such an annotation is directly present, else null.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return this element's annotation for the specified annotation type if directly present on this element, else null
   * @throws NullPointerException if the given annotation class is null
   */
  public T getDeclaredAnnotation(Class<T> annotationClass);

  /**
   * Returns this element's annotation(s) for the specified type if such annotations are either directly present or indirectly present.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return all this element's annotations for the specified annotation type if directly or indirectly present on this element, else an array of length zero
   * @throws NullPointerException if the given annotation class is null
   */
  public T[] getDeclaredAnnotationsByType(Class<T> annotationClass);

  /**
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();
}
