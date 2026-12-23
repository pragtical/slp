/**
 * ProcessHandle identifies and provides control of native processes.
 */
public interface ProcessHandle extends Comparable {

  /**
   * Returns the native process ID of the process.
   * @return the native process ID of the process
   * @throws UnsupportedOperationException if the implementation does not support this operation
   */
  public long pid();

  /**
   * Returns an `Optional<ProcessHandle>` for an existing native process.
   * @param pid a native process ID
   * @return an `Optional<ProcessHandle>` of the PID for the process; the `Optional` is empty if the process does not exist
   * @throws UnsupportedOperationException if the implementation does not support this operation
   */
  public static Optional<ProcessHandle> of(long pid);

  /**
   * Returns a ProcessHandle for the current process.
   * @return a ProcessHandle for the current process
   * @throws UnsupportedOperationException if the implementation does not support this operation
   */
  public static ProcessHandle current();

  /**
   * Returns an `Optional<ProcessHandle>` for the parent process.
   * @return an `Optional<ProcessHandle>` of the parent process; the `Optional` is empty if the child process does not have a parent or if the parent is not available, possibly due to operating system limitations
   */
  public Optional<ProcessHandle> parent();

  /**
   * Returns a snapshot of the current direct children of the process.
   * @return a sequential Stream of ProcessHandles for processes that are direct children of the process
   */
  public Stream<ProcessHandle> children();

  /**
   * Returns a snapshot of the descendants of the process.
   * @return a sequential Stream of ProcessHandles for processes that are descendants of the process
   */
  public Stream<ProcessHandle> descendants();

  /**
   * Returns a snapshot of all processes visible to the current process.
   * @return a Stream of ProcessHandles for all processes
   * @throws UnsupportedOperationException if the implementation does not support this operation
   */
  public static Stream<ProcessHandle> allProcesses();

  /**
   * Returns a snapshot of information about the process.
   * @return a snapshot of information about the process, always non-null
   */
  public Info info();

  /**
   * Returns a `CompletableFuture<ProcessHandle>` for the termination of the process.
   * @return a new `CompletableFuture<ProcessHandle>` for the ProcessHandle
   * @throws IllegalStateException if the process is the current process
   */
  public CompletableFuture<ProcessHandle> onExit();

  /**
   * Returns `true` if the implementation of `#destroy` normally terminates the process.
   * @return `true` if the implementation of `#destroy` normally terminates the process; otherwise, `#destroy` forcibly terminates the process
   */
  public boolean supportsNormalTermination();

  /**
   * Requests the process to be killed.
   * @return `true` if termination was successfully requested, otherwise `false`
   * @throws IllegalStateException if the process is the current process
   */
  public boolean destroy();

  /**
   * Requests the process to be killed forcibly.
   * @return `true` if termination was successfully requested, otherwise `false`
   * @throws IllegalStateException if the process is the current process
   */
  public boolean destroyForcibly();

  /**
   * Tests whether the process represented by this `ProcessHandle` is alive.
   * @return `true` if the process represented by this `ProcessHandle` object has not yet terminated
   */
  public boolean isAlive();

  /**
   * Returns a hash code value for this ProcessHandle.
   * @return a hash code value for this object
   */
  public int hashCode();

  /**
   * Returns `true` if `other` object is non-null, is of the same implementation, and represents the same system process; otherwise it returns `false`.
   * @param other another object
   * @return `true` if the `other` object is non-null, is of the same implementation class and represents the same system process; otherwise returns `false`
   */
  public boolean equals(Object other);

  /**
   * Compares this ProcessHandle with the specified ProcessHandle for order.
   * @param other the ProcessHandle to be compared
   * @return a negative integer, zero, or a positive integer as this object is less than, equal to, or greater than the specified object.
   * @throws NullPointerException if the specified object is null
   * @throws ClassCastException if the specified object is not of same class as this object
   */
  public int compareTo(ProcessHandle other);
}
