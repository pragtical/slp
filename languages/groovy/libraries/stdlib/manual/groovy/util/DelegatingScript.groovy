import groovy.util.DelegatingScript;

/** Use `groovy.util.DelegatingScript` to access these members. */
class DelegatingScript {

  /** Returns the current delegation target. */
  Object getDelegate();

  /** Resolves properties against the delegate before the script binding. */
  Object getProperty(String property);

  /** Delegates method invocation before falling back to normal script dispatch. */
  Object invokeMethod(String name, Object args);

  /** Sets the delegation target. */
  void setDelegate(Object delegate);

  /** Sets a property on the delegate before falling back to the script binding. */
  void setProperty(String property, Object newValue);

}
