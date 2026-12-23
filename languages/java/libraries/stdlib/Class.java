/**
 * Instances of the class `Class` represent classes and interfaces in a running Java application.
 */
public class Class extends Serializable, GenericDeclaration, Type, AnnotatedElement, TypeDescriptor, OfField, Constable {

  /**
   * Converts the object to a string.
   * @return a string representation of this `Class` object.
   */
  public String toString();

  /**
   * Returns a string describing this `Class`, including information about modifiers, `sealed`/`non-sealed` status, and type parameters.
   * @return a string describing this `Class`, including information about modifiers and type parameters
   */
  public String toGenericString();

  /**
   * Returns the `Class` object associated with the class or interface with the given string name.
   * @param className the `binary name` of the class or the string representing an array type
   * @return the `Class` object for the class with the specified name.
   * @throws LinkageError if the linkage fails
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails
   * @throws ClassNotFoundException if the class cannot be located
   */
  public static Class<?> forName(String className);

  /**
   * Returns the `Class` object associated with the class or interface with the given string name, using the given class loader.
   * @param name the `binary name` of the class or the string representing an array class
   * @param initialize if `true` the class will be initialized (which implies linking). See Section 12.4 of The Java Language Specification.
   * @param loader class loader from which the class must be loaded, may be `null`
   * @return class object representing the desired class
   * @throws LinkageError if the linkage fails
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails
   * @throws ClassNotFoundException if the class cannot be located by the specified class loader
   */
  public static Class<?> forName(String name, boolean initialize, ClassLoader loader);

  /**
   * Returns the `Class` with the given `binary name` in the given module.
   * @param module A module
   * @param name The `binary name` of the class
   * @return `Class` object of the given name defined in the given module; `null` if not found.
   * @throws LinkageError if the linkage fails
   */
  public static Class<?> forName(Module module, String name);

  /**
   * {@return the `Class` object associated with the `primitive type` of the given name}
   * @param primitiveName the name of the primitive type to find
   */
  public static Class<?> forPrimitiveName(String primitiveName);

  /**
   * Creates a new instance of the class represented by this `Class` object.
   * @return a newly allocated instance of the class represented by this object.
   * @throws IllegalAccessException if the class or its nullary constructor is not accessible.
   * @throws InstantiationException if this `Class` represents an abstract class, an interface, an array class, a primitive type, or void; or if the class has no nullary constructor; or if the instantiation fails for some other reason.
   * @throws ExceptionInInitializerError if the initialization provoked by this method fails.
   */
  public T newInstance();

  /**
   * Determines if the specified `Object` is assignment-compatible with the object represented by this `Class`.
   * @param obj the object to check, may be `null`
   * @return true if `obj` is an instance of this class
   */
  public boolean isInstance(Object obj);

  /**
   * Determines if the class or interface represented by this `Class` object is either the same as, or is a superclass or superinterface of, the class or interface represented by the specified `Class` parameter.
   * @param cls the `Class` object to be checked
   * @return the `boolean` value indicating whether objects of the type `cls` can be assigned to objects of this class
   */
  public boolean isAssignableFrom(Class<?> cls);

  /**
   * Determines if this `Class` object represents an interface type.
   * @return `true` if this `Class` object represents an interface; `false` otherwise.
   */
  public boolean isInterface();

  /**
   * Determines if this `Class` object represents an array class.
   * @return `true` if this `Class` object represents an array class; `false` otherwise.
   */
  public boolean isArray();

  /**
   * Determines if this `Class` object represents a primitive type or void.
   * @return true if and only if this class represents a primitive type
   */
  public boolean isPrimitive();

  /**
   * Returns true if this `Class` object represents an annotation interface.
   * @return `true` if this `Class` object represents an annotation interface; `false` otherwise
   */
  public boolean isAnnotation();

  /**
   * {@return `true` if and only if this class has the synthetic modifier bit set}
   */
  public boolean isSynthetic();

  /**
   * Returns the name of the entity (class, interface, array class, primitive type, or void) represented by this `Class` object.
   * @return the name of the class, interface, or other entity represented by this `Class` object.
   */
  public String getName();

