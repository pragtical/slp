import groovy.util.FactoryBuilderSupport;

/** Use `groovy.util.FactoryBuilderSupport` to access these members. */
class FactoryBuilderSupport {

  /** Add an attribute delegate so it can intercept attributes being set. Attribute delegates are fired in a FILO pattern, so that nested delegates get first crack. */
  Closure addAttributeDelegate(Closure attrDelegate);

  /** Registers a closure to run when the builder is disposed. */
  void addDisposalClosure(Closure closure);

  /** Add a postInstantiate delegate so it can intercept nodes after they are created. PostInstantiate delegates are fired in a FILO pattern, so that nested delegates get first crack. */
  Closure addPostInstantiateDelegate(Closure delegate);

  /** Add a nodeCompletion delegate so it can intercept nodes after they done with building. NodeCompletion delegates are fired in a FILO pattern, so that nested delegates get first crack. */
  Closure addPostNodeCompletionDelegate(Closure delegate);

  /** Add a preInstantiate delegate so it can intercept nodes before they are created. PreInstantiate delegates are fired in a FILO pattern, so that nested delegates get first crack. */
  Closure addPreInstantiateDelegate(Closure delegate);

  /** Ask the nodes to be registered */
  void autoRegisterNodes();

  /** Runs a script instance using this builder as its binding. */
  Object build(Script script);

  /** Runs a script class using this builder as its binding. */
  Object build(Class viewClass);

  /** Parses and runs an inline script using the supplied class loader. */
  Object build(String script, GroovyClassLoader loader);

  /** Throws an exception if value is null. */
  static void checkValueIsNull(Object value, Object name);

  /** Checks type of value against builder type */
  static boolean checkValueIsType(Object value, Object name, Class type);

  /** Checks values against factory's type */
  static boolean checkValueIsTypeNotString(Object value, Object name, Class type);

  /** Use FactoryBuilderSupport.dispatchNodeCall instead. */
  @Deprecatedprotected Object dispathNodeCall(Object name, Object args);

  /** Invokes registered disposal closures in reverse registration order. */
  void dispose();

  /** Returns the active attribute delegates. */
  List<Closure> getAttributeDelegates();

  /** Returns the builder currently used for child node creation. */
  FactoryBuilderSupport getChildBuilder();

  /** Call `FactoryBuilderSupport.getContext()`. */
  Map<String, Object> getContext();

  /** Looks up a value from the current builder context. */
  Object getContextAttribute(String key);

  /** Call `FactoryBuilderSupport.getCurrent()`. */
  Object getCurrent();

  /** Call `FactoryBuilderSupport.getCurrentBuilder()`. */
  FactoryBuilderSupport getCurrentBuilder();

  /** Call `FactoryBuilderSupport.getCurrentFactory()`. */
  Factory getCurrentFactory();

  /** Call `FactoryBuilderSupport.getCurrentName()`. */
  String getCurrentName();

  /** Returns the registered disposal closures. */
  List<Closure> getDisposalClosures();

  /** Call `FactoryBuilderSupport.getExplicitMethods()`. */
  Map<String, Closure> getExplicitMethods();

  /** Call `FactoryBuilderSupport.getExplicitProperties()`. */
  Map<String, Closure> getExplicitProperties();

  /** Call `FactoryBuilderSupport.getFactories()`. */
  Map<String, Factory> getFactories();

  /** Call `FactoryBuilderSupport.getLocalExplicitMethods()`. */
  Map<String, Closure> getLocalExplicitMethods();

  /** Call `FactoryBuilderSupport.getLocalExplicitProperties()`. */
  Map<String, Closure> getLocalExplicitProperties();

  /** Call `FactoryBuilderSupport.getLocalFactories()`. */
  Map<String, Factory> getLocalFactories();

  /** Returns the method-missing fallback closure. */
  Closure getMethodMissingDelegate();

  /** A hook to allow names to be converted into some other object such as a QName in XML or ObjectName in JMX. */
  Object getName(String methodName);

  /** Returns the closure that maps method names to builder names. */
  Closure getNameMappingClosure();

  /** Call `FactoryBuilderSupport.getParentContext()`. */
  Map getParentContext();

  /** Call `FactoryBuilderSupport.getParentFactory()`. */
  Factory getParentFactory();

  /** Call `FactoryBuilderSupport.getParentName()`. */
  String getParentName();

