import groovy.concurrent.Dataflows;

/** Use `groovy.concurrent.Dataflows` to access these members. */
class Dataflows {

  /** Returns the underlying DataflowVariable for the given name without blocking. Useful for passing the variable itself (e.g., to await or Awaitable.all). */
  DataflowVariable getVariable(String name);

  /** Returns true if the named variable has been bound. */
  boolean isBound(String name);

  /** Reading a property awaits the corresponding DataflowVariable's value. Creates the variable on demand if it doesn't exist yet. */
  Object propertyMissing(String name);

  /** Writing a property binds the corresponding DataflowVariable. Creates the variable on demand if it doesn't exist yet. */
  void propertyMissing(String name, Object value);

}
