/**
 * A thread group represents a set of threads.
 */
public class ThreadGroup extends Thread, UncaughtExceptionHandler {

  /**
   * Constructs a new thread group.
   * @param name the name of the new thread group, can be `null`
   */
  public ThreadGroup(String name);

  /**
   * Creates a new thread group.
   * @param parent the parent thread group.
   * @param name the name of the new thread group, can be `null`
   */
  public ThreadGroup(ThreadGroup parent, String name);

  /**
   * Returns the name of this thread group.
   * @return the name of this thread group, may be `null`
   */
  public String getName();

  /**
   * Returns the parent of this thread group.
   * @return the parent of this thread group. The top-level thread group is the only thread group whose parent is `null`.
   */
  public ThreadGroup getParent();

  /**
   * Returns the maximum priority of this thread group.
   * @return the maximum priority for new threads created in the thread group
   */
  public int getMaxPriority();

  /**
   * Returns the daemon status of this thread group.
   */
  public boolean isDaemon();

  /**
   * Returns false.
   * @return false
   */
  public boolean isDestroyed();

  /**
   * Sets the daemon status of this thread group.
   * @param daemon the daemon status
   */
  public void setDaemon(boolean daemon);

  /**
   * Sets the maximum priority of the group.
   * @param pri the new priority of the thread group.
   */
  public void setMaxPriority(int pri);

  /**
   * Tests if this thread group is either the thread group argument or one of its ancestor thread groups.
   * @param g a thread group, can be `null`
   * @return `true` if this thread group is the thread group argument or one of its ancestor thread groups; `false` otherwise.
   */
  public boolean parentOf(ThreadGroup g);

  /**
   * Does nothing.
   */
  public void checkAccess();

  /**
   * Returns an estimate of the number of `live` platform threads in this thread group and its subgroups.
   * @return an estimate of the number of live threads in this thread group and in any other thread group that has this thread group as an ancestor
   */
  public int activeCount();

  /**
   * Copies into the specified array every `live` platform thread in this thread group and its subgroups.
   * @param list an array into which to put the list of threads
   * @return the number of threads put into the array
   */
  public int enumerate(Thread[] list);

  /**
   * Copies into the specified array every `live` platform thread in this thread group.
   * @param list an array into which to put the list of threads
   * @param recurse if `true`, recursively enumerate all subgroups of this thread group
   * @return the number of threads put into the array
   */
  public int enumerate(Thread[] list, boolean recurse);

  /**
   * Returns an estimate of the number of groups in this thread group and its subgroups.
   * @return the number of thread groups with this thread group as an ancestor
   */
  public int activeGroupCount();

  /**
   * Copies into the specified array references to every subgroup in this thread group and its subgroups.
   * @param list an array into which to put the list of thread groups
   * @return the number of thread groups put into the array
   */
  public int enumerate(ThreadGroup[] list);

  /**
   * Copies into the specified array references to every subgroup in this thread group.
   * @param list an array into which to put the list of thread groups
   * @param recurse if `true`, recursively enumerate all subgroups
   * @return the number of thread groups put into the array
   */
  public int enumerate(ThreadGroup[] list, boolean recurse);

  /**
   * Interrupts all `live` platform threads in this thread group and its subgroups.
   */
  public void interrupt();

  /**
   * Does nothing.
   */
  public void destroy();

  /**
   * Prints information about this thread group to the standard output.
   */
  public void list();

  /**
   * Called by the Java Virtual Machine when a thread in this thread group stops because of an uncaught exception, and the thread does not have a specific `Thread.UncaughtExceptionHandler` installed.
   * @param t the thread that is about to exit.
   * @param e the uncaught exception.
   */
  public void uncaughtException(Thread t, Throwable e);

  /**
   * Returns a string representation of this Thread group.
   * @return a string representation of this thread group.
   */
  public String toString();
}
