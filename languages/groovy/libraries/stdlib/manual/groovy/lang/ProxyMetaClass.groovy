import groovy.lang.ProxyMetaClass;

/** Use `groovy.lang.ProxyMetaClass` to access these members. */
class ProxyMetaClass {

  /** * Returns the MetaClass that this adapter adapts * * */
  MetaClass getAdaptee();

  /** convenience factory method for the most usual case. */
  static ProxyMetaClass getInstance(Class theClass);

  /** Call `ProxyMetaClass.getInterceptor()`. */
  Interceptor getInterceptor();

  /** Interceptors the call to getProperty if a PropertyAccessInterceptor is available */
  Object getProperty(Class aClass, Object object, String property, boolean useSuper, boolean fromInsideClass);

  /** * Complete the initialisation process. After this method * is called no methods should be added to the metaclass. * Invocation of methods or access to fields/properties is * forbidden unless this method is called. This method * should contain any initialisation code, taking a longer * time to complete. An example is the creation of the * Reflector. It is suggested to synchronize this * method. */
  void initialize();

  /** Call invokeConstructor on adaptee with logic like in MetaClass unless we have an Interceptor. With Interceptor the call is nested in its beforeInvoke and afterInvoke methods. The method call is suppressed if Interceptor.doInvoke() returns false. See Interceptor for details. */
  Object invokeConstructor(Object[] arguments);

  /** Call invokeMethod on adaptee with logic like in MetaClass unless we have an Interceptor. With Interceptor the call is nested in its beforeInvoke and afterInvoke methods. The method call is suppressed if Interceptor.doInvoke() returns false. See Interceptor for details. */
  Object invokeMethod(Class sender, Object object, String methodName, Object[] arguments, boolean isCallToSuper, boolean fromInsideClass);

  /** Call invokeMethod on adaptee with logic like in MetaClass unless we have an Interceptor. With Interceptor the call is nested in its beforeInvoke and afterInvoke methods. The method call is suppressed if Interceptor.doInvoke() returns false. See Interceptor for details. */
  Object invokeMethod(Object object, String methodName, Object[] arguments);

  /** Call invokeStaticMethod on adaptee with logic like in MetaClass unless we have an Interceptor. With Interceptor the call is nested in its beforeInvoke and afterInvoke methods. The method call is suppressed if Interceptor.doInvoke() returns false. See Interceptor for details. */
  Object invokeStaticMethod(Object object, String methodName, Object[] arguments);

  /** * Sets the MetaClass adapted by this MetaClass * * */
  void setAdaptee(MetaClass metaClass);

  /** Call `ProxyMetaClass.setInterceptor(Interceptor interceptor)`. */
  void setInterceptor(Interceptor interceptor);

  /** Interceptors the call to a property setter if a PropertyAccessInterceptor is available */
  void setProperty(Class aClass, Object object, String property, Object newValue, boolean useSuper, boolean fromInsideClass);

  /** Use the ProxyMetaClass for the given Closure. Cares for balanced register/unregister. */
  Object use(Closure closure);

  /** Use the ProxyMetaClass for the given Closure. Cares for balanced setting/unsetting ProxyMetaClass. */
  Object use(GroovyObject object, Closure closure);

}
