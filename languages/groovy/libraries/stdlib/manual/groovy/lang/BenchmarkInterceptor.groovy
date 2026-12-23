import groovy.lang.BenchmarkInterceptor;

/** Use `groovy.lang.BenchmarkInterceptor` to access these members. */
class BenchmarkInterceptor {

  /** This code is executed after the method is called. */
  Object afterInvoke(Object object, String methodName, Object[] arguments, Object result);

  /** This code is executed before the method is called. */
  Object beforeInvoke(Object object, String methodName, Object[] arguments);

  /** The call should be invoked separately */
  boolean doInvoke();

  /** Returns the raw data associated with the current benchmark run. */
  Map getCalls();

  /** Resets all the benchmark data on this object. */
  void reset();

  /** Returns benchmark statistics as a List<Object[]>. AccumulateTime is measured in milliseconds and is as accurate as System.currentTimeMillis() allows it to be. */
  List statistic();

}
