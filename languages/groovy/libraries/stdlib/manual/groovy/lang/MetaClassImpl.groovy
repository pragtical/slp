import groovy.lang.MetaClassImpl;

/** Use `groovy.lang.MetaClassImpl` to access these members. */
class MetaClassImpl {

  /** Adds a new MetaBeanProperty to this MetaClass. Must not be called after initialization (mirroring addMetaMethod): the mutation bumps no version and fires no invalidation, so call-site caches would keep serving the metaclass's pre-change state. Runtime changes belong on ExpandoMetaClass, whose mutation window lifts the restriction. */
  void addMetaBeanProperty(MetaBeanProperty mp);

  /** Adds a MetaMethod to this class. WARNING: this method will not do the necessary steps for multimethod logic and using this method doesn't mean, that a method added here is replacing another method from a parent class completely. These steps are usually done by initialize, which means if you need these steps, you have to add the method before running initialize the first time. */
  void addMetaMethod(MetaMethod method);

  /** Adds an instance method to this metaclass. Must not be called after initialization: call-site caches are never told about the change, so the method could remain invisible to already-linked call sites. */
  void addNewInstanceMethod(Method method);

  /** Adds a static method to this metaclass. Must not be called after initialization: call-site caches are never told about the change, so the method could remain invisible to already-linked call sites. */
  void addNewStaticMethod(Method method);

  /** Selects a constructor matching the given parameter types. */
  CachedConstructor chooseConstructor(Class<?>[] argTypes);

  /** Selects a no-arg (or outer-instance) constructor used for named-argument construction, after a direct map-style match has already failed. */
  Object chooseNamedArgCompatibleConstructor(Class<?>[] argTypes, Object[] args);

  /** Retrieves a list of additional MetaMethods held by this class */
  MetaMethod[] getAdditionalMetaMethods();

  /** Retrieves the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. */
  Object getAttribute(Class sender, Object object, String attribute, boolean useSuper);

  /** Retrieves the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. */
  Object getAttribute(Class sender, Object object, String attribute, boolean useSuper, boolean fromInsideClass);

  /** Retrieves the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. */
  Object getAttribute(Object object, String attribute);

  /** Returns the ClassInfo for the contained Class */
  ClassInfo getClassInfo();

  /** Obtains a reference to the original AST for the MetaClass if it is available at runtime */
  ClassNode getClassNode();

  /** Returns the effective readable meta property for a property access. */
  MetaProperty getEffectiveGetMetaProperty(Class sender, Object object, String name, boolean useSuper);

  /** Call `MetaClassImpl.getMetaMethod(String name, Object[] argTypes)`. */
  MetaMethod getMetaMethod(String name, Object[] argTypes);

  /** Retrieves the list of MetaMethods held by this class. This list includes MetaMethods added by groovy.lang.ExpandoMetaClass. */
  List<MetaMethod> getMetaMethods();

  /** Call `MetaClassImpl.getMetaProperty(String name)`. */
  MetaProperty getMetaProperty(String name);

  /** Retrieves the list of MetaMethods held by the class. This list does not include MetaMethods added by groovy.lang.ExpandoMetaClass. */
  List<MetaMethod> getMethods();

  /** Selects a method using pre-converted parameter types and the call-site style method cache (keyed by Class[]). */
  MetaMethod getMethodWithCaching(Class sender, String methodName, Class<?>[] params);

  /** Resolves a method and caches the selection for the supplied argument types. */
  MetaMethod getMethodWithCaching(Class sender, String methodName, Object[] arguments, boolean isCallToSuper);

  /** Resolves a method without populating the method cache. */
  MetaMethod getMethodWithoutCaching(Class sender, String methodName, Class[] arguments, boolean isCallToSuper);

  /** Returns the available properties for this type. */
  List<MetaProperty> getProperties();

  /** Call `MetaClassImpl.getProperty(Class sender, Object object, String name, boolean useSuper, boolean fromInsideClass)`. */
  Object getProperty(Class sender, Object object, String name, boolean useSuper, boolean fromInsideClass);

  /** Retrieves a property on the given object for the specified arguments. */
  Object getProperty(Object object, String property);

  /** Returns the registry for this metaclass */
  MetaClassRegistry getRegistry();

  /** Call `MetaClassImpl.getStaticMetaMethod(String name, Object[] argTypes)`. */
  MetaMethod getStaticMetaMethod(String name, Object[] argTypes);

  /** Returns the cached class for this metaclass */
  final CachedClass getTheCachedClass();

  /** Returns the class this metaclass represents. */
  Class getTheClass();

  /** Returns version of the contained Class */
  int getVersion();

  /** indicates is the metaclass method invocation for non-static methods is done through a custom invoker object. */
  boolean hasCustomInvokeMethod();