  /** Call `FactoryBuilderSupport.getParentNode()`. */
  Object getParentNode();

  /** Returns the active post-instantiation delegates. */
  List<Closure> getPostInstantiateDelegates();

  /** Returns the active post-node-completion delegates. */
  List<Closure> getPostNodeCompletionDelegates();

  /** Returns the active pre-instantiation delegates. */
  List<Closure> getPreInstantiateDelegates();

  /** Overloaded to make variables appear as bean properties or via the subscript operator */
  Object getProperty(String property);

  /** Returns the property-missing fallback closure. */
  Closure getPropertyMissingDelegate();

  /** Returns the names registered in the supplied group. */
  Set<String> getRegistrationGroupItems(String group);

  /** Returns the available registration group names. */
  Set<String> getRegistrationGroups();

  /** Call `FactoryBuilderSupport.getVariable(String name)`. */
  Object getVariable(String name);

  /** * Returns the variables map, creating it on first access. * * */
  Map getVariables();

  /** Convenience method when no arguments are required */
  Object invokeMethod(String methodName);

  /** * Invokes the given method. * * */
  Object invokeMethod(String methodName, Object args);

  /** Registers a factory for a JavaBean. The JavaBean class should have a no-arg constructor. */
  void registerBeanFactory(String theName, Class beanClass);

  /** Registers a factory for a JavaBean. The JavaBean class should have a no-arg constructor. */
  void registerBeanFactory(String theName, String groupName, Class beanClass);

  /** Registers an explicit method in the current registration group. */
  void registerExplicitMethod(String name, Closure closure);

  /** Registers an explicit method and tracks it in the supplied group. */
  void registerExplicitMethod(String name, String groupName, Closure closure);

  /** Registers an explicit property in the current registration group. */
  void registerExplicitProperty(String name, Closure getter, Closure setter);

  /** Registers an explicit property and tracks any generated accessor names. */
  void registerExplicitProperty(String name, String groupName, Closure getter, Closure setter);

  /** Registers a factory for a node name. */
  void registerFactory(String name, Factory factory);

  /** Registers a factory for a node name. */
  void registerFactory(String name, String groupName, Factory factory);

  /** Remove the most recently added instance of the attribute delegate. */
  void removeAttributeDelegate(Closure attrDelegate);

  /** Remove the most recently added instance of the postInstantiate delegate. */
  void removePostInstantiateDelegate(Closure delegate);

  /** Remove the most recently added instance of the nodeCompletion delegate. */
  void removePostNodeCompletionDelegate(Closure delegate);

  /** Remove the most recently added instance of the preInstantiate delegate. */
  void removePreInstantiateDelegate(Closure delegate);

  /** Sets the method-missing fallback closure. */
  void setMethodMissingDelegate(Closure delegate);

  /** Sets the closure used to map method names to builder names. */
  void setNameMappingClosure(Closure nameMappingClosure);

  /** Overloaded to make variables appear as bean properties or via the subscript operator */
  void setProperty(String property, Object newValue);

  /** Sets the property-missing fallback closure. */
  void setPropertyMissingDelegate(Closure delegate);

  /** Sets the value of the given variable */
  void setVariable(String name, Object value);

  /** Switches the builder's proxyBuilder during the execution of a closure. This is useful to temporary change the building context to another builder without the need for a contrived setup. It will also take care of restoring the previous proxyBuilder when the execution finishes, even if an exception was thrown from inside the closure. */
  Object withBuilder(FactoryBuilderSupport builder, Closure closure);

  /** Switches the builder's proxyBuilder during the execution of a closure. This is useful to temporary change the building context to another builder without the need for a contrived setup. It will also take care of restoring the previous proxyBuilder when the execution finishes, even if an exception was thrown from inside the closure. Additionally it will use the closure's result as the value for the node identified by 'name'. */
  Object withBuilder(FactoryBuilderSupport builder, String name, Closure closure);

  /** Switches the builder's proxyBuilder during the execution of a closure. This is useful to temporary change the building context to another builder without the need for a contrived setup. It will also take care of restoring the previous proxyBuilder when the execution finishes, even if an exception was thrown from inside the closure. Additionally it will use the closure's result as the value for the node identified by 'name' and assign any attributes that might have been set. */
  Object withBuilder(Map attributes, FactoryBuilderSupport builder, String name, Closure closure);

}
