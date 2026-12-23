import groovy.lang.TracingInterceptor;

/** Use `groovy.lang.TracingInterceptor` to access these members. */
class TracingInterceptor {

  /** * This code is executed after the method is optionally called. * */
  Object afterInvoke(Object object, String methodName, Object[] arguments, Object result);

  /** * This code is executed before the method is optionally called. * */
  Object beforeInvoke(Object object, String methodName, Object[] arguments);

  /** Call `TracingInterceptor.doInvoke()`. */
  boolean doInvoke();

  /** Returns the writer associated with this interceptor. */
  Writer getWriter();

  /** Changes the writer associated with this interceptor. */
  void setWriter(Writer writer);

}
