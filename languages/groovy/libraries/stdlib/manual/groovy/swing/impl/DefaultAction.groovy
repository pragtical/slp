import groovy.swing.impl.DefaultAction;

/** Use `groovy.swing.impl.DefaultAction` to access these members. */
class DefaultAction {

  /** Invokes the configured closure in response to the action event. */
  void actionPerformed(ActionEvent event);

  /** Returns the closure invoked when the action fires. */
  Closure getClosure();

  /** Sets the closure invoked when the action fires. */
  void setClosure(Closure closure);

}
