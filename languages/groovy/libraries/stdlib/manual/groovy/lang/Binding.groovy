import groovy.lang.Binding;

/** Use `groovy.lang.Binding` to access these members. */
class Binding {

  /** Overloaded to make variables appear as bean properties or via the subscript operator */
  Object getProperty(String property);

  /** Call `Binding.getVariable(String name)`. */
  Object getVariable(String name);

  /** Returns the variables map, creating it on first access. */
  Map getVariables();

  /** Simple check for whether the binding contains a particular variable or not. */
  boolean hasVariable(String name);

  /** remove the variable with the specified name */
  void removeVariable(String name);

  /** Overloaded to make variables appear as bean properties or via the subscript operator */
  void setProperty(String property, Object newValue);

  /** Sets the value of the given variable */
  void setVariable(String name, Object value);

}
