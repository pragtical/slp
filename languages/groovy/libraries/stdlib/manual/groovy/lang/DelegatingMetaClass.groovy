import groovy.lang.DelegatingMetaClass;

/** Use `groovy.lang.DelegatingMetaClass` to access these members. */
class DelegatingMetaClass {

  /** * Adds a new MetaBeanProperty to the MetaClass. This is only * possible as long as initialise was not called. * * */
  void addMetaBeanProperty(MetaBeanProperty metaBeanProperty);

  /** * Adds a new MetaMethod to the MetaClass. This is only * possible as long as initialise was not called. * * */
  void addMetaMethod(MetaMethod metaMethod);

  /** * adds a new instance method to this MetaClass. Instance * methods are able to overwrite the original methods of the * class. Calling this method should not be done after * initialise was called. * * */
  void addNewInstanceMethod(Method method);

  /** * adds a new static method to this MetaClass. This is only * possible as long as initialise was not called. * * */
  void addNewStaticMethod(Method method);

  /** Indicates whether some other object is "equal to" this one. */
  boolean equals(Object obj);

  /** Returns the wrapped meta class. */
  MetaClass getAdaptee();

  /** * Retrieves the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. * * */
  Object getAttribute(Class sender, Object receiver, String messageName, boolean useSuper);

  /** * Retrieves an attribute of an instance of the class returned by the getTheClass() method. * */
  Object getAttribute(Object object, String attribute);

  /** * Obtains a reference to the original AST for the MetaClass if it is available at runtime * * */
  ClassNode getClassNode();

  /** * Returns the metaclass for a given class. * * */
  MetaClass getMetaClass();

  /** * Retrieves an instance MetaMethod for the given name and argument values, using the types of the * argument values to establish the chosen MetaMethod * * */
  MetaMethod getMetaMethod(String name, Object[] args);

  /** * Retrieves a list of MetaMethods held by this class. This list includes MetaMethods added by groovy.lang.ExpandoMetaClass. * * */
  List<MetaMethod> getMetaMethods();

  /** * Returns a MetaProperty for the given name or null if it doesn't exist * * */
  MetaProperty getMetaProperty(String name);

  /** * Retrieves a list of MetaMethods held by the class. This list does not include MetaMethods added by groovy.lang.ExpandoMetaClass. * * */
  List<MetaMethod> getMethods();

  /** * Retrieves a list of MetaProperty instances that the MetaClass has * * */
  List<MetaProperty> getProperties();

  /** Call `DelegatingMetaClass.getProperty(Class sender, Object receiver, String messageName, boolean useSuper, boolean fromInsideClass)`. */
  Object getProperty(Class sender, Object receiver, String messageName, boolean useSuper, boolean fromInsideClass);

  /** * Retrieves a property of an instance of the class returned by the getTheClass() method. * */
  Object getProperty(Object object, String property);

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** Finds a static meta method using explicit parameter types. */
  MetaMethod getStaticMetaMethod(String name, Class[] argTypes);

  /** * Retrieves a static MetaMethod for the given name and argument values, using the types of the arguments * to establish the chosen MetaMethod * * */
  MetaMethod getStaticMetaMethod(String name, Object[] args);

  /** * Retrieves that Java Class that the attached Meta behaviours apply to * * */
  Class getTheClass();

  /** Returns a hash code value for the object. This method is supported for the benefit of hash tables such as those provided by HashMap. */
  int hashCode();

  /** Call `DelegatingMetaClass.hasProperty(Object obj, String name)`. */
  MetaProperty hasProperty(Object obj, String name);

  /** * Complete the initialisation process. After this method * is called no methods should be added to the metaclass. * Invocation of methods or access to fields/properties is * forbidden unless this method is called. This method * should contain any initialisation code, taking a longer * time to complete. An example is the creation of the * Reflector. It is suggested to synchronize this * method. */
  void initialize();

  /** * Invokes a constructor for the given arguments. The MetaClass will attempt to pick the best argument which * matches the types of the objects passed within the arguments array * * */
  Object invokeConstructor(Object[] arguments);

  /** Call `DelegatingMetaClass.invokeMethod(Class sender, Object receiver, String methodName, Object[] arguments, boolean isCallToSuper, boolean fromInsideClass)`. */
  Object invokeMethod(Class sender, Object receiver, String methodName, Object[] arguments, boolean isCallToSuper, boolean fromInsideClass);

  /** * Invokes a method on the given Object with the given name and arguments. The MetaClass will attempt to pick * the best method for the given name and arguments. If a method cannot be invoked a MissingMethodException will be * thrown. * * */
  Object invokeMethod(Object object, String methodName, Object arguments);

  /** * Invokes the given method. * * */
  Object invokeMethod(String name, Object args);

  /** Call `DelegatingMetaClass.invokeMissingMethod(Object instance, String methodName, Object[] arguments)`. */
  Object invokeMissingMethod(Object instance, String methodName, Object[] arguments);

  /** * Invokes the propertyMissing method otherwise throws a MissingPropertyException * * */
  Object invokeMissingProperty(Object instance, String propertyName, Object optionalValue, boolean isGetter);

  /** * Invokes a static method on the given Object with the given name and arguments. * */
  Object invokeStaticMethod(Object object, String methodName, Object[] arguments);

  /** Indicates whether the wrapped type implements GroovyObject. */
  boolean isGroovyObject();

  /** * Return whether the MetaClass has been modified or not * */
  boolean isModified();

  /** Call `DelegatingMetaClass.pickMethod(String methodName, Class[] arguments)`. */
  @Deprecatedpublic MetaMethod pickMethod(String methodName, Class[] arguments);

  /** Call `DelegatingMetaClass.respondsTo(Object obj, String name)`. */
  List<MetaMethod> respondsTo(Object obj, String name);

  /** Call `DelegatingMetaClass.respondsTo(Object obj, String name, Object[] argTypes)`. */
  List<MetaMethod> respondsTo(Object obj, String name, Object[] argTypes);

  /** * * Internal method to support Groovy runtime. Not for client usage. * * */
  int selectConstructorAndTransformArguments(int numberOfConstructors, Object[] arguments);

  /** Replaces the wrapped meta class. */
  void setAdaptee(MetaClass adaptee);

  /** * Sets the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. * * */
  void setAttribute(Class sender, Object receiver, String messageName, Object messageValue, boolean useSuper, boolean fromInsideClass);

  /** * Sets an attribute of an instance of the class returned by the getTheClass() method. * */
  void setAttribute(Object object, String attribute, Object newValue);

  /** * Allows the MetaClass to be replaced with a derived implementation. * * */
  void setMetaClass(MetaClass metaClass);

  /** Call `DelegatingMetaClass.setProperty(Class sender, Object receiver, String messageName, Object messageValue, boolean useSuper, boolean fromInsideClass)`. */
  void setProperty(Class sender, Object receiver, String messageName, Object messageValue, boolean useSuper, boolean fromInsideClass);

  /** * Sets a property of an instance of the class returned by the getTheClass() method. * */
  void setProperty(Object object, String property, Object newValue);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

  /** Returns a string representation of the object. */
  String toString();

}
