import groovy.lang.Interceptor;

/** Use `groovy.lang.Interceptor` to access these members. */
class Interceptor {

  /** This code is executed after the method is optionally called. */
  Object afterInvoke(Object object, String methodName, Object[] arguments, Object result);

  /** This code is executed before the method is optionally called. */
  Object beforeInvoke(Object object, String methodName, Object[] arguments);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/lang/Interceptor.html */
  boolean doInvoke();

}
