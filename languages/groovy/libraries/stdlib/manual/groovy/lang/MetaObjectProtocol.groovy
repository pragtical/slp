import groovy.lang.MetaObjectProtocol;

/** Use `groovy.lang.MetaObjectProtocol` to access these members. */
class MetaObjectProtocol {

  /** Retrieves an attribute of an instance of the class returned by the getTheClass() method. */
  Object getAttribute(Object object, String attribute);

  /** Retrieves an instance MetaMethod for the given name and argument values, using the types of the argument values to establish the chosen MetaMethod */
  MetaMethod getMetaMethod(String name, Object[] args);

  /** Returns a MetaProperty for the given name or null if it doesn't exist */
  MetaProperty getMetaProperty(String name);

  /** Obtain a list of all the meta methods available on this metaclass */
  List<MetaMethod> getMethods();

  /** Obtain a list of all meta properties available on this metaclass */
  List<MetaProperty> getProperties();

  /** Retrieves a property of an instance of the class returned by the getTheClass() method. */
  Object getProperty(Object object, String property);

  /** Retrieves a static MetaMethod for the given name and argument values, using the types of the arguments to establish the chosen MetaMethod */
  MetaMethod getStaticMetaMethod(String name, Object[] args);

  /** Retrieves that Java Class that the attached Meta behaviours apply to */
  Class getTheClass();

  /** Returns true of the implementing MetaClass has a property of the given name */
  MetaProperty hasProperty(Object obj, String name);

  /** Invokes a constructor for the given arguments. The MetaClass will attempt to pick the best argument which matches the types of the objects passed within the arguments array */
  Object invokeConstructor(Object[] arguments);

  /** Invokes a method on the given Object with the given name and arguments. The MetaClass will attempt to pick the best method for the given name and arguments. If a method cannot be invoked a MissingMethodException will be thrown. */
  Object invokeMethod(Object object, String methodName, Object[] arguments);

  /** Invokes a static method on the given Object with the given name and arguments. */
  Object invokeStaticMethod(Object object, String methodName, Object[] arguments);

  /** Returns an object satisfying Groovy truth if the implementing MetaClass responds to a method with the given name regardless of arguments. In other words this method will return for foo() and foo(String). */
  List<MetaMethod> respondsTo(Object obj, String name);

  /** Returns an object satisfying Groovy truth if the implementing MetaClass responds to a method with the given name and arguments types. */
  List<MetaMethod> respondsTo(Object obj, String name, Object[] argTypes);

  /** Sets an attribute of an instance of the class returned by the getTheClass() method. */
  void setAttribute(Object object, String attribute, Object newValue);

  /** Sets a property of an instance of the class returned by the getTheClass() method. */
  void setProperty(Object object, String property, Object newValue);

}