  /**
   * Returns the class loader for the class.
   * @return the class loader that loaded the class or interface represented by this `Class` object.
   */
  public ClassLoader getClassLoader();

  /**
   * Returns the module that this class or interface is a member of.
   * @return the module that this class or interface is a member of
   */
  public Module getModule();

  /**
   * Returns an array of `TypeVariable` objects that represent the type variables declared by the generic declaration represented by this `GenericDeclaration` object, in declaration order.
   * @return an array of `TypeVariable` objects that represent the type variables declared by this generic declaration
   * @throws java.lang.reflect.GenericSignatureFormatError if the generic signature of this generic declaration does not conform to the format specified in section 4.7.9 of The Java Virtual Machine Specification
   */
  public TypeVariable<Class<T>>[] getTypeParameters();

  /**
   * Returns the `Class` representing the direct superclass of the entity (class, interface, primitive type or void) represented by this `Class`.
   * @return the direct superclass of the class represented by this `Class` object
   */
  public Class<? super T> getSuperclass();

  /**
   * Returns the `Type` representing the direct superclass of the entity (class, interface, primitive type or void) represented by this `Class` object.
   * @throws java.lang.reflect.GenericSignatureFormatError if the generic class signature does not conform to the format specified in section 4.7.9 of The Java Virtual Machine Specification
   * @throws TypeNotPresentException if the generic superclass refers to a non-existent type declaration
   * @throws java.lang.reflect.MalformedParameterizedTypeException if the generic superclass refers to a parameterized type that cannot be instantiated for any reason
   * @return the direct superclass of the class represented by this `Class` object
   */
  public Type getGenericSuperclass();

  /**
   * Gets the package of this class.
   * @return the package of this class.
   */
  public Package getPackage();

  /**
   * Returns the fully qualified package name.
   * @return the fully qualified package name
   */
  public String getPackageName();

  /**
   * Returns the interfaces directly implemented by the class or interface represented by this `Class` object.
   * @return an array of interfaces directly implemented by this class
   */
  public Class<?>[] getInterfaces();

  /**
   * Returns the `Type`s representing the interfaces directly implemented by the class or interface represented by this `Class` object.
   * @throws java.lang.reflect.GenericSignatureFormatError if the generic class signature does not conform to the format specified in section 4.7.9 of The Java Virtual Machine Specification
   * @throws TypeNotPresentException if any of the generic superinterfaces refers to a non-existent type declaration
   * @throws java.lang.reflect.MalformedParameterizedTypeException if any of the generic superinterfaces refer to a parameterized type that cannot be instantiated for any reason
   * @return an array of interfaces directly implemented by this class
   */
  public Type[] getGenericInterfaces();

  /**
   * Returns the `Class` representing the component type of an array.
   * @return the `Class` representing the component type of this class if this class is an array
   */
  public Class<?> getComponentType();

  /**
   * Returns the Java language modifiers for this class or interface, encoded in an integer.
   * @return the `int` representing the modifiers for this class
   */
  public int getModifiers();

  /**
   * {@return an unmodifiable set of the `access flags` for this class, possibly empty}
   */
  public Set<AccessFlag> accessFlags();

  /**
   * Gets the signers of this class.
   * @return the signers of this class, or null if there are no signers. In particular, this method returns null if this `Class` object represents a primitive type or void.
   */
  public Object[] getSigners();

  /**
   * If this `Class` object represents a local or anonymous class within a method, returns a `Method` object representing the immediately enclosing method of the underlying class.
   * @return the immediately enclosing method of the underlying class, if that class is a local or anonymous class; otherwise `null`.
   */
  public Method getEnclosingMethod();

  /**
   * If this `Class` object represents a local or anonymous class within a constructor, returns a `Constructor` object representing the immediately enclosing constructor of the underlying class.
   * @return the immediately enclosing constructor of the underlying class, if that class is a local or anonymous class; otherwise `null`.
   */
  public Constructor<?> getEnclosingConstructor();

  /**
   * If the class or interface represented by this `Class` object is a member of another class, returns the `Class` object representing the class in which it was declared.
   * @return the declaring class for this class
   */
  public Class<?> getDeclaringClass();

