import groovy.lang.MetaClass;

/** Use `groovy.lang.MetaClass` to access these members. */
class MetaClass {

  /** Retrieves the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. */
  Object getAttribute(Class sender, Object receiver, String messageName, boolean useSuper);

  /** Obtains a reference to the original AST for the MetaClass if it is available at runtime */
  ClassNode getClassNode();

  /** Retrieves a list of MetaMethods held by this class. This list includes MetaMethods added by groovy.lang.ExpandoMetaClass. */
  List<MetaMethod> getMetaMethods();

  /** Retrieves a list of MetaMethods held by the class. This list does not include MetaMethods added by groovy.lang.ExpandoMetaClass. */
  List<MetaMethod> getMethods();

  /** Retrieves a list of MetaProperty instances that the MetaClass has */
  List<MetaProperty> getProperties();

  /** Retrieves a property on the given receiver for the specified arguments. The sender is the class that is requesting the property from the object. The MetaClass will attempt to establish the method to invoke based on the name and arguments provided. */
  Object getProperty(Class sender, Object receiver, String property, boolean isCallToSuper, boolean fromInsideClass);

  /** Complete the initialisation process. After this method is called no methods should be added to the metaclass. Invocation of methods or access to fields/properties is forbidden unless this method is called. This method should contain any initialisation code, taking a longer time to complete. An example is the creation of the Reflector. It is suggested to synchronize this method. */
  void initialize();

  /** Invokes a method on the given receiver for the specified arguments. The sender is the class that invoked the method on the object. The MetaClass will attempt to establish the method to invoke based on the name and arguments provided. */
  Object invokeMethod(Class sender, Object receiver, String methodName, Object[] arguments, boolean isCallToSuper, boolean fromInsideClass);

  /** Attempts to invoke the methodMissing method otherwise throws a MissingMethodException */
  Object invokeMissingMethod(Object instance, String methodName, Object[] arguments);

  /** Invokes the propertyMissing method otherwise throws a MissingPropertyException */
  Object invokeMissingProperty(Object instance, String propertyName, Object optionalValue, boolean isGetter);

  /** Selects a method by name and argument classes. This method does not search for an exact match, it searches for a compatible method. For this the method selection mechanism is used as provided by the implementation of this MetaClass. pickMethod may or may not be used during the method selection process when invoking a method. There is no warranty for that. */
  MetaMethod pickMethod(String methodName, Class[] arguments);

  /** Internal method to support Groovy runtime. Not for client usage. */
  int selectConstructorAndTransformArguments(int numberOfConstructors, Object[] arguments);

  /** Sets the value of an attribute (field). This method is to support the Groovy runtime and not for general client API usage. */
  void setAttribute(Class sender, Object receiver, String messageName, Object messageValue, boolean useSuper, boolean fromInsideClass);

  /** Sets a property on the given receiver for the specified arguments. The sender is the class that is setting the property from the object. The MetaClass will attempt to establish the method to invoke based on the name and arguments provided. */
  void setProperty(Class sender, Object receiver, String property, Object value, boolean isCallToSuper, boolean fromInsideClass);

}
