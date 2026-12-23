import groovy.util.Proxy;

/** Use `groovy.util.Proxy` to access these members. */
class Proxy {

  /** Returns the wrapped adaptee. */
  Object getAdaptee();

  /** Invokes a proxy method or forwards the call to the adaptee. */
  Object invokeMethod(String name, Object args);

  /** Returns an iterator over the adaptee. */
  Iterator iterator();

  /** Sets the wrapped adaptee. */
  void setAdaptee(Object adaptee);

  /** This method is for convenience. It allows to get around the need for defining dump ctors in subclasses. See unit tests for details. */
  Proxy wrap(Object adaptee);

}
