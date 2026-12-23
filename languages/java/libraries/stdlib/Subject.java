import javax.security.auth.Subject;

/**
 * A `Subject` represents a grouping of related information for a single entity, such as a person.
 */
public class Subject extends Serializable {

  /**
   * Create an instance of a `Subject` with an empty `Set` of Principals and empty Sets of public and private credentials.
   */
  public Subject();

  /**
   * Create an instance of a `Subject` with Principals and credentials.
   * @param readOnly true if the `Subject` is to be read-only, and false otherwise.
   * @param principals the `Set` of Principals to be associated with this `Subject`.
   * @param pubCredentials the `Set` of public credentials to be associated with this `Subject`.
   * @param privCredentials the `Set` of private credentials to be associated with this `Subject`.
   * @throws NullPointerException if the specified `principals`, `pubCredentials`, or `privCredentials` are `null`, or a null value exists within any of these three Sets.
   */
  public Subject(boolean readOnly, Set<? extends Principal> principals, Set<?> pubCredentials, Set<?> privCredentials);

  /**
   * Set this `Subject` to be read-only.
   */
  public void setReadOnly();

  /**
   * Query whether this `Subject` is read-only.
   * @return true if this `Subject` is read-only, false otherwise.
   */
  public boolean isReadOnly();

  /**
   * Throws `UnsupportedOperationException`.
   * @param acc ignored
   * @return n/a
   * @throws UnsupportedOperationException always
   */
  public static Subject getSubject(AccessControlContext acc);

  /**
   * Returns the current subject.
   * @return the current subject, or `null` if a current subject is not installed or the current subject is set to `null`.
   */
  public static Subject current();

  /**
   * Executes a `Callable` with `subject` as the current subject.
   * @param subject the `Subject` that the specified `action` will run as. This parameter may be `null`.
   * @param action the code to be run with `subject` as its current subject. Must not be `null`.
   * @return the value returned by the `call` method of `action`
   * @throws NullPointerException if `action` is `null`
   * @throws CompletionException if `action.call()` throws an exception. The cause of the `CompletionException` is set to the exception thrown by `action.call()`.
   */
  public static T callAs(Subject subject, Callable<T> action);

  /**
   * Perform work as a particular `Subject`.
   * @param subject the `Subject` that the specified `action` will run as. This parameter may be `null`.
   * @param action the code to be run as the specified `Subject`.
   * @return the value returned by the PrivilegedAction's `run` method.
   * @throws NullPointerException if the `PrivilegedAction` is `null`.
   */
  public static T doAs(Subject subject, PrivilegedAction<T> action);

  /**
   * Perform work as a particular `Subject`.
   * @param subject the `Subject` that the specified `action` will run as. This parameter may be `null`.
   * @param action the code to be run as the specified `Subject`.
   * @return the value returned by the PrivilegedExceptionAction's `run` method.
   * @throws PrivilegedActionException if the `PrivilegedExceptionAction.run` method throws a checked exception.
   * @throws NullPointerException if the specified `PrivilegedExceptionAction` is `null`.
   */
  public static T doAs(Subject subject, PrivilegedExceptionAction<T> action);

  /**
   * Perform work as a particular `Subject`.
   * @param subject the `Subject` that the specified `action` will run as. This parameter may be `null`.
   * @param action the code to be run as the specified `Subject`.
   * @param acc ignored
   * @return the value returned by the PrivilegedAction's `run` method.
   * @throws NullPointerException if the `PrivilegedAction` is `null`.
   */
  public static T doAsPrivileged(Subject subject, PrivilegedAction<T> action, AccessControlContext acc);

  /**
   * Perform work as a particular `Subject`.
   * @param subject the `Subject` that the specified `action` will run as. This parameter may be `null`.
   * @param action the code to be run as the specified `Subject`.
   * @param acc ignored
   * @return the value returned by the PrivilegedExceptionAction's `run` method.
   * @throws PrivilegedActionException if the `PrivilegedExceptionAction.run` method throws a checked exception.
   * @throws NullPointerException if the specified `PrivilegedExceptionAction` is `null`.
   */
  public static T doAsPrivileged(Subject subject, PrivilegedExceptionAction<T> action, AccessControlContext acc);

  /**
   * Return the `Set` of Principals associated with this `Subject`.
   * @return the `Set` of Principals associated with this `Subject`.
   */
  public Set<Principal> getPrincipals();

  /**
   * Return a `Set` of Principals associated with this `Subject` that are instances or subclasses of the specified `Class`.
   * @param c the returned `Set` of Principals will all be instances of this class.
   * @return a `Set` of Principals that are instances of the specified `Class`.
   * @throws NullPointerException if the specified `Class` is `null`.
   */
  public Set<T> getPrincipals(Class<T> c);

  /**
   * Return the `Set` of public credentials held by this `Subject`.
   * @return a `Set` of public credentials held by this `Subject`.
   */
  public Set<Object> getPublicCredentials();

  /**
   * Return the `Set` of private credentials held by this `Subject`.
   * @return a `Set` of private credentials held by this `Subject`.
   */
  public Set<Object> getPrivateCredentials();

  /**
   * Return a `Set` of public credentials associated with this `Subject` that are instances or subclasses of the specified `Class`.
   * @param c the returned `Set` of public credentials will all be instances of this class.
   * @return a `Set` of public credentials that are instances of the specified `Class`.
   * @throws NullPointerException if the specified `Class` is `null`.
   */
  public Set<T> getPublicCredentials(Class<T> c);

  /**
   * Return a `Set` of private credentials associated with this `Subject` that are instances or subclasses of the specified `Class`.
   * @param c the returned `Set` of private credentials will all be instances of this class.
   * @return a `Set` of private credentials that are instances of the specified `Class`.
   * @throws NullPointerException if the specified `Class` is `null`.
   */
  public Set<T> getPrivateCredentials(Class<T> c);

  /**
   * Compares the specified Object with this `Subject` for equality.
   * @param o Object to be compared for equality with this `Subject`.
   * @return true if the specified Object is equal to this `Subject`.
   */
  public boolean equals(Object o);

  /**
   * Return the String representation of this `Subject`.
   * @return the String representation of this `Subject`.
   */
  public String toString();

  /**
   * Returns a hashcode for this `Subject`.
   */
  public int hashCode();
}
