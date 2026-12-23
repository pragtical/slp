import groovy.lang.PropertyAccessInterceptor;

/** Use `groovy.lang.PropertyAccessInterceptor` to access these members. */
class PropertyAccessInterceptor {

  /** Intercepts a getXXX call and returns a result. The result is replaced by the real value if doGet() return false */
  Object beforeGet(Object object, String property);

  /** Intercepts a setXXX call */
  void beforeSet(Object object, String property, Object newValue);

}
