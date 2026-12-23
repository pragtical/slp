import groovy.lang.Script;

/** Use `groovy.lang.Script` to access these members. */
class Script {

  /** A helper method to allow the dynamic evaluation of groovy expressions using this scripts binding as the variable scope */
  Object evaluate(File file);

  /** A helper method to allow the dynamic evaluation of groovy expressions using this scripts binding as the variable scope */
  Object evaluate(String expression);

  /** Returns the binding used to resolve script variables. */
  Binding getBinding();

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** Invoke a method (or closure in the binding) defined. */
  Object invokeMethod(String name, Object args);

  /** Prints the value to the current 'out' variable which should be a PrintWriter or at least have a print() method defined on it. If there is no 'out' property then print to standard out. */
  void print(Object value);

  /** Prints a formatted string using the specified format string and argument. */
  void printf(String format, Object value);

  /** Prints a newline to the current 'out' variable which should be a PrintWriter or at least have a println() method defined on it. If there is no 'out' property then print to standard out. */
  void println();

  /** Prints the value and a newline to the current 'out' variable which should be a PrintWriter or at least have a println() method defined on it. If there is no 'out' property then print to standard out. */
  void println(Object value);

  /** The main instance method of a script which has variables in scope as defined by the current Binding instance. */
  Object run();

  /** A helper method to allow scripts to be run taking command line arguments */
  void run(File file, String[] arguments);

  /** Replaces the binding used to resolve script variables. */
  void setBinding(Binding binding);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

}
