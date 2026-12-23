import java.lang.reflect.Parameter;

/**
 * Information about method parameters.
 */
public class Parameter extends AnnotatedElement {

  /**
   * Compares based on the executable and the index.
   * @param obj The object to compare.
   * @return Whether or not this is equal to the argument.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code based on the executable's hash code and the index.
   * @return A hash code based on the executable's hash code.
   */
  public int hashCode();

  /**
   * Returns true if the parameter has a name according to the class file; returns false otherwise.
   * @return true if and only if the parameter has a name according to the class file.
   */
  public boolean isNamePresent();

  /**
   * Returns a string describing this parameter.
   * @return A string representation of the parameter and associated information.
   */
  public String toString();

  /**
   * Returns the `Executable` declaring this parameter.
   */
  public Executable getDeclaringExecutable();

  /**
   * {@return the Java language `modifiers` for the parameter represented by this object}
   */
  public int getModifiers();

  /**
   * {@return an unmodifiable set of the `access flags` for the parameter represented by this object, possibly empty}
   */
  public Set<AccessFlag> accessFlags();

  /**
   * Returns the name of the parameter.
   * @return The name of the parameter, either provided by the class file or synthesized if the class file does not provide a name.
   */
  public String getName();

  /**
   * Returns a `Type` object that identifies the parameterized type for the parameter represented by this `Parameter` object.
   * @return a `Type` object identifying the parameterized type of the parameter represented by this object
   */
  public Type getParameterizedType();

  /**
   * Returns a `Class` object that identifies the declared type for the parameter represented by this `Parameter` object.
   * @return a `Class` object identifying the declared type of the parameter represented by this object
   */
  public Class<?> getType();

  /**
   * Returns an AnnotatedType object that represents the use of a type to specify the type of the formal parameter represented by this Parameter.
   * @return an `AnnotatedType` object representing the use of a type to specify the type of the formal parameter represented by this Parameter
   */
  public AnnotatedType getAnnotatedType();

  /**
   * Returns `true` if this parameter is implicitly declared in source code; returns `false` otherwise.
   * @return true if and only if this parameter is implicitly declared as defined by The Java Language Specification.
   */
  public boolean isImplicit();

  /**
   * Returns `true` if this parameter is neither implicitly nor explicitly declared in source code; returns `false` otherwise.
   * @return true if and only if this parameter is a synthetic construct as defined by The Java Language Specification.
   */
  public boolean isSynthetic();

  /**
   * Returns `true` if this parameter represents a variable argument list; returns `false` otherwise.
   * @return `true` if an only if this parameter represents a variable argument list.
   */
  public boolean isVarArgs();

  /**
   * Returns this element's annotation for the specified type if such an annotation is present, else null.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return this element's annotation for the specified annotation type if present on this element, else null
   * @throws NullPointerException if the given annotation class is null
   */
  public T getAnnotation(Class<T> annotationClass);

  /**
   * Returns annotations that are associated with this element.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return all this element's annotations for the specified annotation type if associated with this element, else an array of length zero
   * @throws NullPointerException if the given annotation class is null
   */
  public T[] getAnnotationsByType(Class<T> annotationClass);

  /**
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();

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
   * Returns annotations that are present on this element.
   * @return annotations present on this element
   */
  public Annotation[] getAnnotations();
}
