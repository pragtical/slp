import java.security.PrivilegedExceptionAction;

/**
 * A computation to be performed that throws one or more checked exceptions.
 */
public interface PrivilegedExceptionAction {

  /**
   * Performs the computation.
   * @return a class-dependent value that may represent the results of the computation. Each class that implements `PrivilegedExceptionAction` should document what (if anything) this value represents.
   * @throws Exception an exceptional condition has occurred. Each class that implements `PrivilegedExceptionAction` should document the exceptions that its run method can throw.
   */
  public T run();
}
