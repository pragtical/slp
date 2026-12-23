import groovy.mock.interceptor.MockInterceptor;

/** Use `groovy.mock.interceptor.MockInterceptor` to access these members. */
class MockInterceptor {

  /** Post-invocation hook required by the interceptor contract. */
  Object afterInvoke(Object object, String methodName, Object[] arguments, Object result);

  /** Resolves an intercepted property read against the configured expectation. */
  Object beforeGet(Object object, String property);

  /** Resolves an intercepted method call against the configured expectation. */
  Object beforeInvoke(Object object, String methodName, Object[] arguments);

  /** Resolves an intercepted property write against the configured expectation. */
  void beforeSet(Object object, String property, Object newValue);

  /** Indicates whether the proxy should invoke the original implementation after interception. */
  boolean doInvoke();

}