  /**
   * Returns the immediately enclosing class of the underlying class.
   * @return the immediately enclosing class of the underlying class
   */
  public Class<?> getEnclosingClass();

  /**
   * Returns the simple name of the underlying class as given in the source code.
   * @return the simple name of the underlying class
   */
  public String getSimpleName();

  /**
   * Return an informative string for the name of this class or interface.
   * @return an informative string for the name of this class or interface
   */
  public String getTypeName();

  /**
   * Returns the canonical name of the underlying class as defined by The Java Language Specification.
   * @return the canonical name of the underlying class if it exists, and `null` otherwise.
   */
  public String getCanonicalName();

  /**
   * Returns `true` if and only if the underlying class is an anonymous class.
   * @return `true` if and only if this class is an anonymous class.
   */
  public boolean isAnonymousClass();

  /**
   * Returns `true` if and only if the underlying class is a local class.
   * @return `true` if and only if this class is a local class.
   */
  public boolean isLocalClass();

  /**
   * Returns `true` if and only if the underlying class is a member class.
   * @return `true` if and only if this class is a member class.
   */
  public boolean isMemberClass();

  /**
   * Returns an array containing `Class` objects representing all the public classes and interfaces that are members of the class represented by this `Class` object.
   * @return the array of `Class` objects representing the public members of this class
   */
  public Class<?>[] getClasses();

  /**
   * Returns an array containing `Field` objects reflecting all the accessible public fields of the class or interface represented by this `Class` object.
   * @return the array of `Field` objects representing the public fields
   */
  public Field[] getFields();

  /**
   * Returns an array containing `Method` objects reflecting all the public methods of the class or interface represented by this `Class` object, including those declared by the class or interface and those inherited from superclasses and superinterfaces.
   * @return the array of `Method` objects representing the public methods of this class
   */
  public Method[] getMethods();

  /**
   * Returns an array containing `Constructor` objects reflecting all the public constructors of the class represented by this `Class` object.
   * @return the array of `Constructor` objects representing the public constructors of this class
   */
  public Constructor<?>[] getConstructors();

  /**
   * Returns a `Field` object that reflects the specified public member field of the class or interface represented by this `Class` object.
   * @param name the field name
   * @return the `Field` object of this class specified by `name`
   * @throws NoSuchFieldException if a field with the specified name is not found.
   */
  public Field getField(String name);

  /**
   * Returns a `Method` object that reflects the specified public member method of the class or interface represented by this `Class` object.
   * @param name the name of the method
   * @param parameterTypes the list of parameters, may be `null`
   * @return the `Method` object that matches the specified `name` and `parameterTypes`
   * @throws NoSuchMethodException if a matching method is not found, if `parameterTypes` contains `null`, or if the name is {@value ConstantDescs#INIT_NAME} or {@value ConstantDescs#CLASS_INIT_NAME}
   */
  public Method getMethod(String name, Class<?>... parameterTypes);

  /**
   * Returns a `Constructor` object that reflects the specified public constructor of the class represented by this `Class` object.
   * @param parameterTypes the parameter array, may be `null`
   * @return the `Constructor` object of the public constructor that matches the specified `parameterTypes`
   * @throws NoSuchMethodException if a matching constructor is not found, if this `Class` object represents an interface, a primitive type, an array class, or void, or if `parameterTypes` contains `null`
   */
  public Constructor<T> getConstructor(Class<?>... parameterTypes);

  /**
   * Returns an array of `Class` objects reflecting all the classes and interfaces declared as members of the class represented by this `Class` object.
   * @return the array of `Class` objects representing all the declared members of this class
   */
  public Class<?>[] getDeclaredClasses();

  /**
   * Returns an array of `Field` objects reflecting all the fields declared by the class or interface represented by this `Class` object.
   * @return the array of `Field` objects representing all the declared fields of this class
   */
  public Field[] getDeclaredFields();

  /**
   * Returns an array of `RecordComponent` objects representing all the record components of this record class, or `null` if this class is not a record class.
   * @return An array of `RecordComponent` objects representing all the record components of this record class, or `null` if this class is not a record class
   */
  public RecordComponent[] getRecordComponents();

