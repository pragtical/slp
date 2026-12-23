import groovy.mock.interceptor.Demand;

/** Use `groovy.mock.interceptor.Demand` to access these members. */
class Demand {

  /** Records an expected method call together with its cardinality and behavior. */
  Object invokeMethod(String methodName, Object args);

  /** Verifies that the recorded call counts satisfy all declared demand ranges. */
  Object verify(List calls);

}
