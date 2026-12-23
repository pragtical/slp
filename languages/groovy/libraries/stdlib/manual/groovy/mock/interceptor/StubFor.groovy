import groovy.mock.interceptor.StubFor;

/** Use `groovy.mock.interceptor.StubFor` to access these members. */
class StubFor {

  /** Allows particular method calls to be ignored and not treated as part of the required behavior specification. If you don't specify a return closure the method call will fall through to the underlying instance, i.e. half-mock style. The filter object is invoked using the normal Groovy isCase() semantics. */
  Object ignore(Object filter, Closure filterBehavior);

  /** Creates a proxy-backed instance and wires it to a dedicated loose expectation. */
  GroovyObject makeProxyInstance(Object args, boolean isDelegate);

  /** Allows a more traditional instance-style stubbing paradigm. This is the recommended method to call to use the instance-style with Java classes. */
  GroovyObject proxyDelegateInstance(Object args);

  /** Allows a more traditional instance-style stubbing paradigm. This is the recommended method to call to use the instance-style with Groovy classes. */
  GroovyObject proxyInstance(Object args);

  /** Call `StubFor.use(Closure closure)`. */
  void use(Closure closure);

  /** Applies this stub to a single Groovy object for the duration of the supplied closure. */
  void use(GroovyObject obj, Closure closure);

  /** Convenience method */
  void verify();

  /** For manual verification */
  void verify(GroovyObject obj);

}
