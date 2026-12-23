import groovy.mock.interceptor.MockFor;

/** Use `groovy.mock.interceptor.MockFor` to access these members. */
class MockFor {

  /** Creates a concrete instance suitable for proxy-style mocking. */
  static GroovyObject getInstance(Class clazz, Object args);

  /** Allows particular method calls to be ignored and not treated as part of the required behavior specification. If you don't specify a return closure the method call will fall through to the underlying instance, i.e. half-mock style. The filter object is invoked using the normal Groovy isCase() semantics. Here are some examples: */
  Object ignore(Object filter, Closure filterBehavior);

  /** Creates a proxy-backed instance and wires it to a dedicated expectation. */
  GroovyObject makeProxyInstance(Object args, boolean isDelegate);

  /** Allows a more traditional instance-style mocking paradigm. This is the recommended method to call to use the instance-style with Java classes. When mocking interfaces or abstract classes, a compatible proxy instance will be returned. When mocking Java classes, a compatible Groovy class will be generated and proxy instance returned. A MockProxyMetaClass will be instantiated for the class of the instance (i.e. may be on the generated class not the original class). */
  GroovyObject proxyDelegateInstance(Object args);

  /** Allows a more traditional instance-style mocking paradigm. This is the recommended method to call to use the instance-style with Groovy classes. When mocking interfaces or abstract classes, a compatible proxy instance will be returned. When mocking Java classes, a compatible Groovy class will be generated and proxy instance returned. A MockProxyMetaClass will be instantiated for the original class. Typical example: */
  GroovyObject proxyInstance(Object args);

  /** Identifies the Closure where the mocked collaborator behavior will be applied and verified. */
  void use(Closure closure);

  /** Applies this mock to a single Groovy object for the duration of the supplied closure. */
  void use(GroovyObject obj, Closure closure);

  /** If manual verification is required */
  void verify(GroovyObject obj);

}
