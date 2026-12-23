import groovy.mock.interceptor.MockProxyMetaClass;

/** Use `groovy.mock.interceptor.MockProxyMetaClass` to access these members. */
class MockProxyMetaClass {

  /** Intercepts a property read and delegates to the adaptee when no custom value is supplied. */
  Object getProperty(Class aClass, Object object, String property, boolean b, boolean b1);

  /** Intercepts or delegates constructor invocation depending on interceptConstruction. Unlike the superclass, constructors are relayed unless interception is enabled. */
  Object invokeConstructor(Object[] arguments);

  /** Intercepts an instance method invocation with sender metadata and delegates when requested. */
  Object invokeMethod(Class sender, Object object, String methodName, Object[] arguments, boolean isCallToSuper, boolean fromInsideClass);

  /** Intercepts an instance method invocation and delegates to the adaptee when requested. */
  Object invokeMethod(Object object, String methodName, Object[] arguments);

  /** Intercepts a static method invocation and delegates to the adaptee when requested. */
  Object invokeStaticMethod(Object object, String methodName, Object[] arguments);

  /** convenience factory method for the most usual case. */
  static MockProxyMetaClass make(Class theClass);

  /** convenience factory method allowing interceptConstruction to be set. */
  static MockProxyMetaClass make(Class theClass, boolean interceptConstruction);

  /** Intercepts a property write and delegates to the adaptee when no custom handling is supplied. */
  void setProperty(Class aClass, Object object, String property, Object newValue, boolean b, boolean b1);

}
