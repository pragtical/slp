import java.lang.reflect.Executable;

/**
 * A shared superclass for the common functionality of `Method` and `Constructor`.
 */
public class Executable extends AccessibleObject, Member, GenericDeclaration {

  /**
   * Returns the `Class` object representing the class or interface that declares the executable represented by this object.
   */
  public Class<?> getDeclaringClass();

  /**
   * Returns the name of the executable represented by this object.
   */
  public String getName();

  /**
   * {@return the Java language `modifiers` for the executable represented by this object}
   */
  public int getModifiers();

  /**
   * {@return an unmodifiable set of the `access flags` for the executable represented by this object, possibly empty}
   */
  public Set<AccessFlag> accessFlags();

  /**
   * Returns an array of `TypeVariable` objects that represent the type variables declared by the generic declaration represented by this `GenericDeclaration` object, in declaration order.
   * @return an array of `TypeVariable` objects that represent the type variables declared by this generic declaration
   * @throws GenericSignatureFormatError if the generic signature of this generic declaration does not conform to the format specified in The Java Virtual Machine Specification
   */
  public TypeVariable<?>[] getTypeParameters();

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
   * {@return an array of `Parameter` objects representing all the parameters to the underlying executable represented by this object}
   * @throws MalformedParametersException if the class file contains a MethodParameters attribute that is improperly formatted.
   */
  public Parameter[] getParameters();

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
   * {@return a string describing this `Executable`, including any type parameters}
   */
  public String toGenericString();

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
   * Returns an array of arrays of `Annotation`s that represent the annotations on the formal parameters, in declaration order, of the `Executable` represented by this object.
   * @return an array of arrays that represent the annotations on the formal and implicit parameters, in declaration order, of the executable represented by this object
   */
  public Annotation[][] getParameterAnnotations();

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
   * Returns an `AnnotatedType` object that represents the use of a type to specify the return type of the method/constructor represented by this Executable.
   * @return an object representing the return type of the method or constructor represented by this `Executable`
   */
  public AnnotatedType getAnnotatedReturnType();

  /**
   * Returns an `AnnotatedType` object that represents the use of a type to specify the receiver type of the method/constructor represented by this `Executable` object.
   * @return an object representing the receiver type of the method or constructor represented by this `Executable` or `null` if this `Executable` can not have a receiver parameter
   */
  public AnnotatedType getAnnotatedReceiverType();

  /**
   * Returns an array of `AnnotatedType` objects that represent the use of types to specify formal parameter types of the method/constructor represented by this Executable.
   * @return an array of objects representing the types of the formal parameters of the method or constructor represented by this `Executable`
   */
  public AnnotatedType[] getAnnotatedParameterTypes();

  /**
   * Returns an array of `AnnotatedType` objects that represent the use of types to specify the declared exceptions of the method/constructor represented by this Executable.
   * @return an array of objects representing the declared exceptions of the method or constructor represented by this `Executable`
   */
  public AnnotatedType[] getAnnotatedExceptionTypes();
}
