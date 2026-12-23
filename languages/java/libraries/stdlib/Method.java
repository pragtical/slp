import java.lang.reflect.Method;

/**
 * A `Method` provides information about, and access to, a single method on a class or interface.
 */
public class Method extends Executable {

  /**
   * Set the `accessible` flag for this reflected object to the indicated boolean value.
   * @param flag the new value for the `accessible` flag
   * @throws InaccessibleObjectException if access cannot be enabled
   */
  public void setAccessible(boolean flag);

  /**
   * Returns the `Class` object representing the class or interface that declares the method represented by this object.
   */
  public Class<?> getDeclaringClass();

  /**
   * Returns the name of the method represented by this `Method` object, as a `String`.
   */
  public String getName();

  /**
   * {@return the Java language `modifiers` for the executable represented by this object}
   */
  public int getModifiers();

  /**
   * Returns an array of `TypeVariable` objects that represent the type variables declared by the generic declaration represented by this `GenericDeclaration` object, in declaration order.
   * @return an array of `TypeVariable` objects that represent the type variables declared by this generic declaration
   * @throws GenericSignatureFormatError if the generic signature of this generic declaration does not conform to the format specified in The Java Virtual Machine Specification
   */
  public TypeVariable<Method>[] getTypeParameters();

  /**
   * Returns a `Class` object that represents the formal return type of the method represented by this `Method` object.
   * @return the return type for the method this object represents
   */
  public Class<?> getReturnType();

  /**
   * Returns a `Type` object that represents the formal return type of the method represented by this `Method` object.
   * @return a `Type` object that represents the formal return type of the underlying method
   * @throws GenericSignatureFormatError if the generic method signature does not conform to the format specified in The Java Virtual Machine Specification
   * @throws TypeNotPresentException if the underlying method's return type refers to a non-existent class or interface declaration
   * @throws MalformedParameterizedTypeException if the underlying method's return type refers to a parameterized type that cannot be instantiated for any reason
   */
  public Type getGenericReturnType();

  /**
   * Returns an array of `Class` objects that represent the formal parameter types, in declaration order, of the executable represented by this object.
   * @return the parameter types for the executable this object represents
   */
  public Class<?>[] getParameterTypes();

  /**
   * Returns the number of formal parameters (whether explicitly declared or implicitly declared or neither) for the executable represented by this object.
   * @return The number of formal parameters for the executable this object represents
   */
  public int getParameterCount();

  /**
   * Returns an array of `Type` objects that represent the formal parameter types, in declaration order, of the executable represented by this object.
   * @return an array of `Type`s that represent the formal parameter types of the underlying executable, in declaration order
   * @throws GenericSignatureFormatError if the generic method signature does not conform to the format specified in The Java Virtual Machine Specification
   * @throws TypeNotPresentException if any of the parameter types of the underlying executable refers to a non-existent type declaration
   * @throws MalformedParameterizedTypeException if any of the underlying executable's parameter types refer to a parameterized type that cannot be instantiated for any reason
   */
  public Type[] getGenericParameterTypes();

  /**
   * Returns an array of `Class` objects that represent the types of exceptions declared to be thrown by the underlying executable represented by this object.
   * @return the exception types declared as being thrown by the executable this object represents
   */
  public Class<?>[] getExceptionTypes();

  /**
   * Returns an array of `Type` objects that represent the exceptions declared to be thrown by this executable object.
   * @return an array of Types that represent the exception types thrown by the underlying executable
   * @throws GenericSignatureFormatError if the generic method signature does not conform to the format specified in The Java Virtual Machine Specification
   * @throws TypeNotPresentException if the underlying executable's `throws` clause refers to a non-existent type declaration
   * @throws MalformedParameterizedTypeException if the underlying executable's `throws` clause refers to a parameterized type that cannot be instantiated for any reason
   */
  public Type[] getGenericExceptionTypes();

  /**
   * Compares this `Method` against the specified object.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hashcode for this `Method`.
   */
  public int hashCode();

  /**
   * Returns a string describing this `Method`.
   * @return a string describing this `Method`
   */
  public String toString();

  /**
   * Returns a string describing this `Method`, including type parameters.
   * @return a string describing this `Method`, include type parameters
   */
  public String toGenericString();

  /**
   * Invokes the underlying method represented by this `Method` object, on the specified object with the specified parameters.
   * @param obj the object the underlying method is invoked from
   * @param args the arguments used for the method call
   * @return the result of dispatching the method represented by this object on `obj` with parameters `args`
   * @throws IllegalAccessException if this `Method` object is enforcing Java language access control and the underlying method is inaccessible.
   * @throws InvocationTargetException if the underlying method throws an exception.
   * @throws NullPointerException if the specified object is null and the method is an instance method.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public Object invoke(Object obj, Object... args);

  /**
   * {@return `true` if this method is a bridge method; returns `false` otherwise}
   */
  public boolean isBridge();

  /**
   * {@return `true` if this executable was declared to take a variable number of arguments; returns `false` otherwise}
   */
  public boolean isVarArgs();

  /**
   * Returns `true` if this executable is a synthetic construct; returns `false` otherwise.
   * @return true if and only if this executable is a synthetic construct as defined by The Java Language Specification.
   */
  public boolean isSynthetic();

  /**
   * Returns `true` if this method is a default method; returns `false` otherwise.
   * @return true if and only if this method is a default method as defined by the Java Language Specification.
   */
  public boolean isDefault();

  /**
   * Returns the default value for the annotation member represented by this `Method` instance.
   * @return the default value for the annotation member represented by this `Method` instance.
   * @throws TypeNotPresentException if the annotation is of type `Class` and no definition can be found for the default class value.
   */
  public Object getDefaultValue();

  /**
   * Returns this element's annotation for the specified type if such an annotation is present, else null.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return this element's annotation for the specified annotation type if present on this element, else null
   * @throws NullPointerException if the given annotation class is null
   */
  public T getAnnotation(Class<T> annotationClass);

  /**
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();

  /**
   * Returns an array of arrays of `Annotation`s that represent the annotations on the formal parameters, in declaration order, of the `Executable` represented by this object.
   * @return an array of arrays that represent the annotations on the formal and implicit parameters, in declaration order, of the executable represented by this object
   */
  public Annotation[][] getParameterAnnotations();

  /**
   * Returns an `AnnotatedType` object that represents the use of a type to specify the return type of the method/constructor represented by this Executable.
   * @return an object representing the return type of the method or constructor represented by this `Executable`
   */
  public AnnotatedType getAnnotatedReturnType();
}
