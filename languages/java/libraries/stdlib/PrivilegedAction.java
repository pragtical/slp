import java.security.PrivilegedAction;

/**
 * A computation to be performed by invoking `AccessController.doPrivileged` on the `PrivilegedAction` object.
 */
public interface PrivilegedAction {

  /**
   * Performs the computation.
   * @return a class-dependent value that may represent the results of the computation. Each class that implements `PrivilegedAction` should document what (if anything) this value represents.
   */
  public T run();
}
