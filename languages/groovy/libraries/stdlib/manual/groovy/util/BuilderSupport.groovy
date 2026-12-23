import groovy.util.BuilderSupport;

/** Use `groovy.util.BuilderSupport` to access these members. */
class BuilderSupport {

  /** Convenience method when no arguments are required. */
  Object invokeMethod(String methodName);

  /** * Invokes the given method. * * */
  Object invokeMethod(String methodName, Object args);

}