  /**
   * Returns an array containing `Method` objects reflecting all the declared methods of the class or interface represented by this `Class` object, including public, protected, default (package) access, and private methods, but excluding inherited methods.
   * @return the array of `Method` objects representing all the declared methods of this class
   */
  public Method[] getDeclaredMethods();

  /**
   * Returns an array of `Constructor` objects reflecting all the constructors implicitly or explicitly declared by the class represented by this `Class` object.
   * @return the array of `Constructor` objects representing all the declared constructors of this class
   */
  public Constructor<?>[] getDeclaredConstructors();

  /**
   * Returns a `Field` object that reflects the specified declared field of the class or interface represented by this `Class` object.
   * @param name the name of the field
   * @return the `Field` object for the specified field in this class
   * @throws NoSuchFieldException if a field with the specified name is not found.
   */
  public Field getDeclaredField(String name);

  /**
   * Returns a `Method` object that reflects the specified declared method of the class or interface represented by this `Class` object.
   * @param name the name of the method
   * @param parameterTypes the parameter array, may be `null`
   * @return the `Method` object for the method of this class matching the specified name and parameters
   * @throws NoSuchMethodException if a matching method is not found, if `parameterTypes` contains `null`, or if the name is {@value ConstantDescs#INIT_NAME} or {@value ConstantDescs#CLASS_INIT_NAME}
   */
  public Method getDeclaredMethod(String name, Class<?>... parameterTypes);

  /**
   * Returns a `Constructor` object that reflects the specified constructor of the class represented by this `Class` object.
   * @param parameterTypes the parameter array, may be `null`
   * @return The `Constructor` object for the constructor with the specified parameter list
   * @throws NoSuchMethodException if a matching constructor is not found, if this `Class` object represents an interface, a primitive type, an array class, or void, or if `parameterTypes` contains `null`
   */
  public Constructor<T> getDeclaredConstructor(Class<?>... parameterTypes);

  /**
   * Finds a resource with a given name.
   * @param name name of the desired resource
   * @return A `java.io.InputStream` object; `null` if no resource with this name is found, or the resource is in a package that is not `open` to at least the caller module.
   */
  public InputStream getResourceAsStream(String name);

  /**
   * Finds a resource with a given name.
   * @param name name of the desired resource
   * @return A `java.net.URL` object; `null` if no resource with this name is found, the resource cannot be located by a URL, or the resource is in a package that is not `open` to at least the caller module.
   */
  public URL getResource(String name);

  /**
   * Returns the `ProtectionDomain` of this class.
   * @return the ProtectionDomain of this class
   */
  public ProtectionDomain getProtectionDomain();

  /**
   * Returns the assertion status that would be assigned to this class if it were to be initialized at the time this method is invoked.
   * @return the desired assertion status of the specified class.
   */
  public boolean desiredAssertionStatus();

  /**
   * Returns true if and only if this class was declared as an enum in the source code.
   * @return true if and only if this class was declared as an enum in the source code
   */
  public boolean isEnum();

  /**
   * Returns `true` if and only if this class is a record class.
   * @return true if and only if this class is a record class, otherwise false
   */
  public boolean isRecord();

  /**
   * Returns the elements of this enum class or null if this Class object does not represent an enum class.
   * @return an array containing the values comprising the enum class represented by this `Class` object in the order they're declared, or null if this `Class` object does not represent an enum class
   */
  public T[] getEnumConstants();

  /**
   * Casts an object to the class or interface represented by this `Class` object.
   * @param obj the object to be cast, may be `null`
   * @return the object after casting, or null if obj is null
   * @throws ClassCastException if the object is not null and is not assignable to the type T.
   */
  public T cast(Object obj);

  /**
   * Casts this `Class` object to represent a subclass of the class represented by the specified class object.
   * @param clazz the class of the type to cast this `Class` object to
   * @return this `Class` object, cast to represent a subclass of the specified class object.
   * @throws ClassCastException if this `Class` object does not represent a subclass of the specified class (here "subclass" includes the class itself).
   */
  public Class<? extends U> asSubclass(Class<U> clazz);

