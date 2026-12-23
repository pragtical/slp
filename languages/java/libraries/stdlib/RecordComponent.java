import java.lang.reflect.RecordComponent;

/**
 * A `RecordComponent` provides information about, and dynamic access to, a component of a record class.
 */
public class RecordComponent extends AnnotatedElement {

  /**
   * Returns the name of this record component.
   * @return the name of this record component
   */
  public String getName();

  /**
   * Returns a `Class` that identifies the declared type for this record component.
   * @return a `Class` identifying the declared type of the component represented by this record component
   */
  public Class<?> getType();

  /**
   * Returns a `String` that describes the generic type signature for this record component.
   * @return a `String` that describes the generic type signature for this record component
   */
  public String getGenericSignature();

  /**
   * Returns a `Type` object that represents the declared type for this record component.
   * @return a `Type` object that represents the declared type for this record component
   * @throws GenericSignatureFormatError if the generic record component signature does not conform to the format specified in The Java Virtual Machine Specification
   * @throws TypeNotPresentException if the generic type signature of the underlying record component refers to a non-existent type declaration
   * @throws MalformedParameterizedTypeException if the generic signature of the underlying record component refers to a parameterized type that cannot be instantiated for any reason
   */
  public Type getGenericType();

  /**
   * Returns an `AnnotatedType` object that represents the use of a type to specify the declared type of this record component.
   * @return an object representing the declared type of this record component
   */
  public AnnotatedType getAnnotatedType();

  /**
   * Returns a `Method` that represents the accessor for this record component.
   * @return a `Method` that represents the accessor for this record component
   */
  public Method getAccessor();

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

  /**
   * Returns a string describing this record component.
   * @return a string describing this record component
   */
  public String toString();

  /**
   * Returns the record class which declares this record component.
   * @return The record class declaring this record component.
   */
  public Class<?> getDeclaringRecord();
}
