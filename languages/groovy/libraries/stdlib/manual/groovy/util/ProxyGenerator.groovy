import groovy.util.ProxyGenerator;

/** Use `groovy.util.ProxyGenerator` to access these members. */
class ProxyGenerator {

  /** Reports whether generated source is echoed for debugging. */
  boolean getDebug();

  /** Reports whether unimplemented generated methods use empty bodies. */
  boolean getEmptyMethods();

  /** Returns the override class loader used for proxy generation. */
  ClassLoader getOverride();

  /** Creates an aggregate proxy implementing the supplied interfaces. */
  GroovyObject instantiateAggregate(Map closureMap, List<Class> interfaces);

  /** Creates an aggregate proxy with optional interfaces and base class. */
  GroovyObject instantiateAggregate(Map closureMap, List<Class> interfaces, Class clazz);

  /** Creates an aggregate proxy with optional interfaces, base class and constructor arguments. */
  GroovyObject instantiateAggregate(Map closureMap, List<Class> interfaces, Class clazz, Object[] constructorArgs);

  /** Creates an aggregate proxy implementing the supplied interfaces. */
  GroovyObject instantiateAggregate(List<Class> interfaces);

  /** Creates an aggregate proxy that routes all unresolved methods through one closure. */
  GroovyObject instantiateAggregateFromBaseClass(Closure cl, Class clazz);

  /** Creates an aggregate proxy that extends the supplied base class. */
  GroovyObject instantiateAggregateFromBaseClass(Class clazz);

  /** Creates an aggregate proxy with constructor arguments. */
  GroovyObject instantiateAggregateFromBaseClass(Class clazz, Object[] constructorArgs);

  /** Creates an aggregate proxy that extends the supplied base class. */
  GroovyObject instantiateAggregateFromBaseClass(Map map, Class clazz);

  /** Creates an aggregate proxy with closures and constructor arguments. */
  GroovyObject instantiateAggregateFromBaseClass(Map map, Class clazz, Object[] constructorArgs);

  /** Creates an aggregate proxy that implements a single interface. */
  GroovyObject instantiateAggregateFromInterface(Class clazz);

  /** Creates an aggregate proxy that implements a single interface. */
  GroovyObject instantiateAggregateFromInterface(Map map, Class clazz);

  /** Creates a delegating proxy around the supplied object. */
  GroovyObject instantiateDelegate(Object delegate);

  /** Creates a delegating proxy with supplemental closure implementations. */
  GroovyObject instantiateDelegate(Map closureMap, List<Class> interfaces, Object delegate);

  /** Creates a delegating proxy with additional implemented interfaces. */
  GroovyObject instantiateDelegate(List<Class> interfaces, Object delegate);

  /** Creates a delegating proxy whose base class is the delegate type. */
  GroovyObject instantiateDelegateWithBaseClass(Map closureMap, List<Class> interfaces, Object delegate);

  /** Creates a delegating proxy with an explicit base class. */
  GroovyObject instantiateDelegateWithBaseClass(Map closureMap, List<Class> interfaces, Object delegate, Class baseClass);

  /** Creates a proxy with a delegate object. */
  GroovyObject instantiateDelegateWithBaseClass(Map closureMap, List<Class> interfaces, Object delegate, Class baseClass, String name);

  /** Instructs ProxyGenerator to dump generated Groovy source code to standard output during construction. This is useful for debugging purposes but should be turned off in production. */
  void setDebug(boolean debug);

  /** Changes generated methods to have empty implementations. */
  void setEmptyMethods(boolean emptyMethods);

  /** Sets the override class loader used for proxy generation. */
  void setOverride(ClassLoader override);

}