  /**
   * Find a matching annotation or return `null`. Use the plural lookup for repeatable
   *
   * annotations.
   */
  public A getAnnotation(Class<A> annotationClass);

  /**
   * Returns true if an annotation for the specified type is present on this element, else false.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return true if an annotation for the specified annotation type is present on this element, else false
   * @throws NullPointerException if the given annotation class is null
   */
  public boolean isAnnotationPresent(Class<? extends Annotation> annotationClass);

  /**
   * Read annotations of the requested type, expanding repeatable annotation containers into
   *
   * individual results.
   */
  public A[] getAnnotationsByType(Class<A> annotationClass);

  /**
   * Returns annotations that are present on this element.
   * @return annotations present on this element
   */
  public Annotation[] getAnnotations();

  /**
   * Find a matching annotation or return `null`. Use the plural lookup for repeatable
   *
   * annotations.
   */
  public A getDeclaredAnnotation(Class<A> annotationClass);

  /**
   * Read annotations of the requested type, expanding repeatable annotation containers into
   *
   * individual results.
   */
  public A[] getDeclaredAnnotationsByType(Class<A> annotationClass);

  /**
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();

  /**
   * Returns an `AnnotatedType` object that represents the use of a type to specify the superclass of the entity represented by this `Class` object.
   * @return an object representing the superclass
   */
  public AnnotatedType getAnnotatedSuperclass();

  /**
   * Returns an array of `AnnotatedType` objects that represent the use of types to specify superinterfaces of the entity represented by this `Class` object.
   * @return an array representing the superinterfaces
   */
  public AnnotatedType[] getAnnotatedInterfaces();

  /**
   * Returns the nest host of the nest to which the class or interface represented by this `Class` object belongs.
   * @return the nest host of this class or interface
   */
  public Class<?> getNestHost();

  /**
   * Determines if the given `Class` is a nestmate of the class or interface represented by this `Class` object.
   * @param c the class to check
   * @return `true` if this class and `c` are members of the same nest; and `false` otherwise.
   */
  public boolean isNestmateOf(Class<?> c);

  /**
   * Returns an array containing `Class` objects representing all the classes and interfaces that are members of the nest to which the class or interface represented by this `Class` object belongs.
   * @return an array of all classes and interfaces in the same nest as this class or interface
   */
  public Class<?>[] getNestMembers();

  /**
   * Returns the descriptor string of the entity (class, interface, array class, primitive type, or `void`) represented by this `Class` object.
   * @return the descriptor string for this `Class` object
   */
  public String descriptorString();

  /**
   * Returns the component type of this `Class`, if it describes an array type, or `null` otherwise.
   * @return a `Class` describing the component type, or `null` if this `Class` does not describe an array type
   */
  public Class<?> componentType();

  /**
   * Returns a `Class` for an array type whose component type is described by this `Class`.
   * @throws UnsupportedOperationException if this component type is `void` or if the number of dimensions of the resulting array type would exceed 255.
   * @return a `Class` describing the array type
   */
  public Class<?> arrayType();

  /**
   * Returns a nominal descriptor for this instance, if one can be constructed, or an empty `Optional` if one cannot be.
   * @return An `Optional` containing the resulting nominal descriptor, or an empty `Optional` if one cannot be constructed.
   */
  public Optional<ClassDesc> describeConstable();

  /**
   * Returns `true` if and only if the underlying class is a hidden class.
   * @return `true` if and only if this class is a hidden class.
   */
  public boolean isHidden();

  /**
   * Returns an array containing `Class` objects representing the direct subinterfaces or subclasses permitted to extend or implement this class or interface if it is sealed.
   * @return an array of `Class` objects of the permitted subclasses of this class or interface, or `null` if this class or interface is not sealed.
   */
  public Class<?>[] getPermittedSubclasses();

  /**
   * Returns `true` if and only if this `Class` object represents a sealed class or interface.
   * @return `true` if and only if this `Class` object represents a sealed class or interface.
   */
  public boolean isSealed();
}
