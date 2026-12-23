import java.lang.reflect.Field;

/**
 * A `Field` provides information about, and dynamic access to, a single field of a class or an interface.
 */
public class Field extends AccessibleObject, Member {

  /**
   * Set the `accessible` flag for this reflected object to the indicated boolean value.
   * @param flag the new value for the `accessible` flag
   * @throws InaccessibleObjectException if access cannot be enabled
   */
  public void setAccessible(boolean flag);

  /**
   * Returns the `Class` object representing the class or interface that declares the field represented by this `Field` object.
   */
  public Class<?> getDeclaringClass();

  /**
   * Returns the name of the field represented by this `Field` object.
   */
  public String getName();

  /**
   * Returns the Java language modifiers for the field represented by this `Field` object, as an integer.
   */
  public int getModifiers();

  /**
   * Returns an unmodifiable set of the `access flags` for this field, possibly empty.
   */
  public Set<AccessFlag> accessFlags();

  /**
   * Returns `true` if this field represents an element of an enumerated class; returns `false` otherwise.
   * @return `true` if and only if this field represents an element of an enumerated class.
   */
  public boolean isEnumConstant();

  /**
   * Returns `true` if this field is a synthetic field; returns `false` otherwise.
   * @return true if and only if this field is a synthetic field as defined by the Java Language Specification.
   */
  public boolean isSynthetic();

  /**
   * Returns a `Class` object that identifies the declared type for the field represented by this `Field` object.
   * @return a `Class` object identifying the declared type of the field represented by this object
   */
  public Class<?> getType();

  /**
   * Returns a `Type` object that represents the declared type for the field represented by this `Field` object.
   * @return a `Type` object that represents the declared type for the field represented by this `Field` object
   * @throws GenericSignatureFormatError if the generic field signature does not conform to the format specified in The Java Virtual Machine Specification
   * @throws TypeNotPresentException if the generic type signature of the underlying field refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if the generic signature of the underlying field refers to a parameterized type that cannot be instantiated for any reason
   */
  public Type getGenericType();

  /**
   * Compares this `Field` against the specified object.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hashcode for this `Field`.
   */
  public int hashCode();

  /**
   * Returns a string describing this `Field`.
   * @return a string describing this `Field`
   */
  public String toString();

  /**
   * Returns a string describing this `Field`, including its generic type.
   * @return a string describing this `Field`, including its generic type
   */
  public String toGenericString();

  /**
   * Returns the value of the field represented by this `Field`, on the specified object.
   * @param obj object from which the represented field's value is to be extracted
   * @return the value of the represented field in object `obj`; primitive values are wrapped in an appropriate object before being returned
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof).
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public Object get(Object obj);

  /**
   * Gets the value of a static or instance `boolean` field.
   * @param obj the object to extract the `boolean` value from
   * @return the value of the `boolean` field
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public boolean getBoolean(Object obj);

  /**
   * Gets the value of a static or instance `byte` field.
   * @param obj the object to extract the `byte` value from
   * @return the value of the `byte` field
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if the field value cannot be converted to the type `byte` by a widening conversion.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public byte getByte(Object obj);

  /**
   * Gets the value of a static or instance field of type `char` or of another primitive type convertible to type `char` via a widening conversion.
   * @param obj the object to extract the `char` value from
   * @return the value of the field converted to type `char`
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if the field value cannot be converted to the type `char` by a widening conversion.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public char getChar(Object obj);

  /**
   * Gets the value of a static or instance field of type `short` or of another primitive type convertible to type `short` via a widening conversion.
   * @param obj the object to extract the `short` value from
   * @return the value of the field converted to type `short`
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public short getShort(Object obj);

  /**
   * Gets the value of a static or instance field of type `int` or of another primitive type convertible to type `int` via a widening conversion.
   * @param obj the object to extract the `int` value from
   * @return the value of the field converted to type `int`
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if the field value cannot be converted to the type `int` by a widening conversion.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public int getInt(Object obj);

  /**
   * Gets the value of a static or instance field of type `long` or of another primitive type convertible to type `long` via a widening conversion.
   * @param obj the object to extract the `long` value from
   * @return the value of the field converted to type `long`
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if the field value cannot be converted to the type `long` by a widening conversion.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public long getLong(Object obj);

  /**
   * Gets the value of a static or instance field of type `float` or of another primitive type convertible to type `float` via a widening conversion.
   * @param obj the object to extract the `float` value from
   * @return the value of the field converted to type `float`
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public float getFloat(Object obj);

  /**
   * Gets the value of a static or instance field of type `double` or of another primitive type convertible to type `double` via a widening conversion.
   * @param obj the object to extract the `double` value from
   * @return the value of the field converted to type `double`
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public double getDouble(Object obj);

  /**
   * Sets the field represented by this `Field` object on the specified object argument to the specified new value.
   * @param obj the object whose field should be modified
   * @param value the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void set(Object obj, Object value);

  /**
   * Sets the value of a field as a `boolean` on the specified object.
   * @param obj the object whose field should be modified
   * @param z the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setBoolean(Object obj, boolean z);

  /**
   * Sets the value of a field as a `byte` on the specified object.
   * @param obj the object whose field should be modified
   * @param b the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setByte(Object obj, byte b);

  /**
   * Sets the value of a field as a `char` on the specified object.
   * @param obj the object whose field should be modified
   * @param c the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setChar(Object obj, char c);

  /**
   * Sets the value of a field as a `short` on the specified object.
   * @param obj the object whose field should be modified
   * @param s the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setShort(Object obj, short s);

  /**
   * Sets the value of a field as an `int` on the specified object.
   * @param obj the object whose field should be modified
   * @param i the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setInt(Object obj, int i);

  /**
   * Sets the value of a field as a `long` on the specified object.
   * @param obj the object whose field should be modified
   * @param l the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setLong(Object obj, long l);

  /**
   * Sets the value of a field as a `float` on the specified object.
   * @param obj the object whose field should be modified
   * @param f the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setFloat(Object obj, float f);

  /**
   * Sets the value of a field as a `double` on the specified object.
   * @param obj the object whose field should be modified
   * @param d the new value for the field of `obj` being modified
   * @throws IllegalAccessException if this `Field` object is enforcing Java language access control and the underlying field is either inaccessible or final; or if this `Field` object has no write access.
   * @throws IllegalArgumentException if the specified object is not an instance of the class or interface declaring the underlying field (or a subclass or implementor thereof), or if an unwrapping conversion fails.
   * @throws NullPointerException if the specified object is null and the field is an instance field.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public void setDouble(Object obj, double d);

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
   * Returns an AnnotatedType object that represents the use of a type to specify the declared type of the field represented by this Field.
   * @return an object representing the declared type of the field represented by this Field
   */
  public AnnotatedType getAnnotatedType();
}
