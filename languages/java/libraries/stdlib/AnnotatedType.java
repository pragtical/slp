import java.lang.reflect.AnnotatedType;

/**
 * `AnnotatedType` represents the potentially annotated use of a type in the program currently running in this VM.
 */
public interface AnnotatedType extends AnnotatedElement {

  /**
   * Returns the potentially annotated type that this type is a member of, if this type represents a nested type.
   * @return an `AnnotatedType` object representing the potentially annotated type that this type is a member of, or `null`
   * @throws TypeNotPresentException if the owner type refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if the owner type refers to a parameterized type that cannot be instantiated for any reason
   */
  public AnnotatedType getAnnotatedOwnerType();

  /**
   * Returns the underlying type that this annotated type represents.
   * @return the type this annotated type represents
   */
  public Type getType();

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
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();
}
