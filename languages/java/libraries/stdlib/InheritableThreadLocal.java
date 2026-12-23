/**
 * This class extends `ThreadLocal` to provide inheritance of values from parent thread to child thread: when a child thread is created, the child receives initial values for all inheritable thread-local variables for which the parent has values.
 */
public class InheritableThreadLocal extends ThreadLocal {

  /**
   * Creates an inheritable thread local variable.
   */
  public InheritableThreadLocal();
}