  /** indicates is the metaclass method invocation for static methods is done through a custom invoker object. */
  boolean hasCustomStaticInvokeMethod();

  /** Call `MetaClassImpl.hasProperty(Object obj, String name)`. */
  MetaProperty hasProperty(Object obj, String name);

  /** Increments version of the contained Class */
  void incVersion();

  /** Complete the initialisation process. After this method is called no methods should be added to the metaclass. Invocation of methods or access to fields/properties is forbidden unless this method is called. This method should contain any initialisation code, taking a longer time to complete. An example is the creation of the Reflector. It is suggested to synchronize this method. */
  void initialize();

  /** * Invokes a constructor for the given arguments. The MetaClass will attempt to pick the best argument which * matches the types of the objects passed within the arguments array * * */
  Object invokeConstructor(Object[] arguments);

  /** Invokes a method on the given receiver for the specified arguments. The sender is the class that invoked the method on the object. The MetaClass will attempt to establish the method to invoke based on the name and arguments provided. */
  Object invokeMethod(Class sender, Object object, String methodName, Object[] originalArguments, boolean isCallToSuper, boolean fromInsideClass);

  /** Invoke a method on the given object with the given arguments. */
  Object invokeMethod(Object object, String methodName, Object arguments);

  /** Invoke a missing method on the given object with the given arguments. */
  Object invokeMissingMethod(Object instance, String methodName, Object[] arguments);

  /** Invoke a missing property on the given object with the given arguments. */
  Object invokeMissingProperty(Object instance, String propertyName, Object optionalValue, boolean isGetter);

  /** * Invokes a static method on the given Object with the given name and arguments. * */
  Object invokeStaticMethod(Object object, String methodName, Object[] arguments);

  /** Indicates if the represented class is an instance of the GroovyObject class. */
  boolean isGroovyObject();

  /** Returns whether this MetaClassImpl has been modified. Since MetaClassImpl is not designed for modification this method always returns false */
  boolean isModified();

  /** Indicates whether permissive property access semantics are enabled. */
  boolean isPermissivePropertyAccess();

  /** Returns the cached constructor wrapped by this meta constructor. */
  CachedConstructor getCachedConstrcutor();

  /** * Gets the class where this method is declared. * * */
  CachedClass getDeclaringClass();

  /** * Returns the modifiers of this method. * * */
  int getModifiers();

  /** * Returns the name of this method. * * */
  String getName();

  /** * Returns the return type for this method. * *@return the return type of this method */
  Class getReturnType();

  /** * Invokes this method. * * */
  Object invoke(Object object, Object[] arguments);

  /** Indicates whether this constructor performs Groovy bean-style map population. */
  boolean isBeanConstructor();

  /** Selects a method by name and argument classes. This method does not search for an exact match, it searches for a compatible method. For this the method selection mechanism is used as provided by the implementation of this MetaClass. pickMethod may or may not be used during the method selection process when invoking a method. There is no warranty for that. */
  MetaMethod pickMethod(String methodName, Class[] arguments);

  /** Call `MetaClassImpl.respondsTo(Object obj, String name)`. */
  List<MetaMethod> respondsTo(Object obj, String name);

  /** Call `MetaClassImpl.respondsTo(Object obj, String name, Object[] argTypes)`. */
  List<MetaMethod> respondsTo(Object obj, String name, Object[] argTypes);

  /** Resolves a constructor by parameter types. */
  Constructor retrieveConstructor(Class[] arguments);

  /** Resolves a static method and caches the selection when possible. */
  MetaMethod retrieveStaticMethod(String methodName, Object[] arguments);

  /** * * Internal method to support Groovy runtime. Not for client usage. * * */
  int selectConstructorAndTransformArguments(int numberOfConstructors, Object[] arguments);

  /** Sets an attribute on the given receiver for the specified arguments. The sender is the class that is setting the attribute from the object. The MetaClass will attempt to establish the method to invoke based on the name and arguments provided. */
  void setAttribute(Class sender, Object object, String attribute, Object newValue, boolean useSuper, boolean fromInsideClass);

  /** Sets the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. */
  void setAttribute(Object object, String attribute, Object newValue);

  /** Enables or disables permissive property access semantics. */
  void setPermissivePropertyAccess(boolean permissivePropertyAccess);

  /** Sets a number of bean properties from the given Map where the keys are the String names of properties and the values are the values of the properties to set */
  void setProperties(Object bean, Map map);

  /** Writes a property on the given receiver for the specified arguments. The sender is the class that is requesting the property from the object. The MetaClass will attempt to establish the method to invoke based on the name and arguments provided. */
  void setProperty(Class sender, Object object, String name, Object newValue, boolean useSuper, boolean fromInsideClass);

  /** Sets a property on the given object for the specified arguments. */
  void setProperty(Object object, String property, Object newValue);

  /** Returns a string representation of this metaclass */
  String toString();

}
