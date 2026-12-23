import java.lang.reflect.AccessibleObject;

/**
 * The `AccessibleObject` class is the base class for `Field`, `Method`, and `Constructor` objects (known as reflected objects).
 */
public class AccessibleObject extends AnnotatedElement {

  /**
   * Convenience method to set the `accessible` flag for an array of reflected objects.
   * @param array the array of AccessibleObjects
   * @param flag the new value for the `accessible` flag in each object
   * @throws InaccessibleObjectException if access cannot be enabled for all objects in the array
   * @throws SecurityException if an element in the array is a constructor for `java.lang.Class`
   * @throws NullPointerException if `array` or any of its elements is `null`
   */
  public static void setAccessible(AccessibleObject[] array, boolean flag);

  /**
   * Set the `accessible` flag for this reflected object to the indicated boolean value.
   * @param flag the new value for the `accessible` flag
   * @throws InaccessibleObjectException if access cannot be enabled
   */
  public void setAccessible(boolean flag);

  /**
   * Set the `accessible` flag for this reflected object to `true` if possible.
   * @return `true` if the `accessible` flag is set to `true`; `false` if access cannot be enabled.
   */
  public boolean trySetAccessible();

  /**
   * Get the value of the `accessible` flag for this reflected object.
   * @return the value of the object's `accessible` flag
   */
  public boolean isAccessible();

  /**
   * Test if the caller can access this reflected object.
   * @param obj an instance object of the declaring class of this reflected object if it is an instance method or field
   * @return `true` if the caller can access this reflected object.
   */
  public boolean canAccess(Object obj);

  /**
   * Returns this element's annotation for the specified type if such an annotation is present, else null.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return this element's annotation for the specified annotation type if present on this element, else null
   * @throws NullPointerException if the given annotation class is null
   */
  public T getAnnotation(Class<T> annotationClass);

  /**
   * Returns true if an annotation for the specified type is present on this element, else false.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return true if an annotation for the specified annotation type is present on this element, else false
   * @throws NullPointerException if the given annotation class is null
   */
  public boolean isAnnotationPresent(Class<? extends Annotation> annotationClass);

  /**
   * Returns annotations that are associated with this element.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return all this element's annotations for the specified annotation type if associated with this element, else an array of length zero
   * @throws NullPointerException if the given annotation class is null
   */
  public T[] getAnnotationsByType(Class<T> annotationClass);

  /**
   * Returns annotations that are present on this element.
   * @return annotations present on this element
   */
  public Annotation[] getAnnotations();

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
